#!/bin/bash
# Function to count files in the current directory
compter_fichiers() {
    find . -maxdepth 1 -type f | wc -l
}

# Function to check the user's guess
verifier_estimation() {
    local estimation=$1

    if (( estimation < nb_fichiers )); then
        echo "Your guess is too low. Try again!"
        return 1
    elif (( estimation > nb_fichiers )); then
        echo "Your guess is too high. Try again!"
        return 2
    else
        echo "Congratulations! You guessed the correct number!"
        return 0
    fi
}

# Count the files
nb_fichiers=$(compter_fichiers)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Continue until the correct answer is found
while true
do
    read -p "Enter your guess: " estimation

    if ! [[ "$estimation" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."
        continue
    fi

    verifier_estimation "$estimation"
    resultat=$?

    if (( resultat == 0 )); then
        break
    fi
done