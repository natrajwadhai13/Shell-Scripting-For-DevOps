#!/bin/bash

# while loop example

num=0

while [[ $num -le 5 ]]
do
    echo "lol"
    num=$((num+1))
done

# while loop advance Agar sirf even numbers (0 2 4 6 8 10) print karne hain, to ye code use karein:

num=0

while [[ $num -le 10 ]]
do
    echo "$num"
    num=$((num + 2))
done

# Agar modulo condition use karna chahte hain

num=0

while [[ $num -le 10 ]]
do
    if (( num % 2 == 0 ))
    then
        echo "$num"
    fi
    num=$((num + 1))
done

# Important

# Arithmetic operations (%, +, -, *, /) ke liye Bash me (( )) use karna best practice hai.

# Example:-  (( num % 2 == 0 ))

