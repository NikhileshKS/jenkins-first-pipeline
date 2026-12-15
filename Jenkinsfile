
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking source code'
                bat 'echo GitHub source code ready'
            }
        }

        stage('Build') {
            steps {
                echo 'Building application'
                bat 'echo Build successful'
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests'
                bat 'echo All tests passed'
            }
        }

    }

    post {
        success {
            echo 'CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'Pipeline failed!'
        }
    }
}
