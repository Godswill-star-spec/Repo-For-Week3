#!/bin/bash
echo "Welcome to  dela paix, what fruit will you like:" 
read FRUIT

case "$FRUIT" in 
       "apple")
       echo "Apples coming rightup"
       ;;
   
      "banana")
      echo "bananas  are on their way"
       ;;
     
     " mango")
      echo "delicious mangoes coming rightup"
       ;;
      *)
     echo " i don't know that fruit"
       ;;
esac
