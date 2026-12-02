pipeline {pipeline {
    agent any

    triggers {
        pollSCM('* * * * *')
    }

    stages {
        stage('Check files') {
            steps {
                sh 'ls -la'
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
    agent any

    triggers {
        pollSCM('* * * * *')
    }

    stages {
        stage('Check files') {
            steps {
                sh 'ls -la'
            }
        }

        stage('Run application') {
            steps {
                sh 'sh app.sh'
            }
        }
    }
}
