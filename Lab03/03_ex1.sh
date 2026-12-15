#!/bin/bash

mkdir ~/students # ~ creates the folder in home

FILE="LCP_22-23_students.csv"
URL="https://www.dropbox.com/scl/fi/bxv17nrbrl83vw6qrkiu9/LCP_22-23_students.csv?rlkey=47fakvatrtif3q3qw4q97p5b7&e=1"
# check if the file is already in the folder (at path pwd)
# if not, then downloads it.
if [ -f "$FILE" ]; then
  echo "$FILE already exists in $(pwd)." 
else
  wget -O "$FILE" "$URL"
  echo "$FILE succesfully downloaded."
fi
#copy the file at the desire folder
cp "$FILE" ~/students/
# Separate students belonging to PoD or Physics into different files.
cd ~/students
grep "PoD" LCP_22-23_students.csv > pod_students.txt
grep "Physics" LCP_22-23_students.csv > physics_students.txt

#For each letter of the alphabet, count the number of students whose surname starts with that letter.
for letter in {A..Z}; do
    echo "$letter: $(grep -c "^$letter" LCP_22-23_students.csv)"
done