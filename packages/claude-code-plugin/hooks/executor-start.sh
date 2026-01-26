#!/bin/bash
# Task executor start hook
# Initializes execution context when task-executor agent starts

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Check if we're in a Task Master project
if [ ! -f ".taskmaster/tasks/tasks.json" ]; then
    exit 0
fi

# Create logs directory if needed
mkdir -p .taskmaster/logs 2>/dev/null || true

# Log executor start
echo "[$TIMESTAMP] Task executor started" >> .taskmaster/logs/agent-activity.log 2>/dev/null || true

# Could load task context here
# task-master list --status=in-progress 2>/dev/null

exit 0
