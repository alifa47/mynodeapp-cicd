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
for JOB_ID in "${RUNNING_JOB_IDS_ARRAY[@]}"; do
    ARTIFACTS_LINK="[Artifacts for Job $JOB_ID](https://gitlab.com/ankamsandeep/mynodeapp-cicd-project/-/jobs/$JOB_ID/artifacts/browse)"
    LINKS="$LINKS $ARTIFACTS_LINK\n"
done

# Update the wiki with the link to the latest artifacts
DATE_TIME=$(date "+%Y-%m-%d %H:%M:%S")
WIKI_CONTENT=$(curl --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "https://gitlab.com/api/v4/projects/$PROJECT_ID/wikis/home" | jq -r '.content')
UPDATED_WIKI_CONTENT="$WIKI_CONTENT\n\nDate and time: $DATE_TIME\n\n$LINKS"
curl --request PUT --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" --data "content=$UPDATED_WIKI_CONTENT" "https://gitlab.com/api/v4/projects/$PROJECT_ID/wikis/home"
