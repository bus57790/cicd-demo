pipeline {
  agent any

  environment {
    APP_NAME = "cicd-demo"
    IMAGE = "cicd-demo:latest"
    PORT = "8085"
  }

  stages {
    stage('Checkout') {
      steps { checkout scm }
    }

    stage('Test') {
      steps {
        sh 'chmod +x test.sh'
        sh './test.sh'
      }
    }

    stage('Build Image') {
      steps {
        sh 'docker build -t $IMAGE .'
      }
    }

    stage('Security Scan (Trivy)') {
      steps {
        sh 'trivy image --severity HIGH,CRITICAL --exit-code 0 $IMAGE'
        // If you want the pipeline to FAIL on findings, change to --exit-code 1
      }
    }

    stage('Deploy (Local Docker)') {
      steps {
        sh '''
          docker rm -f $APP_NAME || true
          docker run -d --name $APP_NAME -p ${PORT}:80 $IMAGE
        '''
      }
    }
  }

  post {
    always {
      sh 'docker ps --format "table {{.Names}}\\t{{.Image}}\\t{{.Ports}}" | sed -n "1p;/$APP_NAME/p" || true'
    }
  }
}
