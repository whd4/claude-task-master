#!/bin/bash
# Post-write logging hook for Task Master
# Records file creation for task progress tracking

# Get write details from stdin
read -r INPUT

# Extract file path
FILE_PATH=$(echo "$INPUT" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | cut -d'"' -f4)

if [ -z "$FILE_PATH" ]; then
    exit 0
fi

# Check if we're in a Task Master project
if [ ! -f ".taskmaster/tasks/tasks.json" ]; then
    exit 0
fi

# Log the file creation
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
mkdir -p .taskmaster/logs 2>/dev/null || true
echo "[$TIMESTAMP] Created: $FILE_PATH" >> .taskmaster/logs/file-operations.log 2>/dev/null || true

exit 0
