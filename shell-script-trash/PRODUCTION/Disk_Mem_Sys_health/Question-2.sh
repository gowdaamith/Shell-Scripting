#!/bin/bash


echo "Top  10 directories consuming disk space under / are" 
echo " ================================================== "

sudo du  -x -h --max-depth=1 / 2>/dev/null | sort -hr  | head -10
