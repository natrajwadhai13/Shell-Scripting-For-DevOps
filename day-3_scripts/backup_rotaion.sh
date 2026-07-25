#!/bin/bash

<< readme
This is a backup script for 5 day rotation.
It will create a backup of the specified source directory and store it in the backup directory with a timestamp. The script will keep only the latest 5 backups and delete older ones.

Useage:
./backup.sh <path to your source> <path to your backup directory>
./backup1.sh /root/Documents /root   --- this is example of how to run the script

readme

function display_usage {
    echo "Usage: ./backup.sh <path of your source> <path to your backup directory>"
}

if [ $# -eq 0 ]; then
    display_usage
fi

source_dir=$1
timestamp=$(date +%Y%m%d_%H%M%S)
backup_dir=$2

function create_backup {
    zip -r "$backup_dir/backup_$timestamp.zip" "$source_dir" > /dev/null

    if [ $? -eq 0 ]; then
        echo "Backups generated successfully for $timestamp.zip"
    else
        echo "Backup failed!"
        exit 1
    fi
}

function perfom_rotation {

    backups=($(ls -t "$backup_dir"/backup_*.zip 2>/dev/null))

    if [ "${#backups[@]}" -gt 5 ]; then
        echo "Performing rotation for 5 days"

        backups_to_remove=("${backups[@]:5}")

        for backup in "${backups_to_remove[@]}"; do
            rm -f "$backup"
        done
    fi
}

create_backup
perfom_rotation