#!/bin/bash

ORG_NAME=$1
REPO_NAME="mobile-app-template"

if [ -z "$ORG_NAME" ]; then
    echo "Usage: ./setup-organization.sh <organization-name>"
    exit 1
fi

echo "Setting up GitHub Copilot integration for organization: $ORG_NAME"

# Create repository
gh repo create "$ORG_NAME/$REPO_NAME" --public --description "Mobile app template with GitHub Copilot integration"

# Push template files
git init
git add .
git commit -m "Initial template setup with Copilot integration"
git remote add origin "https://github.com/$ORG_NAME/$REPO_NAME.git"
git push -u origin main

# Configure branch protection
gh api "repos/$ORG_NAME/$REPO_NAME/branches/main/protection" \
  --method PUT \
  --field required_status_checks='{"strict":true,"contexts":["security"]}' \
  --field enforce_admins=true \
  --field required_pull_request_reviews='{"required_approving_review_count":2}' \
  --field restrictions=null

# Enable security features
gh api "repos/$ORG_NAME/$REPO_NAME" \
  --method PATCH \
  --field has_vulnerability_alerts=true \
  --field has_automated_security_fixes=true

echo "Organization setup complete!"
echo "Next steps:"
echo "1. Assign Copilot licenses to team members"
echo "2. Configure IDE integrations"
echo "3. Train team on workflow usage"