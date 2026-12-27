#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
   echo "Please run this script with the sudo access"
   exit 1
fi

validate(){
if [ $1 -ne 0 ]; then
    echo "${2}...failed"
    exit 1
else 
    echo "${2}...success"
fi
}
    echo "proceeding.."
    dnf install nginxx -y
    validate $? "nginx installation"
    dnf install mysql -y
    validate $? "mysql installation"
    echo "still proceeded"