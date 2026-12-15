
pipeline {
    agent any

    options {
        skipDefaultCheckout(true)
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Downloading source code from GitHub'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo 'Building the web application'

                bat '''
                    if not exist app\\index.html exit /b 1
                    if not exist dist mkdir dist
                    copy /Y app\\index.html dist\\index.html
                '''

                echo 'Build completed successfully'
            }
        }

        stage('Test') {
            steps {
                echo 'Running PowerShell application tests'

                powershell '''
                    $ErrorActionPreference = "Stop"
                    ./tests/Test-App.ps1
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'Pipeline failed. Check Console Output.'
        }

        always {
            archiveArtifacts artifacts: 'dist/**',
                             allowEmptyArchive: true
        }
    }
}
