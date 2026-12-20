# log_search.sh
Bash script that searches a log file for errors and failures, counts them and saves the matching lines to a file.
# How to run
1. Make the script executable:
   ''' bash
   chmod +x test.sh
   '''
2. Run it with a log file as the argument:
   '''bash
   ./test.sh sample_logfile.txt
   '''
The search ignores upper and lower case, so 'ERROR', 'Error' and 'error' are all matched, The matching lines are saves to 'erorrs.txt', which is overwritten each time the script runs.
# Example output 
![Test output](log_search.sh.png)
'''
$./test.sh
Usage: ./test.sh filename
$./ logfile.txt
There are 3 errors
$./test.sh nothing.txt
File does not exist!

-**No argument:** prints a usage message and exits.
-**A real file:** prints how many matching lines were found.
-**A file that doesn't exists: ** prints an error message and exits.

## What I have learned
- How a script receives input using arguments ('$1') and checks how many were given ('$#')
- using 'if' statements with '-f' and '-ne' to check files and numbers
- Combining 'grep', 'tee' and 'wc -l' with pipes to search, save and count in one line
- Storing a command's output in a variable with '$(...)'
- Making a script executable and exiting with a status code ('exit 1') when something goes wrong

## Ideas for improvement
-Show the top 5 most common error message (using 'sort' and 'uniq -c')
-Let the user choose the output filename instead of always using 'error.txt'
-Add the date and time to the output
