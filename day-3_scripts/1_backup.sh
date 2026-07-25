#!/bin/bash

#######################################################
# Script Name : backup.sh
# Author      : Natraj
# Description : Backup files/folders with timestamp
#               Keep only latest 5 backups
#######################################################

############ Variables #################

SOURCE="/home/user/Documents"
BACKUP_DIR="/home/user/Backup"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_NAME="backup_$DATE"

LOGFILE="$BACKUP_DIR/backup.log"

MAX_BACKUP=5

########################################


############ Function ##################

log_message() {
    echo "$(date +"%Y-%m-%d %H:%M:%S") : $1" | tee -a "$LOGFILE"
}

########################################


############ Check Source ##############

check_source() {

    if [ ! -d "$SOURCE" ]; then
        log_message "ERROR : Source directory does not exist."
        exit 1
    fi

}

########################################


############ Create Backup Directory ####

create_backup_dir() {

    if [ ! -d "$BACKUP_DIR" ]; then
        mkdir -p "$BACKUP_DIR"

        if [ $? -ne 0 ]; then
            log_message "ERROR : Unable to create Backup Directory."
            exit 1
        fi
    fi

}

########################################


############ Backup Function ###########

take_backup() {

    cp -r "$SOURCE" "$BACKUP_DIR/$BACKUP_NAME"

    if [ $? -eq 0 ]; then
        log_message "Backup Created Successfully : $BACKUP_NAME"
    else
        log_message "ERROR : Backup Failed."
        exit 1
    fi

}

########################################


########### Delete Old Backup ##########

delete_old_backup() {

    BACKUP_COUNT=$(ls -1dt "$BACKUP_DIR"/backup_* 2>/dev/null | wc -l)

    if [ "$BACKUP_COUNT" -gt "$MAX_BACKUP" ]; then

        ls -1dt "$BACKUP_DIR"/backup_* | tail -n +6 | while read OLD_BACKUP
        do
            rm -rf "$OLD_BACKUP"

            if [ $? -eq 0 ]; then
                log_message "Deleted Old Backup : $(basename "$OLD_BACKUP")"
            else
                log_message "ERROR : Unable to delete $(basename "$OLD_BACKUP")"
            fi
        done

    fi

}

########################################


############ Main ######################

log_message "========== Backup Started =========="

check_source

create_backup_dir

take_backup

delete_old_backup

log_message "========== Backup Completed =========="

########################################