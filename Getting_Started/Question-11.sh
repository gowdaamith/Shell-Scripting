#!/bin/bash

set -euo pipefail

source_dir=$1
backup_dir=$2

if  [[ "$#" -lt 2 ]]; then
    echo "Usage: $0 <source_dir> <destination_dir>"

if [[ ! -d ${source_dir} ]]; then
    echo "Enter a correct source directory"
fi

mkdir -p "$backup_dir"
destinationfile=$(touch $backup_dir/backup_$(date).tar.gz )

mapfile -t olderfiles < <(find "$source_dir" -type -f -name "*.log" -mtime +7)

tar -cvf  destination_file ${ olderfiles[@]}

mapfile -t oldercompressedfile < <(find "$destination_dir" -type -f -name "*.tar.gz" -mtime +7)

rm -f ${oldercompressedfile[@]}


