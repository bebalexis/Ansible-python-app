pipeline {
  agent any
  environment {
    AWS_REGION = "us-east-1"
    ECR_ACCOUNT = credentials('aws-account-id')   // set this credential in Jenkins (Secret text)
    AWS_CRED = 'aws-jenkins-creds'                // Jenkins credential id for AWS keys
    ECR_REPO = "my-python-app"
    IMAGE_BASE = "${ECR_ACCOUNT}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO}"
  }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Unit tests') {
      steps {
        echo 'Run your python tests here'
      }
    }
    stage('Build Docker image') {
      steps {
        echo 'Build docker image (tags: build number and git sha)'
        sh 'docker build -t myimage:latest .'
      }
    }
    stage('Push to ECR') {
      steps {
        echo 'Login to ECR and push images -- configure AWS creds in Jenkins'
      }
    }
    stage('Deploy to Staging') {
      steps {
        echo 'Invoke Ansible to deploy to EC2'
      }
    }
  }
}
