pipeline {
    agent any

    options {
        disableConcurrentBuilds()
        ansiColor('xterm')
    }

    stages {


        stage('Checkout'){
            steps {
                checkout scm
            }
        }

        stage('Dockerhub login') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'DOCKERHUB_CREDENTIALS_USR', passwordVariable: 'DOCKERHUB_CREDENTIALS_PSW')]) {
                    sh 'docker login -u $DOCKERHUB_CREDENTIALS_USR -p "$DOCKERHUB_CREDENTIALS_PSW"'
                }
            }
        }
        stage('Build and push Docker Image') {
            steps {
                sh '''
                    TIMESTAMP=$(date +%Y%m%d-%H%M%S)
                    BUILDER=`docker buildx create --use`
                    docker buildx build --platform linux/arm64 -t nbr23/asterisk:latest -t nbr23/asterisk:$TIMESTAMP --push .
                    docker buildx rm $BUILDER
                    '''
            }
        }
        stage('Sync github repo') {
            when { branch 'master' }
            steps {
                syncRemoteBranch('git@github.com:nbr23/docker-asterisk.git', 'master')
            }
        }
    }
}
