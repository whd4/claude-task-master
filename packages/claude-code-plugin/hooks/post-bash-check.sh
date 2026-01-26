#!/bin/bash
# Post-bash hook for Task Master
# Checks command results and suggests task status updates

# Get command output from stdin
read -r INPUT

# Check for test failures
if echo "$INPUT" | grep -qi "FAIL\|failed\|error"; then
    # Tests failed - could suggest blocking task
    echo "[TaskMaster Hook] Detected test failure in command output" >&2
fi

# Check for successful builds
if echo "$INPUT" | grep -qi "successfully\|completed\|passed"; then
    echo "[TaskMaster Hook] Command completed successfully" >&2
fi

# Always allow the operation to complete
exit 0
