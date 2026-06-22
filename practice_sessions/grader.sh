#! /bin/bash

echo "please input your grade:"
read GRADE
if [ "$GRADE" -ge 70 ]; then
   echo " your grade is A"
elif [ "$GRADE" -ge 60 ]; then
   echo " your grade is B"
elif [ "$GRADE" -ge 50  ]; then
   echo "your grade is C"
else 
   echo "you failed"
fi

