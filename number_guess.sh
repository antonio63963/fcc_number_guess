#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

RANDOM_NUM=$(( RANDOM % 1000 ))

USER_NAME=""

INPUT_USER() {
  echo "Enter your username:"

  read USER_NAME

  if [[ -z $USER_NAME ]]
    then
      INPUT_USER
    else
      USER_ID=$($PSQL "SELECT user_id FROM users WHERE name='$USER_NAME'")
      if [[ -z $USER_ID ]]
        then
          echo "Welcome, $USER_NAME! It looks like this is your first time here."
        else
          GAMES_PLAYED=$($PSQL "SELECT COUNT(*) AS games_played, MIN(guesses) AS best_game FROM games WHERE user_id=$USER_ID")
          echo $GAMES_PLAYED | while IFS='|' read -r GAMES_PLAYED BEST_GAME
            do
              echo "Welcome back, $USER_NAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."

            done
      fi    
  fi
}
