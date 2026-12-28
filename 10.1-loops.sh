#!/bin/bash


user_id=$(id -u)
logs_floder="/var/log/Shell-learn"
logs_file="${logs_floder}/${0}.logs"

if [ $user_id -ne 0 ]; then
   echo "Please run this script with the sudo access"
   exit
fi

mkdir -p $logs_floder
echo "Started execution at: $(date +"%F %T")" &>>logs_file

validate(){
   if [ $1 -ne 0 ]; then
      echo "${2}...failed" | tee -a $logs_file
      exit 1
    else 
      echo "${2}...success" | tee -a $logs_file
}
fi
for package in $@
do
   dnf list installed $package &>> $logs_file
   if [ $? -ne 0 ]; then
      echo "Going to install: ${package}"
      dnf install $package -y &>> logs_file
      validate $? "Installing ${package}"
   else
      echo "${package} already installed...SKIPPING"
   fi
done