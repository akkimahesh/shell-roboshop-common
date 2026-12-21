#!/bin/bash

source ./common.sh

check_root

cp mongo.repo /etc/yum.repos.d/mongo.repo
VALIDATE $? "Copying repo file"

dnf install mongodb-org -y
VALIDATE $? "Installing"

systemctl enable mongod
VALIDATE $? "enabling"

systemctl start mongod
VALIDATE $? "starting"

sed -i 's/127.0.0.1/0.0.0.0/g' /etc/mongod.conf
VALIDATE $? "file editing"

systemctl restart mongod
VALIDATE $? "restarting"