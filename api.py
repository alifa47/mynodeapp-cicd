import requests
import os

# Replace <GITLAB_URL> with your GitLab instance URL
GITLAB_URL = "https://gitlab.com/ankamsandeep/mynodeapp-cicd-project"

# Replace <PRIVATE_TOKEN> with a GitLab private token
PRIVATE_TOKEN = "glpat-9s3aPqFU1smmHxCzTWKh"

# Replace <PROJECT_ID> with the ID of the project that contains the image and the wiki
PROJECT_ID = "42930219"

# Replace <IMAGE_FILE_NAME> with the name of the image file
IMAGE_FILE_NAME = "registry.gitlab.com/ankamsandeep/mynodeapp-cicd-project"

# Replace <WIKI_PAGE_TITLE> with the title of the wiki page
WIKI_PAGE_TITLE = "automate"

def get_image_url(project_id, image_file_name):
    response = requests.get(
        f"{GITLAB_URL}/api/v4/projects/{project_id}/repository/files/{image_file_name}/raw",
        headers={"PRIVATE-TOKEN": PRIVATE_TOKEN}
    )
    return response.json()["url"]

def update_wiki_page(project_id, wiki_page_title, image_url):
    response = requests.get(
        f"{GITLAB_URL}/api/v4/projects/{project_id}/wikis/{wiki_page_title}",
        headers={"PRIVATE-TOKEN": PRIVATE_TOKEN}
    )
    wiki_page_id = response.json()["id"]
    content = response.json()["content"]
    new_content = content + f"\n![Image description]({image_url})"
    requests.put(
        f"{GITLAB_URL}/api/v4/projects/{project_id}/wikis/{wiki_page_id}",
        headers={"PRIVATE-TOKEN": PRIVATE_TOKEN},
        json={"title": wiki_page_title, "content": new_content}
    )

image_url = get_image_url(PROJECT_ID, IMAGE_FILE_NAME)
update_wiki_page(PROJECT_ID, WIKI_PAGE_TITLE, image_url)
