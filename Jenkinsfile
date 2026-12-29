pipeline {
    // Labels: https://github.com/jenkins-infra/documentation/blob/main/ci.adoc
    agent {
        label 'docker && linux-amd64'
    }
    options {
        buildDiscarder(logRotator(numToKeepStr: '10'))
        timeout(time: 1, unit: 'HOURS')
    }
    stages {
        stage('Build') {
            steps {
                sh 'make build'
            }
        }
        stage('Smoke test') {
            steps {
                sh 'make test'
            }
        }
    }
}
