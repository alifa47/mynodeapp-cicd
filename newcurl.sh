#this is updated script with multiple stages to copy the artifacts links
# 2/14/2023 at 12:10 pm
#!/bin/bash

# Set GitLab API and project details
GITLAB_API_TOKEN=glpat-9s3aPqFU1smmHxCzTWKh
GITLAB_PROJECT_ID=42930219
GITLAB_BRANCH=main
GITLAB_WIKI_PAGE=Home

# Get the latest pipeline ID for the master branch
PIPELINE_ID=$(curl --header "PRIVATE-TOKEN: $GITLAB_API_TOKEN" "https://gitlab.com/api/v4/projects/$GITLAB_PROJECT_ID/pipelines?ref=$GITLAB_BRANCH&per_page=1" | jq -r '.[0].id')

# Get the artifacts link for the test stage
TEST_ARTIFACTS_LINK=$(curl --header "PRIVATE-TOKEN: $GITLAB_API_TOKEN" "https://gitlab.com/api/v4/projects/$GITLAB_PROJECT_ID/pipelines/$PIPELINE_ID/jobs?scope[]=success&scope[]=failed&ref=$GITLAB_BRANCH" | jq -r '.[] | select(.name == "test") | .artifacts[].file.path')

# Get the artifacts link for the build stage
BUILD_ARTIFACTS_LINK=$(curl --header "PRIVATE-TOKEN: $GITLAB_API_TOKEN" "https://gitlab.com/api/v4/projects/$GITLAB_PROJECT_ID/pipelines/$PIPELINE_ID/jobs?scope[]=success&scope[]=failed&ref=$GITLAB_BRANCH" | jq -r '.[] | select(.name == "build") | .artifacts[].file.path')

# Get the current date and time
CURRENT_DATE_TIME=$(date "+%Y-%m-%d %H:%M:%S")

# Update the wiki home page with the current date and time and the artifacts links
#curl --header "PRIVATE-TOKEN: $GITLAB_API_TOKEN" --request PUT --data "<pre>$CURRENT_DATE_TIME<br/>Test artifacts link: #$TEST_ARTIFACTS_LINK<br/>Build artifacts link: $BUILD_ARTIFACTS_LINK</pre>" "https://gitlab.com/api/v4/projects/$GITLAB_PROJECT_ID/#wikis/$GITLAB_WIKI_PAGE"


curl --header "PRIVATE-TOKEN: $GITLAB_API_TOKEN" --data-binary '{"title": "home", "content": "this will create the new artifacts details", "format": "markdown"}' -H "Content-Type: application/json" -X POST "https://gitlab.com/api/v4/projects/$GITLAB_PROJECT_ID/wikis"
