pipeline {
    agent any

    environment {
        // !!! EDIT THESE VARIABLES TO MATCH YOUR PROJECT !!!
        REPO_URL        = 'https://github.com/YOUR_USERNAME/YOUR_AMAZON_CLONE_REPO.git' 
        BRANCH_NAME     = 'main' // Change to 'master' if your default branch is master
        DOCKER_HUB_USER = 'your_dockerhub_username'
        IMAGE_NAME      = 'amazon-clone'
        IMAGE_TAG       = "${BUILD_NUMBER}" 
    }

    stages {
        stage('Clean Workspace') {
            steps {
                echo 'Cleaning up old files...'
                cleanWs() // Deletes previous files so there are no conflicts
            }
        }

        stage('Clone Amazon Clone Repository') {
            steps {
                echo "Cloning branch ${BRANCH_NAME} from ${REPO_URL}..."
                // This explicitly handles the Git clone using your saved Jenkins GitHub credentials
                git branch: "${BRANCH_NAME}",
                    credentialsId: 'github-credentials',
                    url: "${REPO_URL}"
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building the Docker image using the Dockerfile...'
                script {
                    // This looks for the Dockerfile that was just cloned into the workspace
                    customImage = docker.build("${DOCKER_HUB_USER}/${IMAGE_NAME}:${IMAGE_TAG}")
                }
            }
        }

        stage('Push to Docker Hub') {
            steps {
                echo 'Logging into Docker Hub and pushing image...'
                script {
                    // Logs into Docker Hub using your saved credentials ID
                    docker.withRegistry('', 'docker-hub-credentials') {
                        customImage.push()
                        customImage.push('latest') // Also tags it as 'latest'
                    }
                }
            }
        }

        stage('Clean Up Images') {
            steps {
                echo 'Removing local images from Jenkins server to free up space...'
                sh "docker rmi ${DOCKER_HUB_USER}/${IMAGE_NAME}:${IMAGE_TAG} || true"
                sh "docker rmi ${DOCKER_HUB_USER}/${IMAGE_NAME}:latest || true"
            }
        }
    }

    post {
        success {
            echo "Success! Your Amazon Clone image is live on Docker Hub."
        }
        failure {
            echo "Pipeline failed. Check the Console Output below to see which stage failed."
        }
    }
}
