#!/bin/bash
read -p "Nhap n: " n
tong=0
for ((i=1; i<=n; i++)); do tong=$((tong+i)); done
echo "Tong 1 den $n la: $tong"
