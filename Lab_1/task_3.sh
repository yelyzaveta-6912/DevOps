#!/bin/bash

dirname=$(date +%Y-%m-%d)

if [[ -d "$dirname" ]]; then
    echo "Директорія існує: $dirname"
    exit 0
fi

if [[ -e "$dirname" ]]; then
    echo "Помилка: файл із назвою '$dirname' вже існує."
    exit 1
fi

if mkdir "$dirname"; then
    echo "Директорію '$dirname' успішно створено."
else
    echo "Помилка: не вдалося створити директорію."
    exit 1
fi
