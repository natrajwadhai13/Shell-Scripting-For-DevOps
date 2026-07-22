#!/bin/bash

# first we lern about comments
<< comment
This is a multi-line comment
This is a multi-line comment
This is a multi-line comment
comment

# Variables

name="John Doe"
echo "My name is $name"

# variables in command substitution

echo "My name is $name, date is $(date)"


# user input

echo "enter your name"
read username
echo "Hello $username, welcome to the bash scripting world"

echo "Current Directory: $PWD"

echo "==============================="

# user added variables user input

read -p "Enter username: " username

echo "you entered: $username"

sudo useradd -m $username

echo "New User added"

echo "==============================="

#arguments in bash script

echo "Hello $username, welcome to the bash scripting world $0, $1, $2, $3, $4, $5, $6, $7, $8, $9"

# output of the script Hello ayz, welcome to the bash scripting world ./2_Variables.sh, ls, THis, is, my, testing, good, i, am, able

echo "==============================="