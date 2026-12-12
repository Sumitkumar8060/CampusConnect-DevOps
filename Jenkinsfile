
// pipeline {
//     agent any

//     stages {
//         stage('Checkout') {
//             steps {
//                 checkout scm
//                 echo 'CampusConnect source code checked out successfully.'
//             }
//         }

//         stage('Inspect Project') {
//             steps {
//                 sh '''
//                     echo "Checking project structure..."
//                     ls -la
//                     echo "Checking frontend and backend..."
//                     ls -la frontend
//                     ls -la backend
//                 '''
//             }
//         }
//     }
// }


pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        FRONTEND_IMAGE = 'sumitkumar0086/campusconnect-frontend:1.0'
        BACKEND_IMAGE  = 'sumitkumar0086/campusconnect-backend:1.0'
    }

    stages {

        // 1. CHECKOUT
        stage('Checkout') {
            steps {
                echo 'Code checked out from GitHub.'
                sh 'git log -1 --oneline'

                // Create an empty env file for Compose if
                // the real environment file is not in Git.
                sh '''
                    if [ ! -f backend/.env ]; then
                        touch backend/.env
                        touch .ci-env-created
                    fi
                '''
            }
        }

        // 2. FRONTEND TEST
        stage('Test Frontend') {
            steps {
                sh '''
                    docker run --rm \
                      -v "$WORKSPACE/frontend:/app" \
                      -w /app \
                      node:22-alpine \
                      sh -c "npm ci && npm test --if-present && npm run build"
                '''
            }
        }

        // 3. BACKEND TEST
        stage('Test Backend') {
            steps {
                sh '''
                    docker run --rm \
                      -v "$WORKSPACE/backend:/app" \
                      -w /app \
                      node:22-alpine \
                      sh -c "npm ci && npm test --if-present"
                '''
            }
        }

        // 4. BUILD DOCKER IMAGES
        stage('Build Docker Images') {
            steps {
                sh '''
                    docker compose build frontend backend
                '''
            }
        }

        // 5. TEST DOCKER IMAGES
        stage('Test Docker Images') {
            steps {
                sh '''
                    set -eu

                    cleanup() {
                        docker rm -f campusconnect-frontend-test \
                          campusconnect-backend-test \
                          >/dev/null 2>&1 || true
                    }

                    trap cleanup EXIT

                    docker run -d \
                      --name campusconnect-frontend-test \
                      -p 127.0.0.1:18080:80 \
                      "$FRONTEND_IMAGE"

                    docker run -d \
                      --name campusconnect-backend-test \
                      -p 127.0.0.1:13000:3000 \
                      "$BACKEND_IMAGE"

                    echo "Testing frontend..."

                    for i in $(seq 1 30); do
                        if curl -fsS http://localhost:18080/ >/dev/null; then
                            echo "Frontend test passed!"
                            break
                        fi

                        if [ "$i" -eq 30 ]; then
                            docker logs campusconnect-frontend-test
                            exit 1
                        fi

                        sleep 2
                    done

                    echo "Testing backend..."

                    for i in $(seq 1 30); do
                        if curl -fsS http://localhost:13000/health; then
                            echo "Backend test passed!"
                            break
                        fi

                        if [ "$i" -eq 30 ]; then
                            docker logs campusconnect-backend-test
                            exit 1
                        fi

                        sleep 2
                    done
                '''
            }
        }

        // 6. PUSH TO DOCKER HUB
        stage('Push to Docker Hub') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKERHUB_USERNAME',
                        passwordVariable: 'DOCKERHUB_TOKEN'
                    )
                ]) {
                    sh '''
                        set +x

                        trap 'docker logout >/dev/null 2>&1 || true' EXIT

                        echo "$DOCKERHUB_TOKEN" | docker login \
                          --username "$DOCKERHUB_USERNAME" \
                          --password-stdin

                        docker compose push frontend backend
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'CampusConnect images successfully pushed to Docker Hub!'
        }

        failure {
            echo 'Pipeline failed. Check the failed stage in Jenkins.'
        }

        always {
            sh '''
                if [ -f .ci-env-created ]; then
                    rm -f backend/.env .ci-env-created
                fi
            '''

            echo 'CampusConnect CI pipeline finished.'
        }
    }
}