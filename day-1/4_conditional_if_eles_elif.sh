#!/bin/bash

# conditional statements in bash scripting (if, else, elif)

<< disclaimer
This is a simple script to demonstrate the use of conditional statements in bash scripting.
disclaimer

read -p "Enter your age : " age

if [ $age -lt 18 ]; then
    echo "You are a minor."
elif [ $age -ge 18 ] && [ $age -lt 65 ]; then
    echo "You are an adult."
else
    echo "You are a senior citizen."
fi


# second example
read -p "jetha ne mud ke kise dekha: " bandi

if [[ $bandi == "daya bhabhi" ]]; then
    echo "jetha is loyer"
else
    echo "jetha is not loyer"
fi

# third example

read -p "jetha ne mud ke kise dekha: " bandi
read -p "jettha ka pyaar %" pyaar

if [[ $bandi == "daya bhabhi" ]]; then
    echo "jetha is loyer"
elif [[ $pyaar -ge 100 ]]; then
    echo "jetha is loyer"
else
    echo "jetha is not loyer"
fi