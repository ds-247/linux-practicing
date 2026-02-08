# server.log

# INFO  10:01 User alice logged in
# ERROR 10:02 DB connection failed
# INFO  10:03 User bob logged in
# WARN  10:04 Disk usage high
# ERROR 10:05 Timeout while connecting
# INFO  10:06 User eva logged in
# ERROR 10:07 DB connection failed



# employees.csv

# id,name,dept,salary,city
# 101,Alice,Engineering,90000,Bangalore
# 102,Bob,HR,60000,Delhi
# 103,Charlie,Engineering,95000,Bangalore
# 104,David,Marketing,55000,Mumbai
# 105,Eva,Engineering,105000,Pune
# 106,Frank,HR,62000,Delhi
# 107,Grace,Marketing,58000,Mumbai



# Problem 1: 
# Generate a report that shows:

# Only Engineering employees

# Sorted by salary descending

# Output format:

# NAME | CITY | SALARY


# Expected Output

# Eva | Pune | 105000
# Charlie | Bangalore | 95000
# Alice | Bangalore | 90000


cat employees.csv | tail -n+2 | grep -i engineering | awk -F, '{print $2" | "$5" | "$4 }' | sort -t'|' -k3 -nr



# Problem 2:
# Task:

# From server.log:

# Count how many times each ERROR message appears

# Sort by frequency (descending)

# Expected Output

# 2 DB connection failed
# 1 Timeout while connecting

cat server.log | grep -i error | cut -d' ' --complement -f1,2 | sort | uniq -c






# Problem 3:

# From employees.csv, print:

# department name

# average salary per department

# Expected Output

# Engineering 96666.67
# HR 61000
# Marketing 56500


# 📌 Rules:

# Use only awk

# Format average to 2 decimals


awk -F, ' NR>1  {
sum[$3]  += $4
count[$3]++
}
END {
for (dept in sum)
 printf "%s %.2f\n", dept, sum[dept] /count[dept]
}
' employees.csv
