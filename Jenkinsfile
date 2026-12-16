pipeline {
    agent any

    parameters {
        // Mobile needs an Appium server and a phone connected to the agent
        booleanParam(name: 'RUN_MOBILE', defaultValue: false, description: 'Run Q4 mobile tests too')
    }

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
                sh '''
                    python3 -m venv .venv
                    .venv/bin/pip install -r requirements.txt
                    .venv/bin/python assignment/q1_duplicate_items.py
                    .venv/bin/python assignment/q6_simple_cipher.py
                '''
                script {
                    def exclude = params.RUN_MOBILE ? '' : '--exclude mobile'
                    // Mark the build as failed but continue, so the report is still sent
                    catchError(buildResult: 'FAILURE', stageResult: 'FAILURE') {
                        sh "rm -rf results && .venv/bin/robot ${exclude} --outputdir results --xunit xunit.xml assignment"
                    }
                }
            }
        }

        stage('Send Result To Jenkins') {
            steps {
                junit 'results/xunit.xml'
                archiveArtifacts artifacts: 'results/**', fingerprint: true
            }
        }
    }
}
