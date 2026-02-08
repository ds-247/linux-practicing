# employees.csv
# id,name,dept,salary,city
# 101,Alice,Engineering,90000,Bangalore
# 102,Bob,HR,60000,Delhi
# 103,Charlie,Engineering,95000,Bangalore
# 104,David,Marketing,55000,Mumbai
# 105,Eva,Engineering,105000,Pune
# 106,Frank,HR,62000,Delhi


# access.log
# 192.168.1.10 - - [01/Feb/2026:10:00] "GET /home" 200
# 192.168.1.11 - - [01/Feb/2026:10:01] "POST /login" 401
# 192.168.1.10 - - [01/Feb/2026:10:02] "GET /dashboard" 200
# 192.168.1.12 - - [01/Feb/2026:10:03] "GET /home" 404
# 192.168.1.11 - - [01/Feb/2026:10:04] "POST /login" 200
# 192.168.1.10 - - [01/Feb/2026:10:05] "GET /settings" 500


# notes.txtLinux is powerful
# linux is fast
# LINUX is everywhere
# Unix and Linux are related



touch testing; cd testing;

vim employees.csv
# paste the employees.csv file by using 'p' cmd in normal mode. esc+:wq

vim access.log
# paste the access.log file by using 'p' cmd in normal mode. esc+:w

vim notes.txt
# paste the notes.txt file by using 'p' cmd in normal mode. esc+:w




# Problem 1:  From employees.csv, extract name, dept, salary, then sort by salary descending.
# expected output 

# Eva,Engineering,105000
# Charlie,Engineering,95000
# Alice,Engineering,90000
# Frank,HR,62000
# Bob,HR,60000
# David,Marketing,55000

# solution
cat employees.csv | tail -n+2 | cut -d, -f2,3,4 | sort -t',' -k3 -nr

# extra
# ** in vim for pasting stuff -> go in normal mode type p
cut -d: -f1,4 --complement users.txt  # -> all fields except 1 and 4
cat employees.csv | tail -n+2 | cut -d, -f2,3,4 --output-delimiter=' ' | sort -t' ' -k3 -nr  #now delimeter is space.



# Problem 2: From access.log, find how many requests each IP made.
# solution
cat access.log | cut -d' ' -f1 | sort -n | uniq -c


# Problem 4: In notes.txt, replace Linux / linux / LINUX with Linux (only first occurrence per line).
cat notes.txt | sed 's/\([lL][iI][nN][uU][xX]\)/Linux/'

sed 's/linux/Linux/i' notes.txt  # i -> for case insensitive matching



# sed -> is used for text transformation and manipulation. It stands for "stream editor".

# extra sed examples

# input.txt
# unix is great os. unix is opensource. unix is free os.
# learn operating system.
# unix linux which one you choose.
# unix is easy to learn.unix is a multiuser os.Learn unix .unix is a powerful.


sed [options] [command]  input.file/stream


sed '/s/unix/linux' input.txt # replace the first occurrence of unix with linux in each line

sed 's/unix/linux/2' input.txt  # only replace the 2nd occurrence of unix in each line

sed 's/unix/linux/g' input.txt  # replace all occurrences of unix in each line

sed 's/unix/linux/3g' input.txt  # replace all occurrences of unix in each line, but only if there are at least 3 occurrences of unix in that line

echo "Welcome To The Party Stuff" | sed 's/\(\b[A-Z]\)/\(\1\)/g'
#Paranthesize the first letter of each workd. \b is for word boundary, [A-Z] is for capital letters, and \1 is for the matched word.

sed '3 s/unix/linux/' input.txt # replace unix with linux only in the 3rd line

sed 's/unix/linux/p' input.txt # replace unix with linux and print the line only if a replacement was made. 

sed -n 's/unix/linux/p' input.txt # -n -> suppress automatic printing, only lines where replacement was made will be printed.

sed '1,3 s/unix/linux/' input.txt # replace unix with linux from line 1 to line 3. 1,3 -> range of lines, s/unix/linux/ -> substitution command.

sed '2,$ s/unix/linux/' input.txt # replace unix with linux from line 2 to the end of the file.

sed '5d'  input.txt  # delete the 5th line

sed  '$d' input.txt  # delete the last line

sed  '3,$d' input.txt  # delete from 3rd line to the end

sed '3,6d' input.txt  # delete from 3rd line to 6th line

sed '/abc/d' input.txt  # delete lines containing abc

sed -r 's/\bu\w+/Linux/g' input.txt 
# replace words starting with u with Linux. \b is for word boundary, \w+ is for one or more word characters.

sed '3i\new text' input.txt  # Insert text before line 3
sed '3a\new text' input.txt  # Insert text after line 3






# awk -> used for extracting and manipulating data from text files.

#Problem:4  From employees.csv, print name and salary only for Engineering employees earning > 90000
awk -F"," 'NR > 1 && $4 > 90000 {print $2,$4}' employees.csv | sort -t2 -r
# NR -> to skip the header

awk -F"," '/^[0-9]/ && $4 > 90000 {print $2,$4}' employees.csv


# extra examples
tar --help | awk '/list/'




# Problem 5 : Task:
# Create a directory backup/
# Move employees.csv and access.log into it
# Create a compressed archive named backup.tar.gz
# Delete the original backup/ directory
# Extract the archive back


tar -cvf backup.tar.gz backup/ # creates a tar archive named backup.tar.gz from the backup/ directory

tar -tvf backup.tar.gz  # list the contents of the archive

tar -xvf backup.tar.gz  # extract the contents of the archive