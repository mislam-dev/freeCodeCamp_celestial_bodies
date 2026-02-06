#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

INPUT_DATA=$1

if [[ -z $INPUT_DATA ]]
then
  echo -e "Please provide an element as an argument."
else
  if [[ $INPUT_DATA =~ ^-?[0-9]+$ ]]
  then
    FIND_ELEMENT=$($PSQL "select el.atomic_number ,name,atomic_mass,melting_point_celsius,boiling_point_celsius, types.type, symbol from elements as el inner join properties using(atomic_number) inner join types using(type_id) where el.atomic_number = $INPUT_DATA")
  else
    FIND_ELEMENT=$($PSQL "select el.atomic_number ,name,atomic_mass,melting_point_celsius,boiling_point_celsius, types.type, symbol from elements as el inner join properties using(atomic_number) inner join types using(type_id) where symbol='$INPUT_DATA' or name='$INPUT_DATA'")
  fi
  
  if [[ -z $FIND_ELEMENT ]] 
  then
    echo -e "I could not find that element in the database."
  else
    IFS='|' read ATOMIC_NUMBER NAME ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE SYMBOL <<< "$FIND_ELEMENT"
    echo -e "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  fi

fi