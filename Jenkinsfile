pipeline {
    agent any

    environment {
        REQRES_API_KEY = credentials('reqres-api-key')
    }

    stages {
        stage('Checkout Code From Git') {
            steps {
                checkout scm
            }
        }

        stage('Run Test Automate') {
            steps {
                bat 'python -m venv .venv'
                bat '.venv\\Scripts\\python -m pip install -r requirements.txt'
                bat '.venv\\Scripts\\python assignment\\q1_duplicate_items.py'
                bat '.venv\\Scripts\\python assignment\\q6_simple_cipher.py'
                // Q4 (tag mobile) needs an emulator and Appium, so it is run separately
                // keep going when a test fails, so the result is still sent
                catchError(buildResult: 'FAILURE', stageResult: 'FAILURE') {
                    bat '.venv\\Scripts\\python -m robot --exclude mobile -d results -x xunit.xml assignment'
                }
            }
        }

        stage('Send Result To Jenkins') {
            steps {
                junit 'results/xunit.xml'
                archiveArtifacts 'results/**'
            }
        }
    }
}
