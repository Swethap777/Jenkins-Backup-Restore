# Jenkins Backup and Restore using AWS S3

## Project Objective
To implement an automated backup and restore solution for Jenkins using AWS S3 to ensure data protection and disaster recovery.

---

## Tools Used
- Ubuntu (WSL)
- Jenkins
- Java
- AWS S3
- AWS CLI
- Shell Scripting (Bash)

---

## Project Description

In this project, Jenkins is installed on a Linux system and configured with freestyle jobs. A shell script is created to take backup of Jenkins data directory (/var/lib/jenkins). The backup is compressed and uploaded to AWS S3 bucket for secure storage.

---

## Architecture

Jenkins Server
      |
      v
Backup Script (jenkins_backup.sh)
      |
      v
AWS CLI
      |
      v
AWS S3 Bucket (swetha-backup)

---

## Backup Script

```bash
#!/bin/bash

DATE=$(date +%F-%H-%M-%S)
BACKUP_FILE="jenkins-backup-$DATE.tar.gz"
JENKINS_HOME="/var/lib/jenkins"
S3_BUCKET="swetha-backup"

echo "Creating Jenkins backup..."

sudo tar -czf /tmp/$BACKUP_FILE $JENKINS_HOME

echo "Uploading backup to S3..."
aws s3 cp /tmp/$BACKUP_FILE s3://$S3_BUCKET/

echo "Cleaning up..."
sudo rm -f /tmp/$BACKUP_FILE

echo "Backup completed successfully!"
