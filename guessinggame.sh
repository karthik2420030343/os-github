#!/usr/bin/env bash

# Function to count files in the current directory
count_files() {
    echo $(ls -1 | wc -l)
}

file_count=$(count_files)
guess=0

echo "Welcome to the Guessing Game!"
echo "Guess how many files are in the current directory:"

while [[ $guess -ne $file_count ]]
do
    read guess

    if [[ $guess -lt $file_count ]]
    then
        echo "Too low. Try again:"
    elif [[ $guess -gt $file_count ]]
    then
        echo "Too high. Try again:"
    else
        echo "Congratulations! Correct guess."
    fi
done