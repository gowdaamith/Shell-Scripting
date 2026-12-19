#!/bin/bash


#A server's disk is at 95% but du -sh /* doesn't show any big folder — how would you find what's eating space? (Hint: deleted-but-open files.)


echo "checking the filesystem usage "
df -h 

echo " =======================================  "

echo "checking for the deleted files still held open by processes"
sudo lsof +L1

echo " ========================================  "

echo "checking deleted files with their sizes"
sudo lsof +L1 | awk '{print $1 , $2, $7, $9}'

echo " ========================================  "

echo "Check the process that running it "
echo " " 
echo "By using ps -fp PID " 
echo " "
echo "After finding the process just restart the process so
that the file will be closed and deleted  by using this command "
echo " " 
echo " sudo systemctl restart process_name " 
