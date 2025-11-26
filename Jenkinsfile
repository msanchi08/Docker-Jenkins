pipeline {
    agent any

    environment {
        // Name for the Docker image we build in the pipeline
        DOCKER_IMAGE = "docker-jenkins-poc"
    }

    stages {
        stage('Checkout') {
            steps {
                // Pull code from Git (when job is configured with SCM)
                checkout scm
            }
        }

        stage('Install dependencies & Run tests') {
            steps {
                sh '''
                    python3 -m venv venv
                    . venv/bin/activate
                    pip install --upgrade pip
                    pip install -r requirements.txt
                    pytest
                '''
            }
        }

        stage('Build Docker image') {
            steps {
                sh '''
                    docker build -t $DOCKER_IMAGE:${BUILD_NUMBER} .
                '''
            }
        }

        // OPTIONAL: Docker Hub push (needs credentials in Jenkins)
        /*
        stage('Push Docker image') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKERHUB_USER',
                    passwordVariable: 'DOCKERHUB_PASS'
                )]) {
                    sh """
                        echo "$DOCKERHUB_PASS" | docker login -u "$DOCKERHUB_USER" --password-stdin
                        docker tag $DOCKER_IMAGE:${BUILD_NUMBER} $DOCKER_IMAGE:latest
                        docker push $DOCKER_IMAGE:${BUILD_NUMBER}
                        docker push $DOCKER_IMAGE:latest
                    """
                }
            }
        }
        */
    }
}
