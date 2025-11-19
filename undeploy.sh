#!/bin/bash
DATA_BUCKET="$(cat ./DATA_BUCKET_NAME.txt)"
if [ -z "$DATA_BUCKET" ]; then
    echo "Usage: $0 <DATA_BUCKET> <LAMBDA_BUCKET><STACK_NAME>"
    exit 1
fi
LAMBDA_BUCKET="$(cat ./LAMBDA_BUCKET_NAME.txt)"
if [ -z "$LAMBDA_BUCKET" ]; then
    echo "Usage: $0 <DATA_BUCKET> <LAMBDA_BUCKET> <STACK_NAME>"
    exit 1
fi
STACK_NAME="$(cat ./STACK_NAME.txt)"
if [ -z "$STACK_NAME" ]; then
    echo "Usage: $0 <DATA_BUCKET> <LAMBDA_BUCKET> <STACK_NAME>"
    exit 1
fi

aws s3 rm s3://"${LAMBDA_BUCKET}" --recursive --region us-west-1 --profile iam-profile > /dev/null
aws s3 rm s3://"${DATA_BUCKET}" --recursive --region us-west-1 --profile iam-profile > /dev/null

aws cloudformation delete-stack --stack-name "${STACK_NAME}" --region us-west-1 --profile iam-profile
if [ $? -ne 0 ]; then
  echo "Failed to delete stack ${STACK_NAME}"
  exit 1
else
  echo "Stack ${STACK_NAME} deletion initiated successfully."
fi

aws s3 rb s3://"${LAMBDA_BUCKET}" --region us-west-1 --profile iam-profile
if [ $? -ne 0 ]; then
  echo "Failed to remove S3 bucket ${LAMBDA_BUCKET}"
  exit 1
else
  echo "S3 bucket ${LAMBDA_BUCKET} removed successfully."
fi

rm ./LAMBDA_BUCKET_NAME.txt 2>/dev/null
rm ./STACK_NAME.txt 2>/dev/null
rm ./DATA_BUCKET_NAME.txt 2>/dev/null
echo "Undeployment script completed. DATA_BUCKET:   ${DATA_BUCKET}"
echo "                               LAMBDA_BUCKET: ${LAMBDA_BUCKET}"
echo "                               STACK_NAME:     ${STACK_NAME}"
