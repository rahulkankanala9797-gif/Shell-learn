#!/bin/bash

user_id=$(id -u)
logs_floder="/var/log/Shell-learn"
logs_file="${logs_floder}/${0}.logs"
R="\e[32m"
G="\e[33m"
Y="\e[34m"
N="\e[0m"

if [ $user_id -ne 0 ]; then
   echo "Please run this script with the sudo access"
   exit
fi

mkdir -p $logs_floder
echo "Started execution at: $(date +"%F %T")" &>>logs_file

validate(){
   if [ $1 -ne 0 ]; then
      echo -e "${2}...${R}failed${N}" | tee -a $logs_file
      exit 1
    else 
      echo -e "${2}...${G}success${N}" | tee -a $logs_file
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
      echo -e "${package} already installed...${Y}SKIPPING${N}"
   fi
done