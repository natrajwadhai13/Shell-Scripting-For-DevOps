#!/bin/bash

# this is the echo command 

echo " helow dosto"

echo " okay bhai"

: '
This is a
multi-line comment.
It is commonly used in Bash,
but it is actually a no-op command.
'
echo $?

# output is 0 when the command is successful.

#################

cd /abc
echo $?

# Basics_Script.sh: line 17: cd: /abc: No such file or directory
# 1 error code is returned when the command fails.

mkdr file.txt
echo $?

# Basics_Script.sh: line 20: mkdr: command not found
# 127 error code is returned when the command is not found.

#################


# Simple Demo Script

echo "User : $(whoami)"
echo "Date : $(date)"
echo "Current Directory : $(pwd)"
echo "$(whoami)"
ls

echo "Script Completed Successfully"

