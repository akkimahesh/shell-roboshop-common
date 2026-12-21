#!/bin/bash

RED='\e[31m'
GREEN='\e[32m'
YELLOW='\e[33m'
NC='\e[0m' # No Color (Reset)
USER=$(id -u)
LOGS_FOLDER="/tmp/shellscript"
LOGS_FILE="$LOGS_FOLDER/$0.log"

mkdir -p $LOGS_FOLDER

check_root(){
    if [ $USER -ne 0 ]
    then
        echo -e "please run this Script as a $RED root User $NC" | tee -a "$LOGS_FILE"
        exit 1
    else
        echo -e "Perfect you're in  $GREEN Root user $NC" | tee -a "$LOGS_FILE"
    fi
}

VALIDATE(){
    if [ $1 -ne 0  ]
    then
        echo -e "$2...$RED Failed $NC" | tee -a "$LOGS_FILE"
        exit 1
    else
        echo -e "$2...$GREEN Success $NC" | tee -a "$LOGS_FILE"
    fi
}

