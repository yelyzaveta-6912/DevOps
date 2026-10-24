#!/bin/bash

if (( $# != 2 )); then
    echo "Помилка: потрібно вказати два аргументи."
    echo "Використання: $0 <директорія> <розширення>"
    exit 1
fi

folder="$1"
extension="${2#.}"

if [[ ! -d "$folder" ]]; then
    echo "Помилка: директорію '$folder' не знайдено."
    exit 1
fi

if [[ ! -r "$folder" || ! -x "$folder" ]]; then
    echo "Помилка: немає доступу до директорії."
    exit 1
fi

if [[ ! "$extension" =~ ^[a-zA-Z0-9]+$ ]]; then
    echo "Помилка: некоректне розширення файлу."
    exit 1
fi

total=0

for item in "$folder"/*."$extension"; do
    if [[ -f "$item" ]]; then
        ((total+=1))
    fi
done

echo "Directory $folder has $total files with extension .$extension."
