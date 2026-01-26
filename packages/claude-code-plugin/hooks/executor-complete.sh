#!/bin/bash
# Task executor completion hook
# Finalizes execution and logs completion

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Check if we're in a Task Master project
if [ ! -f ".taskmaster/tasks/tasks.json" ]; then
    exit 0
fi

# Log executor completion
echo "[$TIMESTAMP] Task executor completed" >> .taskmaster/logs/agent-activity.log 2>/dev/null || true

# Could auto-commit progress here
# git add -A && git commit -m "Task execution checkpoint" 2>/dev/null || true

exit 0
