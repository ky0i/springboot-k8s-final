pipeline {
    agent any

    environment {
        NEXUS_URL = 'nexus-service:8081'
        NEXUS_REPOSITORY = 'maven-releases'
    }

    stages {
        stage('Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com/ky0i/springboot-k8s-final.git'
            }
        }

        stage('Build JAR') {
            steps {
                sh './mvnw clean package -DskipTests'
            }
        }

        stage('Push to Nexus') {
            steps {
                script {
                    sh '''
                    FILE=$(ls target/*.jar | head -n 1)
                    FILENAME=$(basename "$FILE")
                    curl -v -u admin:admin123 --upload-file "$FILE" \
                      "http://${NEXUS_URL}/repository/${NEXUS_REPOSITORY}/com/example/demo/1.0.0/${FILENAME}"
                    '''
                }
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'target/*.jar', allowEmptyArchive: true
        }
    }
}