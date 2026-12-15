
pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Downloading source code'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                bat 'if not exist app\\index.html exit /b 1'
                bat 'if not exist dist mkdir dist'
                bat 'copy /Y app\\index.html dist\\index.html'
                echo 'Build successful'
            }
        }

        stage('Test') {
            steps {
                bat 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File tests\\Test-App.ps1'
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline completed successfully!'
        }
    }
}
