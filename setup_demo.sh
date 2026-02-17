#!/bin/zsh
# Create demo files for network command demos

mkdir -p /tmp/sync_src
echo "Project notes for Q1" > /tmp/sync_src/notes.txt
echo "name,score" > /tmp/sync_src/data.csv
echo "Alice,95" >> /tmp/sync_src/data.csv
echo "Bob,87" >> /tmp/sync_src/data.csv

echo "Demo files created!"
