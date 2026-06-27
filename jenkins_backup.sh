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
