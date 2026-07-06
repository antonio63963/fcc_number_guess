#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

RANDOM_NUM=$(( RANDOM % 1000 ))

echo "Enter your username:"

read USER_NAME