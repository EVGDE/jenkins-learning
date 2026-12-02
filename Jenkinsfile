pipeline {
    agent any

    triggers {
        pollSCM('* * * * *')
    }

    environment {
        APP_NAME = 'my-application'
        APP_VERSION = '1.0'
        DEPLOY_ENV = 'development'
    }

    stages {
        stage('Info') {
            steps {
                sh '''
                    echo "Application: $APP_NAME"
                    echo "Version: $APP_VERSION"
                    echo "Environment: $DEPLOY_ENV"
                    echo "Build: $BUILD_NUMBER"
                    echo "Job: $JOB_NAME"
                    echo "Workspace: $WORKSPACE"
                '''
            }
        }

        stage('Test') {
            steps {
                sh 'sh test.sh'
            }
        }

        stage('Run application') {
            steps {
                sh 'sh app.sh'
            }
        }
    }
}
