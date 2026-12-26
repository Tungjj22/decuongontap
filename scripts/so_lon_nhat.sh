#!/bin/bash
read -p "Nhap so luong phan tu: " n
if [ "$n" -le 0 ]; then echo "So luong phai lon hon 0."; exit 1; fi
read -p "Nhap so thu 1: " max
for ((i=2; i<=n; i++)); do
  read -p "Nhap so thu $i: " x
  if [ "$x" -gt "$max" ]; then max=$x; fi
done
echo "So lon nhat la: $max"
