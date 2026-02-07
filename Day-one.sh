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

cat employees.csv | tail -n+2 | cut -d, -f2,3,4 | sort -t',' -k3 -nr

cat employees.csv | tail -n+2 | cut -d, -f2,3,4 --output-delimiter=' ' | sort -t' ' -k3 -nr



