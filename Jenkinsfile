
pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                echo 'CampusConnect source code checked out successfully.'
            }
        }

        stage('Inspect Project') {
            steps {
                sh '''
                    echo "Checking project structure..."
                    ls -la
                    echo "Checking frontend and backend..."
                    ls -la frontend
                    ls -la backend
                '''
            }
        }
    }
}
