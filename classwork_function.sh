#!/bin/bash

LOG_FILE=class_fn.log

show_header() {
    echo "========================="
    echo "FAILED LOGINS"
    echo "========================"
}

show_failed_logins() {
     grep "Failed password" "$LOG_FILE"
}

count_failed_logins() {
      FAILED_COUNT=$(grep -c "Failed password" "$LOG_FILE")
}

show_total_failed() {
     echo "Total failed login attempts: $FAILED_COUNT"
}

show_successful_logins() {
     echo "  SUCCESSFUL LOGINS"
     echo "=========================="

grep "Accepted password" "$LOG_FILE" | while read -r line; do
   USER=$(echo "$line" | awk '{for(i=1 ; i<=NF ; i++ ) | if($i== "for") print $(i+1)}')
    IP=$(echo "$line" | awk '{for(i=1; i<=NF;i++)
    if($i=="from") print $(i+1)}')
        echo "User: $USER | IP:$IP"
      
     done
}

main() {
   show_header
   show_failed_logins
   count_failed_logins
   show_total_failed
   show_successful_logins

echo "=========================="

if [ "$FAILED_COUNT" -gt 15 ]; then
    echo "possible brute force attack detected!"
     else
       echo"System status normal"
fi
}
main

