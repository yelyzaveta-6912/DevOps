#!/bin/bash

limit=${1:-10}

if [[ ! $limit =~ ^[0-9]+$ ]]; then
    echo "Помилка: порогове значення має бути числом."
    exit 1
fi

if (( limit < 1 || limit > 100 )); then
    echo "Помилка: порогове значення має бути в межах від 1 до 100."
    exit 1
fi

disk_info=$(df --output=pcent / | tail -n 1)
disk_usage=${disk_info//[[:space:]%]/}
available=$((100 - disk_usage))

echo "Використання диска: ${disk_usage}%"
echo "Доступне місце: ${available}%"

if (( available < limit )); then
    echo "УВАГА! Доступного місця на диску нижче ${limit}%."
else
    echo "Місця на диску достатньо."
fi
