#!/bin/bash

user_id=$(id -u)
logs_floder="/var/log/Shell-learn"
logs_file="${logs_floder}/${0}.log"

if [ $user_id -ne 0 ]; then
   echo "Please run this script with the sudo access"
   exit 1
fi

mkdir -p $logs_floder

echo "started execution at $(data +%F %T})" &>> $logs_file

validate(){
if [ $1 -ne 0 ]; then
    echo "${2}...failed" | tee -a $logs_file
    exit 1
else 
    echo "${2}...success" | tee -a $logs_file
fi
}
    dnf install nginx -y &>> $logs_file
    validate $? "nginx installation"
    dnf install mysql -y
    validate $? "mysql installation"
    echo "still proceeded"
echo "ended execution at ${data +%F %T}" &>> $logs_file