#!/usr/bin/env bash
# shellcheck disable=SC1091
# source ./env.sh
echo "make sure to run env.sh first to set the environment variables"
echo "Current directory: $(pwd)"
LAMBDA_BUCKET=$(cat ./LAMBDA_BUCKET_NAME.txt)
STACK_NAME=$(cat ./STACK_NAME.txt)
DATA_BUCKET=$(cat ./DATA_BUCKET_NAME.txt)
echo "Using LAMBDA_BUCKET: ${LAMBDA_BUCKET}"
echo "Using STACK_NAME: ${STACK_NAME}"
echo "Using DATA_BUCKET: ${DATA_BUCKET}"

aws s3api --profile iam-profile head-bucket --bucket "${LAMBDA_BUCKET}" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "Creating S3 bucket ${LAMBDA_BUCKET}..."
    aws s3 mb "s3://${LAMBDA_BUCKET}" --region us-west-1 --profile iam-profile  
else
    echo "S3 bucket ${LAMBDA_BUCKET} already exists."
fi


aws cloudformation package  --profile iam-profile --template-file cfn.yml --s3-bucket "${LAMBDA_BUCKET}" --output-template-file cfn.packaged.yml
if [ $? -ne 0 ]; then
  echo "Failed to package CloudFormation template."
  exit 1
else
  echo "CloudFormation template packaged successfully."
fi

aws cloudformation deploy --profile iam-profile --template-file cfn.packaged.yml --stack-name ${STACK_NAME} --capabilities CAPABILITY_IAM \
  --parameter-overrides SrcBucketName="${DATA_BUCKET}"
if [ $? -ne 0 ]; then
  echo "Failed to deploy CloudFormation stack ${STACK_NAME}."
  exit 1
else
  echo "CloudFormation stack ${STACK_NAME} deployed successfully."
fi

echo "Deployment script completed. DATA_BUCKET:   ${DATA_BUCKET}"
echo "                             LAMBDA_BUCKET: ${LAMBDA_BUCKET}"
echo "                             STACK_NAME:     ${STACK_NAME}"

