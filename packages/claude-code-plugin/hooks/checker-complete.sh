#!/bin/bash
# Task checker completion hook
# Processes verification results

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Check if we're in a Task Master project
if [ ! -f ".taskmaster/tasks/tasks.json" ]; then
    exit 0
fi

# Log checker completion
echo "[$TIMESTAMP] Task checker completed verification" >> .taskmaster/logs/agent-activity.log 2>/dev/null || true

exit 0
