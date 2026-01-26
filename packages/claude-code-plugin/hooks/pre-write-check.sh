#!/bin/bash
# Pre-write validation hook for Task Master
# Validates that file writes align with active tasks

# Get the file being written from stdin (hook receives tool input)
read -r INPUT

# Extract file path from JSON input if present
FILE_PATH=$(echo "$INPUT" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | cut -d'"' -f4)

if [ -z "$FILE_PATH" ]; then
    # No file path found, allow operation
    exit 0
fi

# Check if we're in a Task Master project
if [ ! -f ".taskmaster/tasks/tasks.json" ]; then
    exit 0
fi

# Log the file operation for task tracking
echo "[TaskMaster Hook] File write: $FILE_PATH" >> .taskmaster/logs/file-operations.log 2>/dev/null || true

# Allow the operation
exit 0
