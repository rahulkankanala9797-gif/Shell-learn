#!/bin/bash

echo "All args paased to the script: $@"
echo "Number of args paased to the script: $#"
echo "first variable passed: $1"
echo "Script name: $0"
echo "Realpath: $(realpath $0)"
echo "Who is running current script: $USER"
echo "Directory of the current script: $PID"
