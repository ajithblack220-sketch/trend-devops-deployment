pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'ajithcloud/trend-app'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Trend source code checked out from GitHub'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build -t ${DOCKER_IMAGE}:${BUILD_NUMBER} .
                    docker tag ${DOCKER_IMAGE}:${BUILD_NUMBER} ${DOCKER_IMAGE}:latest
                '''
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        set +x
                        echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                        docker push ${DOCKER_IMAGE}:${BUILD_NUMBER}
                        docker push ${DOCKER_IMAGE}:latest
                        docker logout
                    '''
                }
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh '''
                    kubectl set image deployment/trend-app trend-app=${DOCKER_IMAGE}:${BUILD_NUMBER}
                    kubectl rollout status deployment/trend-app --timeout=120s
                    kubectl get pods -l app=trend-app
                '''
            }
        }
    }

    post {
        success {
            echo 'Trend application successfully deployed!'
        }
        failure {
            echo 'Pipeline failed. Check the console output.'
        }
    }
}
