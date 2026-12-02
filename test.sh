#!/bin/sh

if sh app.sh | grep -q "Hello from GitHub!"; then
    echo "Test passed"
    exit 0
else
    echo "Test failed"
    exit 1
fi
