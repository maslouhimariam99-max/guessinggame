#!/bin/bash

#Function to count files in the current directory
count_files(){
find . -maxdepth 1 -type f | wc -l
}

#Get the actual number of files 
total_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

guess=0

#Repeat until the correct answer
while [ "$guess" -ne "$total_files" ]; do

read -p "Enter your guess: " guess

if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
echo "Please enter a valid number."
guess=0

elif [ "$guess" -lt "$total_files" ];then
echo "Your guess is too low. Try again!"

elif [ "$guess" -gt "$total_files" ];then
echo "Your guess is too high. Try again!"
fi

done

echo "Congratulations! You guessed correctly!"
echo "The are $total_files files in this directory."
