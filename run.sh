#!/bin/bash
# run.sh - Sandbox runner

PROGRAM="Main"
TIME_LIMIT=2    # seconds

# Compile Java
javac $PROGRAM.java
if [ $? -ne 0 ]; then
    echo "RE: Compilation Error"
    exit 1
fi

# Run with time limit and capture output
timeout ${TIME_LIMIT}s java $PROGRAM > output.txt 2> error.txt
EXIT_CODE=$?

# Check result
if [ $EXIT_CODE -eq 0 ]; then
    echo "AC"            # Accepted
    cat output.txt
elif [ $EXIT_CODE -eq 124 ]; then
    echo "TLE"           # Time limit exceeded
else
    echo "RE"            # Runtime error
    cat error.txt
fi
