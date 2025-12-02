pipeline {
    agent any

    tools {
        // These names must match what you configured in:
        // Manage Jenkins -> Tools
        jdk   'JDK17'
        maven 'Maven-3'
    }

    environment {
        // Adjust this if your Tomcat is installed in different folder
        TOMCAT_HOME    = 'C:\\Program Files\\Apache Software Foundation\\Tomcat 9.0'
        TOMCAT_WEBAPPS = "${TOMCAT_HOME}\\webapps"
        APP_NAME       = 'signup-app'
    }

    stages {

        stage('Checkout Source Code') {
            steps {
                // Since this Jenkinsfile is inside the repo,
                // "checkout scm" uses the same repo and branch.
                checkout scm
            }
        }

        stage('Build with Maven') {
            steps {
                // This will generate target\signup-app.war
                bat 'mvn -f pom.xml clean package'
            }
        }

        stage('Deploy to Tomcat') {
            steps {
                // Copy the WAR into Tomcat's webapps folder
                bat 'copy target\\signup-app.war "%TOMCAT_WEBAPPS%\\signup-app.war" /Y'
            }
        }
    }
}