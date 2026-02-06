#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo -e "Enter your username:"
read USERNAME
USER_ID=$($PSQL "select user_id from users where username='$USERNAME'")

if [[ -z $USER_ID ]]
then
  # if username is not exist
  # only allow 22 character
  echo -e "Welcome, $USERNAME! It looks like this is your first time here."
  NEW_USER_INSERT=$($PSQL "insert into users(username) values('$USERNAME')")
  USER_ID=$($PSQL "select user_id from users where username='$USERNAME'")
else
  # if usename is exist
  FIND_USER=$($PSQL "select count(*), min(count) from games_played where user_id=$USER_ID")
  IFS='|' read TOTAL_PLAYED BEST <<< "$FIND_USER"
  if [[ -z $TOTAL_PLAYED ]] || [[ $BEST -eq 0 ]]
  then
    echo -e "Welcome, $USERNAME! It looks like this is your first time here."
  else
    echo -e "Welcome back, $USERNAME! You have played $TOTAL_PLAYED games, and your best game took $BEST guesses."
  fi
fi

GUESS_THE_NUMBER() {
echo -e "Guess the secret number between 1 and 1000:"
RANDOM_NUMBER=$(($RANDOM % 1000 + 1))
echo $RANDOM_NUMBER
NUMBER_OF_TRY=0
  # now guest the number: 

  while true
  do
    read GUESS_NUMBER
    ((NUMBER_OF_TRY++))
    if [[ ! $GUESS_NUMBER =~ ^[0-9]+$ ]]
    then
      echo "That is not an integer, guess again:"
    elif [[ $GUESS_NUMBER -eq $RANDOM_NUMBER ]]
    then
      break
    elif [[ $GUESS_NUMBER -gt $RANDOM_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
    else
      echo "It's higher than that, guess again:"
    fi
  done

  GAME_PLAYED_INSERT=$($PSQL "insert into games_played(user_id,count) values($USER_ID,$NUMBER_OF_TRY)")
  echo -e "You guessed it in $NUMBER_OF_TRY tries. The secret number was $RANDOM_NUMBER. Nice job!"
}

GUESS_THE_NUMBER

# ERD
  # user
    # user_id pk
    # username

  # game_played
    # game_played_id pk
    # user_id fk
    # count 