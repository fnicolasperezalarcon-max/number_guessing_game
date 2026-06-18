#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=<number_guess> -t --no-align -c"

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

echo -e "\nNumber Guess Game\n"
echo "Enter your username:"
read USERNAME

