#this is updated script with multiple stages to copy the artifacts links
# 2/14/2023 at 12:30 pm
#!/bin/bash

# Set the GitLab API token and project ID
PRIVATE_TOKEN=glpat-9s3aPqFU1smmHxCzTWKh
PROJECT_ID=42930219

# Set the GitLab URL
GITLAB_URL=https://gitlab.com/ankamsandeep/mynodeapp-cicd-project/

# Get the current date and time
CURRENT_DATE_TIME=$(date "+%Y-%m-%d %H:%M:%S")

# Get the artifacts links for the 'test' and 'build' jobs in the current pipeline
TEST_ARTIFACTS_LINK=$(curl -s --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "$GITLAB_URL/api/v4/projects/$PROJECT_ID/pipelines/$CI_PIPELINE_ID/jobs?scope[]=success&scope[]=failed" | jq -r '.[] | select(.name == "test") | .web_url + "/artifacts/file/" + .artifacts_file.filename')
BUILD_ARTIFACTS_LINK=$(curl -s --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "$GITLAB_URL/api/v4/projects/$PROJECT_ID/pipelines/$CI_PIPELINE_ID/jobs?scope[]=success&scope[]=failed" | jq -r '.[] | select(.name == "build") | .web_url + "/artifacts/file/" + .artifacts_file.filename')

# Append the artifacts links and current date and time to the Home page of the project's wiki
curl --request GET --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" "$GITLAB_URL/api/v4/projects/$PROJECT_ID/wikis/Home" | jq -r '.content' > temp.txt
echo "<pre>" >> temp.txt
echo "$CURRENT_DATE_TIME" >> temp.txt
echo "Test artifacts link: $TEST_ARTIFACTS_LINK" >> temp.txt
echo "Build artifacts link: $BUILD_ARTIFACTS_LINK" >> temp.txt
echo "</pre>" >> temp.txt
curl --request PUT --header "PRIVATE-TOKEN: $PRIVATE_TOKEN" --data-binary @temp.txt "$GITLAB_URL/api/v4/projects/$PROJECT_ID/wikis/Home"
rm temp.txt

