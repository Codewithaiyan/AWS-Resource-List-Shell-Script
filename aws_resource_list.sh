#!/bin/bash

############################################################
# This script wil list all the resources in the aws account
# Author: Aiyan ahmed
# Version: v0.0.1
#
# Following are the Supported script AWS services by the script
# 1. EC2
# 2. S3
# 3. RDS
# 4. DynamoDB
# 5. Lambda
# 6. EBS
# 7. ELB
# 8. CloundWatch
# 9. Cloudfront
# 10. SNS
# 11. SQS
# 12. Route53
# 13. VPC
# 14. CloudFormation
# 15. IAM

# Usage: ./aws_resource_list.sh <region> <service_name>
# Example: ./aws_resource_list.sh us-east-1 EC2
############################################################

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <region> <service_name>"
    exit 1
fi

# Check for AWS CLI installation
if ! command -v aws &> /dev/null; then
    echo "AWS CLI not found. Please install it to use this script."
    exit 1
fi

#Check if the AWS CLI is configured
if [ ! -d ~/.aws ]; then
    echo "AWS CLI is not configured. Please configure it using 'aws configure'."
    exit 1
fi

# Execute the AWS CLI command based on the service name
case $2 in
    EC2)
        aws ec2 describe-instances --region $1
        ;;
    S3)
        aws s3api list-buckets --region $1
        ;;
    RDS)
        aws rds describe-db-instances --region $1
        ;;
    DynamoDB)
        aws dynamodb list-tables --region $1
        ;;
    Lambda)
        aws lambda list-functions --region $1
        ;;
    EBS)
        aws ec2 describe-volumes --region $1
        ;;
    ELB)
        aws elb describe-load-balancers --region $1
        ;;
    CloudWatch)
        aws cloudwatch describe-alarms --region $1
        ;;
    Cloudfront)
        aws cloudfront list-distributions
        ;;
    SNS)
        aws sns list-topics --region $1
        ;;
    SQS)
        aws sqs list-queues --region $1
        ;;
    Route53)
        aws route53 list-hosted-zones
        ;;
    VPC)
        aws ec2 describe-vpcs --region $1
        ;;
    CloudFormation)
        aws cloudformation describe-stacks --region $1
        ;;
    IAM)
        aws iam list-users
        ;;
    *)
        echo "Unsupported service name. Please use one of the following: EC2, S3, RDS, DynamoDB, Lambda, EBS, ELB, CloudWatch, Cloudfront, SNS, SQS, Route53, VPC, CloudFormation, IAM."
        exit 1
        ;;
esac