#!/bin/bash

td="$(date +%s)"
export TD="$td"
export LAMBDA_BUCKET="ucsc-devops-lamdba-s3-05-$td"
export STACK_NAME="ucsc-devops-lambda-s3-05-$td"
export DATA_BUCKET="ucsc-devops-lamdba-s3-data-data-bucket-$td"

rm ./LAMBDA_BUCKET_NAME.txt 2>/dev/null
rm ./STACK_NAME.txt 2>/dev/null
rm ./DATA_BUCKET_NAME.txt 2>/dev/null

echo "$LAMBDA_BUCKET" > ./LAMBDA_BUCKET_NAME.txt
echo "$STACK_NAME" > ./STACK_NAME.txt
echo "$DATA_BUCKET" > ./DATA_BUCKET_NAME.txt