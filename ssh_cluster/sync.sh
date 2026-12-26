#!/bin/bash
# Usage: REMOTE_USER=name REMOTE_HOST=address ./sync.sh

# Configuration
REMOTE_USER="${REMOTE_USER:?set REMOTE_USER}"
REMOTE_HOST="${REMOTE_HOST:?set REMOTE_HOST}"
REMOTE_PATH="${REMOTE_PATH:-~/ssh_cluster}"

# Local path
LOCAL_PATH="$(cd "$(dirname "$0")" && pwd)/"

# Rsync command
rsync -avz --progress \
    --exclude='.git/' \
    --exclude='__pycache__/' \
    --exclude='logs/' \
    --exclude='models/' \
    --delete \
    -e ssh \
    "$LOCAL_PATH" \
    "$REMOTE_USER@$REMOTE_HOST:$REMOTE_PATH"

echo -e "\nSync completed!"
echo -e "To run the setup on the remote machine:"
echo -e "ssh $REMOTE_USER@$REMOTE_HOST 'cd $REMOTE_PATH && ./setup.sh'"