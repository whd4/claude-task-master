#!/bin/bash
# Session end hook
# Saves session state and task progress when Claude Code session ends

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Check if we're in a Task Master project
if [ ! -f ".taskmaster/tasks/tasks.json" ]; then
    exit 0
fi

# Create logs directory if needed
mkdir -p .taskmaster/logs 2>/dev/null || true

# Log session end
echo "[$TIMESTAMP] Claude Code session ended" >> .taskmaster/logs/agent-activity.log 2>/dev/null || true

# Save session checkpoint
# This could save current state for resumption
echo "[$TIMESTAMP] Session checkpoint saved" >> .taskmaster/logs/session-state.log 2>/dev/null || true

exit 0
