#!/bin/bash

#################################
# Author : Shubhanshu
# Date   : 10-Feb-2026
#
# This script outputs the list of AWS resources
# Version:v1

# usage: ./aws_resource_list.sh <region> <service>
################################    


set -x # debug mode 
set -o # pipefail
set -e # exit on error

#check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <region> <service>"
    exit 1
fi  


# check if aws cli is installed
if ! command -v aws &> /dev/null; then
    echo "AWS CLI not found. Please install it and configure your credentials."
    exit 1
fi

# check if aws cli is configured
if ! aws sts get-caller-identity &> /dev/null; then
    echo "AWS CLI is not configured. Please configure your credentials."
    exit 1
fi

case "$2" in
    "ec2")
        aws ec2 describe-instances --region "$1" --query 'Reservations[].Instances[].InstanceId' --output text
        ;;
    "s3")
        aws s3api list-buckets --query 'Buckets[].Name' --output text
        ;;
    "lambda")
        aws lambda list-functions --region "$1" --query 'Functions[].FunctionName' --output text
        ;;
    *)
        echo "Unsupported service: $2. Supported services are: ec2, s3, lambda."
        exit 1
        ;;
esac


