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

        string(
            name: 'IMAGE_TAG',
            defaultValue: '',
            description: 'Docker image tag for PROD'
        )
    }

    environment {
        IMAGE_NAME = 'my-web-app'
        REGISTRY = 'localhost:5000'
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

                        if (!(params.IMAGE_TAG ==~ /[0-9]+/)) {
                            error('Enter a valid IMAGE_TAG')
                        }

                        env.DEPLOY_TAG = params.IMAGE_TAG

                    } else {
                        env.CONTAINER_NAME = 'web-dev'
                        env.APP_PORT = '8081'
                        env.DEPLOY_TAG = env.BUILD_NUMBER
                    }
                }
            }
        }

        stage('Test') {
            when {
                environment name: 'CONTAINER_NAME',
                            value: 'web-dev'
            }

            steps {
                sh 'grep -q "Hello from Jenkins!" index.html'
            }
        }

        stage('Build') {
            when {
                environment name: 'CONTAINER_NAME',
                            value: 'web-dev'
            }

            steps {
                sh 'docker build -t $IMAGE_NAME:$DEPLOY_TAG .'
            }
        }

        stage('Push to Registry') {
            when {
                environment name: 'CONTAINER_NAME',
                            value: 'web-dev'
            }

            steps {
                sh '''
                    docker tag "$IMAGE_NAME:$DEPLOY_TAG" \
                        "$REGISTRY/$IMAGE_NAME:$DEPLOY_TAG"

                    docker push "$REGISTRY/$IMAGE_NAME:$DEPLOY_TAG"
                '''
            }
        }

        stage('Pull from Registry') {
            steps {
                sh 'docker pull "$REGISTRY/$IMAGE_NAME:$DEPLOY_TAG"'
            }
        }

        stage('Verify Image') {
            steps {
                sh 'docker image inspect "$REGISTRY/$IMAGE_NAME:$DEPLOY_TAG"'
            }
        }

        stage('Approval') {
            when {
                environment name: 'CONTAINER_NAME',
                            value: 'web-prod'
            }

            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    input message: "Deploy image ${env.DEPLOY_TAG} to PROD?",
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
                        "$REGISTRY/$IMAGE_NAME:$DEPLOY_TAG"
                '''
            }
        }
    }
}
