pipeline {
    agent any

    triggers {
        pollSCM('* * * * *')
    }

    parameters {
        choice(
            name: 'SERVER_IP',
            choices: ['192.168.1.10', '192.168.1.20', '192.168.1.30']
        )

        string(
            name: 'APP_VERSION',
            defaultValue: '1.0'
        )
    }

    stages {
        stage('Info') {
            steps {
                sh 'echo "Server: $SERVER_IP"'
                sh 'echo "Version: $APP_VERSION"'
            }
        }

        stage('Test') {
            steps {
                sh 'sh test.sh'
            }
        }

        stage('Deploy') {
            steps {
                sh 'echo "Deploying version $APP_VERSION to $SERVER_IP"'
            }
        }
    }
}
