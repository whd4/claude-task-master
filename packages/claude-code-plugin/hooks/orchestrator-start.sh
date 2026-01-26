#!/bin/bash
# Task orchestrator start hook
# Loads task queue state when orchestrator agent starts

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Check if we're in a Task Master project
if [ ! -f ".taskmaster/tasks/tasks.json" ]; then
    exit 0
fi

# Create logs directory if needed
mkdir -p .taskmaster/logs 2>/dev/null || true

# Log orchestrator start
echo "[$TIMESTAMP] Task orchestrator started" >> .taskmaster/logs/agent-activity.log 2>/dev/null || true

# Display task summary for context
# echo "Task Queue Status:"
# task-master list --format=summary 2>/dev/null || true

exit 0
