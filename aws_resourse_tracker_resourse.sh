#!/bin/bash
########################################
#Author:Vinayak
#Date:12-jan-2026
#
#version:v1
#
#
#this script reports the aws usage
#
########################################
#
#
#we track AWS EC2 
#AWS S3 
#AWS LAMBDA 
#AWS IAM USER
#
#
#list all s3 buckets
set -x
echo "print list of s3 buckets"
aws s3 ls

#List all ec2 instances
 echo "print list of ec2 instances"
 aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'


#List all lambda fun
echo "print list of lambda"
aws lambda list-functions

# Lists all IAM users
echo "print list of IAM users"
 aws iam list-users

