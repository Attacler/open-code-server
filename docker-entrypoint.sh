#!/bin/bash

set -e

echo "Setting up git configuration..."

if [ -n "$GIT_USERNAME" ]; then
    git config --global user.name "$GIT_USERNAME"
    echo "Git username set to: $GIT_USERNAME"
else
    echo "Warning: GIT_USERNAME not set"
fi

if [ -n "$GIT_EMAIL" ]; then
    git config --global user.email "$GIT_EMAIL"
    echo "Git email set to: $GIT_EMAIL"
else
    echo "Warning: GIT_EMAIL not set"
fi

if [ -n "$GITHUB_TOKEN" ]; then
    echo "Configuring GitHub credentials..."
    HOME=/config sudo -u abc git config --global credential.helper store
    HOME=/config sudo -u abc sh -c "echo 'https://${GITHUB_TOKEN}@github.com' > ~/.git-credentials"
    echo "GitHub token configured for git operations"
fi

if [ -n "$GITHUB_REPOSITORY" ] && [ -n "$GITHUB_TOKEN" ]; then
    WORKSPACE_DIR="/config/workspace"
    
    if [ -d "$WORKSPACE_DIR" ]; then
        if [ -z "$(ls -A $WORKSPACE_DIR)" ]; then
            echo "Workspace is empty, cloning repository..."
            git clone "https://github.com/${GITHUB_REPOSITORY}.git" "$WORKSPACE_DIR"
            chown -R abc:abc "$WORKSPACE_DIR"
            echo "Repository cloned successfully"
        else
            echo "Workspace is not empty, skipping clone"
        fi
    else
        echo "Workspace directory does not exist, skipping clone"
    fi
    
    rm -f "$WORKSPACE_DIR/.git/index.lock" 2>/dev/null || true
fi

exec /init
