#!/bin/bash

#!/bin/bash

# 1. Prompt the user for the log file name
read -p "Enter the name of the log file (e.g., syslog.txt): " logfile

# 2. Check if the file actually exists in the folder
if [ ! -f "$logfile" ]; then
    echo "Error: File '$logfile' not found. Make sure you are in the correct folder."
    exit 1
fi

# 3. Prompt the user for the search phrase
read -p "Enter the phrase you want to search for: " phrase

echo -e "\n--- Searching for '$phrase' in '$logfile' ---\n"

# 4. Use grep to search the file. 
# The --color=auto flag highlights the matched phrase in the terminal.
grep --color=auto "$phrase" "$logfile"

echo -e "\n--- Search Complete ---"
