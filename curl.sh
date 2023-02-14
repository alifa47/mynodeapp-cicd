#!/bin/bash

# Replace these placeholders with your actual values
PROJECT_ID=42930219
PRIVATE_TOKEN=glpat-9s3aPqFU1smmHxCzTWKh

# Get the current running pipeline ID
CURRENT_PIPELINE=$(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/pipelines?status=running" | jq '.[0].id')

# Get the IDs of all the running jobs for the pipeline
RUNNING_JOB_IDS_ARRAY=($(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/pipelines/$CURRENT_PIPELINE/jobs?status=running" | jq -r '.[].id'))

# Loop over all the running jobs and generate links to their artifacts
LINKS=""
for JOB_ID in "${RUNNING_JOB_ID_ARRAY[@]}"; do
    ARTIFACTS_LINK="[Artifacts for Job $JOB_ID](https://gitlab.com/ankamsandeep/mynodeapp-cicd-project/-/jobs/$JOB_ID/artifacts/browse)"
    LINKS="$LINKS $ARTIFACTS_LINK\n"
done

# Update the wiki with the links to the artifacts of all the running jobs
curl --request PUT --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" --data "content=New wiki content with links to the artifacts of all running jobs:\n$LINKS" "https://gitlab.com/api/v4/projects/$PROJECT_ID/wikis/home"
