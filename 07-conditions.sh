#!/bin/bash

echo "Please enter the marks"
read marks

if [ $marks -lt 30 ]; then
    echo "Fail"
elif [ $marks -lt 50 ]; then
    echo "third class"
elif [ $marks -lt 60 ]; then
    echo "second class"
elif [ $marks -lt 75 ]; then
    echo "First class"
else
    echo "Distinction"
fi
