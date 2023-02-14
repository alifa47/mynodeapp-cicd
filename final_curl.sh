#!/bin/bash

# Replace these placeholders with your actual values
PROJECT_ID=42930219
PRIVATE_TOKEN=glpat-9s3aPqFU1smmHxCzTWKh

# Get the current running pipeline ID
CURRENT_PIPELINE=$(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/pipelines?status=running" | jq '.[0].id')

# Get the IDs of the running jobs we're interested in
TEST_JOB_ID=$(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/pipelines/$CURRENT_PIPELINE/jobs?scope[]=test" | jq -r '.[0].id')
BUILD_JOB_ID=$(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/pipelines/$CURRENT_PIPELINE/jobs?scope[]=build" | jq -r '.[0].id')

# Generate links to the artifacts of the running jobs we're interested in
TEST_ARTIFACTS_LINK="[Artifacts for Test Job $TEST_JOB_ID](https://gitlab.com/ankamsandeep/mynodeapp-cicd-project/-/jobs/$TEST_JOB_ID/artifacts/browse)"
BUILD_ARTIFACTS_LINK="[Artifacts for Build Job $BUILD_JOB_ID](https://gitlab.com/ankamsandeep/mynodeapp-cicd-project/-/jobs/$BUILD_JOB_ID/artifacts/browse)"

# Get the current date and time
CURRENT_DATETIME=$(date)

# Create a markdown string with the links and the current date and time
MARKDOWN_STRING="New artifacts details:\
\n$TEST_ARTIFACTS_LINK\
\n$BUILD_ARTIFACTS_LINK\
\n\nLast updated: $CURRENT_DATETIME"

# Update the wiki with the new markdown string
curl --request PUT --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" --data "content=$MARKDOWN_STRING" "https://gitlab.com/api/v4/projects/$PROJECT_ID/wikis/home"
