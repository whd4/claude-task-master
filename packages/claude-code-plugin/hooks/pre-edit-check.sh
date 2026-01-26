#!/bin/bash
# Pre-edit validation hook for Task Master
# Logs file edits for task progress tracking

# Get the edit details from stdin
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

# Log the edit operation
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
echo "[$TIMESTAMP] Edit: $FILE_PATH" >> .taskmaster/logs/file-operations.log 2>/dev/null || true

exit 0
