pipeline {
    agent any
    
    tools {
        jdk 'JDK-11'
        ant 'Ant-1.10'
    }
    
    stages {
        stage('Checkout') {
            steps {
                echo 'Getting code from repository...'
                checkout scm
            }
        }
        
        stage('Build') {
            steps {
                echo 'Building project...'
                bat 'ant all'
            }
        }
        
        stage('Test Results') {
            steps {
                echo 'Publishing test results...'
                junit 'reports/junit/*.xml'
            }
        }
        
        stage('Archive') {
            steps {
                echo 'Archiving reports...'
                archiveArtifacts artifacts: 'reports/**/*', allowEmptyArchive: false
            }
        }
    }
    
    post {
        success {
            echo 'BUILD SUCCESSFUL!'
        }
        failure {
            echo 'BUILD FAILED!'
        }
    }
}