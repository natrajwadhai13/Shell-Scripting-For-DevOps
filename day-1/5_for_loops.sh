#!/bin/bash

# for and while loop example

for (( num=1; num<=5; num++ ))
do
    mkdir "demo_$num"
done

# for loop adwance 

<< task
$1 is argument 1 which is folder name
$2 is satrt range 
$3 is end range
task
# ; for loop me ; nahi lagata hai
for (( num=$2; num<= $3; num++ ))
do
    mkdir "$1_$num"
done

# command ./filename day 01 90
# output is day_01, day_02, ..., day_90 dirctory created 