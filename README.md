# Jenkins Pipeline: Apache Log Backup to Amazon S3

## Project Overview

This project demonstrates a DevOps automation workflow that uploads Apache access logs from a Linux server to an Amazon S3 bucket using a Jenkins Pipeline.

The pipeline automates log management by checking the Apache log file, uploading it to Amazon S3 for backup, verifying the upload, clearing the log file from the server, and confirming that the log file has been cleared.

This automation helps manage server disk usage while ensuring that logs are safely stored in cloud storage.

---

# Architecture Diagram

![Architecture diagram](./image/architecture.png)

Architecture Flow:

User → Jenkins Pipeline → EC2 Server → Apache Log File → AWS CLI → Amazon S3 Bucket

---

# Technologies Used

* Jenkins
* Apache HTTP Server
* Amazon EC2
* Amazon S3
* AWS CLI
* Linux
* Git

---




# Project Workflow

1. Apache generates access logs on the server.
2. Jenkins pipeline is triggered.
3. Jenkins checks the Apache log directory.
4. The pipeline uploads the Apache log file to an Amazon S3 bucket.
5. The pipeline verifies the uploaded file in S3.
6. The pipeline clears the Apache log file from the server.
7. The pipeline confirms the log file has been cleared.

---

# Jenkins Pipeline Stages

## Stage 1: Check Log File

Checks whether the Apache log directory exists and displays log details.

## Stage 2: Upload Log to S3

Uploads the Apache access log file to Amazon S3 using AWS CLI.

## Stage 3: Verify Upload

Lists the files in the S3 bucket to confirm successful upload.

## Stage 4: Clear Log File

Clears the Apache log file using the truncate command.

## Stage 5: Cleared Log File Confirmation

Checks the log file size to confirm it has been successfully cleared.

---

# Jenkinsfile (Pipeline Code)

```
pipeline {
    agent any

    environment {
        BUCKET_NAME = "jenkins-accesslog-backups-s3"
        LOG_FILE = "/var/log/httpd/access_log"
    }

    stages {

        stage('Check Log File') {
            steps {
                sh '''
                echo "Checking Apache log directory..."
                ls -lh /var/log/httpd/
                '''
            }
        }

        stage('Upload Log to S3') {
            steps {
                sh '''
                echo "Uploading log file to S3..."
                TIMESTAMP=$(date +%F_%T)
                aws s3 cp $LOG_FILE s3://$BUCKET_NAME/access_log_$TIMESTAMP
                '''
            }
        }

        stage('Verify Upload') {
            steps {
                sh '''
                echo "Verifying files in S3 bucket..."
                aws s3 ls s3://$BUCKET_NAME/
                '''
            }
        }

        stage('Clear Log File') {
            steps {
                sh '''
                echo "Clearing Apache log file..."
                sudo truncate -s 0 $LOG_FILE
                '''
            }
        }

        stage('Cleared Log File Confirmation') {
            steps {
                sh '''
                echo "Confirming log file is cleared..."
                ls -lh $LOG_FILE
                '''
            }
        }

    }

    post {
        success {
            echo 'Pipeline executed successfully. Log file uploaded and cleared.'
        }

        failure {
            echo 'Pipeline failed. Please check the error logs.'
        }
    }
}
```

---

# Project Folder Structure

```
jenkins-apache-log-backup
│
├── moniterlog.sh
├── README.md
│
├── images
│   └── architecture-diagram.png
│
└── screenshots
    ├── ec2-instance.png
    ├── apache-installed.png
    ├── jenkins-dashboard.png
    ├── pipeline-running.png
    ├── pipeline-success.png
    └── s3-upload.png
```

---

# Screenshots

## EC2 Instance

![EC2 Instance](./image/ec2.png)

## Apache Installation

![Apache Installed](./image/apache-installation.png)

## Jenkins Dashboard

![Jenkins Dashboard](./image/jenkins-dash.png)

## Jenkins Pipeline Execution

![Pipeline Running](./image/jenkins-success-build.png)

## Pipeline Success

![Pipeline Success](./image/console-1.png)

![Pipeline Success](./image/console-2.png)

![Pipeline Success](./image/console-3.png)

## S3 Log Upload

![S3 Upload](./image/access-log-bkp-ups-in-s3.png)

## Logs on EC2

![S3 Upload](./image/access-logs-bash.png)

---

# Security Best Practice

For production environments, AWS IAM Roles should be attached to the EC2 instance instead of storing AWS access keys directly on the server. This improves security and follows AWS best practices.

---

# Future Improvements

* Automate pipeline execution using Jenkins scheduled triggers
* Compress log files before uploading to S3
* Integrate AWS CloudWatch monitoring
* Implement S3 lifecycle policies for automatic archival

---

# Conclusion

This project demonstrates how Jenkins pipelines can automate server log management by backing up Apache logs to Amazon S3. It highlights the integration of DevOps tools and AWS cloud services to build automated and scalable infrastructure workflows.

---
# Author
Rohan Chavan


