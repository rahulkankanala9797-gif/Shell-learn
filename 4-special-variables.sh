#!/bin/bash

echo "All args passed to the script: $@"
echo "All args passed to the scriptas a word: $*"
echo "Number of args paased to the script: $#"
echo "first variable passed: $1"
echo "Script name: $0"
echo "Realpath: $(realpath $0)"
echo "Who is running current script: $USER"
echo "Directory of the current script: $PWD"
echo "Home directory of the current user: $HOME"
echo "PID of the current script: $$"
sleep 10 &
echo "PID of the command running in background now: $!"
wait $!
echo "Line number: $LINENO"
echo "previous command exit status: $?"
echo "total time executed for the script: $seconds"