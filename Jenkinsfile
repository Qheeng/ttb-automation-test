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
                script {
                    if (isUnix()) {
                        sh '''
                            python3 -m venv .venv
                            .venv/bin/pip install -r requirements.txt
                            .venv/bin/python assignment/q1_duplicate_items.py
                            .venv/bin/python assignment/q6_simple_cipher.py
                            rm -rf results
                        '''
                    } else {
                        bat '''
                            python -m venv .venv || exit /b 1
                            .venv\\Scripts\\python -m pip install -r requirements.txt || exit /b 1
                            .venv\\Scripts\\python assignment\\q1_duplicate_items.py || exit /b 1
                            .venv\\Scripts\\python assignment\\q6_simple_cipher.py || exit /b 1
                            if exist results rmdir /s /q results
                        '''
                    }

                    def exclude = params.RUN_MOBILE ? '' : '--exclude mobile'
                    def options = "${exclude} --outputdir results --xunit xunit.xml assignment"
                    // Mark the build as failed but continue, so the report is still sent
                    catchError(buildResult: 'FAILURE', stageResult: 'FAILURE') {
                        if (isUnix()) {
                            sh ".venv/bin/python -m robot ${options}"
                        } else {
                            bat ".venv\\Scripts\\python -m robot ${options}"
                        }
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
