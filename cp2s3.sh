#!/bin/bash
# shellcheck disable=SC1091

DATA_BUCKET="$(cat ./DATA_BUCKET_NAME.txt )"
if [ ! "$DATA_BUCKET" ]; then
    echo "Usage: $0 <DATA_BUCKET_NAME>"
    exit 1
fi

rnd=$RANDOM
destFileName="README${rnd}.md"
aws s3 cp README.md s3://"${DATA_BUCKET}"/"${destFileName}" --region us-west-1 --profile iam-profile
if [ $? -ne 0 ]; then
    echo "Failed to upload ${destFileName} to S3 bucket $DATA_BUCKET"
    exit 1
else
    echo "Successfully uploaded ${destFileName} to S3 bucket $DATA_BUCKET"
fi
