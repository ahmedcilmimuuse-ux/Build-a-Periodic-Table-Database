#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align --quiet -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number::VARCHAR = '$1' OR symbol = '$1' OR name = '$1'")

  if [[ -z $ATOMIC_NUMBER ]]
  then
    echo "I could not find that element in the database."
  else
    ATOMIC_NUMBER=$(echo $ATOMIC_NUMBER | sed 's/ //g')
    SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $ATOMIC_NUMBER" | sed 's/ //g')
    NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $ATOMIC_NUMBER" | sed 's/ //g')
    TYPE=$($PSQL "SELECT type FROM types t INNER JOIN properties p ON t.type_id = p.type_id WHERE p.atomic_number = $ATOMIC_NUMBER" | sed 's/ //g')
    MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $ATOMIC_NUMBER" | sed 's/ //g')
    MELTING_POINT_CELSIUS=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $ATOMIC_NUMBER" | sed 's/ //g')
    BOILING_POINT_CELSIUS=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $ATOMIC_NUMBER" | sed 's/ //g')

    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT_CELSIUS celsius and a boiling point of $BOILING_POINT_CELSIUS celsius."
  fi
fi
