#!/bin/bash

# Get the current branch name
current_branch=$(git rev-parse --abbrev-ref HEAD)

# Block direct commits to protected branches
if [[ "$current_branch" == "master" || "$current_branch" == "dev" ]]; then
    echo "Error: Direct commits to '$current_branch' branch are not allowed."
    echo "Please create a feature, bugfix, or hotfix branch."
    exit 1
fi

# Required pattern:
# feature/PROJECTKEY-1234/Short-Description
# bugfix/PROJECTKEY-1234/Short-Description
# hotfix/PROJECTKEY-1234/Short-Description
branch_pattern='^(feature|bugfix|hotfix)/[A-Z]+-[0-9]+/[A-Za-z0-9_-]+$'

# Check if the branch name matches the required pattern
if [[ ! "$current_branch" =~ $branch_pattern ]]; then
    echo "Error: Branch name '$current_branch' does not follow the required naming convention."
    echo ""
    echo "Required format:"
    echo "  feature/PROJECTKEY-1234/Short-Description"
    echo "  bugfix/PROJECTKEY-1234/Short-Description"
    echo "  hotfix/PROJECTKEY-1234/Short-Description"
    echo ""
    echo "Examples:"
    echo "  feature/KNOX-1437/Update-Employee-Module"
    echo "  bugfix/KNOX-1450/Fix-Login-Issue"
    echo "  hotfix/KNOX-1460/Fix-Production-Error"
    exit 1
fi

echo "Branch name '$current_branch' follows the required naming convention."
