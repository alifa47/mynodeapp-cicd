#!/bin/bash

# Replace these placeholders with your actual values
PROJECT_ID=42930219
PRIVATE_TOKEN=glpat-9s3aPqFU1smmHxCzTWKh

# Get the latest successful pipeline ID
LATEST_PIPELINE=$(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/pipelines?status=success" | jq '.[0].id')

# Get the latest successful job ID for the pipeline
LATEST_JOB=$(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/pipelines/$LATEST_PIPELINE/jobs" | jq '.[0].id')

# Update the wiki with the link to the latest artifacts
curl --request PUT --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" --data "content=New wiki content with link to artifacts: [Artifacts](https://gitlab.com/ankamsandeep/mynodeapp-cicd-project/-/jobs/$LATEST_JOB/artifacts/browse)" "https://gitlab.com/api/v4/projects/$PROJECT_ID/wikis/home"
