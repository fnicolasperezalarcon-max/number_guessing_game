#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -F '|' -c"

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

echo "Number Guess Game"
echo "Enter your username:"
read USERNAME
USERNAME=$(echo "$USERNAME" | xargs)

USERNAME_EXIST=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z "$USERNAME_EXIST" ]]
then
  # usuario nuevo
  $PSQL "INSERT INTO users(username) VALUES('$USERNAME')" > /dev/null
  GAMES_PLAYED=0
  BEST_GAME=0
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  # usuario existente
  DATA=$($PSQL "SELECT games_played, best_game FROM users WHERE username='$USERNAME'" | xargs)

  IFS="|" read -r GAMES_PLAYED BEST_GAME <<< "$DATA"

  GAMES_PLAYED=${GAMES_PLAYED:-0}
  BEST_GAME=${BEST_GAME:-0}

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# ---------------- GAME LOOP ----------------

GUESSES=0

echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS

  if [[ ! $GUESS =~ ^-?[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  ((GUESSES++))

  if [[ $GUESS -eq $SECRET_NUMBER ]]
  then
    break
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done

echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

# ---------------- UPDATE DB ----------------

if [[ -z "$USERNAME_EXIST" ]]
then
  $PSQL "UPDATE users SET games_played=1, best_game=$GUESSES WHERE username='$USERNAME'" > /dev/null
else
  NEW_GAMES_PLAYED=$((GAMES_PLAYED + 1))

  if [[ $BEST_GAME -eq 0 || $GUESSES -lt $BEST_GAME ]]
  then
    NEW_BEST=$GUESSES
  else
    NEW_BEST=$BEST_GAME
  fi

  $PSQL "UPDATE users SET games_played=$NEW_GAMES_PLAYED, best_game=$NEW_BEST WHERE username='$USERNAME'" > /dev/null
fi