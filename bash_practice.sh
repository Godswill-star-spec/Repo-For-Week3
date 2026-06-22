#!/bin/bash

name=$1
compliment=$2
height=$3
Age=$4
hobby=$5
user=$(whoami)
date=$(date)
whereami=$(pwd)

echo "Good morning $name , you are $Age old and $height tall"
sleep 5
echo "You are looking good $name and you like $hobby ( doomscrolling is very bad)"
sleep 5
echo "You have a nice  $compliment I have ever seen, $name"
sleep 5
echo "You are currently logged in as $user, you are in the directory $whereami , and today's date is $date."

