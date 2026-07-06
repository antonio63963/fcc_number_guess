#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

SECRET_NUMBER=$(( (RANDOM % 1000) + 1))

USER_NAME=""
USER_ID=""
USER_NUMBER=""
NUMBER_OF_GUESSES=0

INPUT_USER() {
  echo "Enter your username:"

  read USER_NAME

  if [[ -z $USER_NAME ]]
    then
      INPUT_USER
    else
      USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USER_NAME'")
      if [[ -z $USER_ID ]]
        then
          echo "Welcome, $USER_NAME! It looks like this is your first time here."
          INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USER_NAME')")
          USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USER_NAME'")
        else
          GAMES_DATA=$($PSQL "SELECT COUNT(*) AS games_played, MIN(guesses) AS best_game FROM games WHERE user_id=$USER_ID")
          echo "$GAMES_DATA" | while IFS='|' read -r GAMES_PLAYED BEST_GAME
            do
              echo "Welcome back, $USER_NAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."

            done
      fi    
  fi
}

INPUT_NUMBER() {
  if [[ -z $USER_NUMBER ]]
   then
    echo "Guess the secret number between 1 and 1000:"
  fi  
  read INPUT_NUM

  if [[ -z $INPUT_NUM || ! $INPUT_NUM =~ ^[0-9]+$ ]]
    then
      USER_NUMBER=""
      echo "That is not an integer, guess again:"
      INPUT_NUMBER
    else
      if [[ $INPUT_NUM -lt $SECRET_NUMBER ]]
        then
          echo "It's higher than that, guess again:"
          USER_NUMBER=$INPUT_NUM
          (( NUMBER_OF_GUESSES++ ))
          INPUT_NUMBER
      elif [[ $INPUT_NUM -gt $SECRET_NUMBER ]]
        then 
          echo "It's lower than that, guess again:"
          USER_NUMBER=$INPUT_NUM
          (( NUMBER_OF_GUESSES++ ))
          INPUT_NUMBER
      else
        (( NUMBER_OF_GUESSES++ ))
        echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
        INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES)")
      fi  
  fi    

}

INPUT_USER
INPUT_NUMBER


