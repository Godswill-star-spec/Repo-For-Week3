#!/bin/bash

password="1234"
input=""

while [ "$input" != "$password" ]
do
 echo "Enter password"
read input
done
echo "Access granted"
