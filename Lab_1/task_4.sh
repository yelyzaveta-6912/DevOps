#!/bin/bash

echo "===== ДІАГНОСТИКА СИСТЕМИ ====="

echo ""
echo "Ім'я хоста:"
hostname

echo ""
echo "IP-адреси:"
ip -o -4 address show | grep 'inet ' | awk '{print $2 ": " $4}'

echo ""
echo "Мережеві інтерфейси:"
ip -o link show | awk -F': ' '{print $2}'

echo ""
echo "Версія ядра Linux:"
uname -r

echo ""
echo "Час роботи системи:"
uptime -p

echo ""
echo "Поточний користувач:"
whoami

echo ""
echo "===== ДІАГНОСТИКУ ЗАВЕРШЕНО ====="
