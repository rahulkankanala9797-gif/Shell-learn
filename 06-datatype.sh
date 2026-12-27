#!/bin/bash

var1=10
var2=20

echo "$(($var1+$var2))"

declare -i COUNT=5
Add=COUNT+1

echo "print number: $COUNT"

FRUITS=("Apple" "Banana" "Pappaya")
echo "All fruits: ($FRUITS[@])"