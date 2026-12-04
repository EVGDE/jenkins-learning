pipeline {
    agent any

    triggers {
        pollSCM('* * * * *')
    }

    environment {
        IMAGE_NAME = 'my-web-app'
        CONTAINER_NAME = 'web-dev'
        APP_PORT = '8081'
    }

    stages {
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
