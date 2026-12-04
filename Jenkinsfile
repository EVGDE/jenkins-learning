pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    triggers {
        pollSCM('* * * * *')
    }

    parameters {
        choice(
            name: 'DEPLOY_ENV',
            choices: ['DEV', 'PROD']
        )
    }

    environment {
        IMAGE_NAME = 'my-web-app'
    }

    stages {
        stage('Prepare') {
            steps {
                script {
                    if (params.DEPLOY_ENV == 'PROD' &&
                        !currentBuild.getBuildCauses(
                            'hudson.model.Cause$UserIdCause'
                        ).isEmpty()) {
                        env.CONTAINER_NAME = 'web-prod'
                        env.APP_PORT = '8082'
                    } else {
                        env.CONTAINER_NAME = 'web-dev'
                        env.APP_PORT = '8081'
                    }
                }
            }
        }

        stage('Test') {
            steps {
                sh 'grep -q "Hello from Jenkins!" index.html'
            }
        }

        stage('Build') {
            steps {
                sh 'docker build -t $IMAGE_NAME:$BUILD_NUMBER .'
            }
        }

        stage('Approval') {
            when {
                environment name: 'CONTAINER_NAME',
                            value: 'web-prod'
            }

            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    input message: 'Deploy to PROD?',
                          ok: 'Approve'
                }
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
                        docker rm -f "$CONTAINER_NAME"
                    fi

                    docker run -d \
                        --name "$CONTAINER_NAME" \
                        -p 127.0.0.1:$APP_PORT:80 \
                        "$IMAGE_NAME:$BUILD_NUMBER"
                '''
            }
        }
    }
}
