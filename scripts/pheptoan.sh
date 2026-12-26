#!/bin/bash
read -p "Nhap so nguyen thu nhat: " a
read -p "Nhap so nguyen thu hai: " b
echo "Tong: $((a+b))"
echo "Hieu: $((a-b))"
echo "Tich: $((a*b))"
if [ "$b" -ne 0 ]; then
  echo "Thuong: $((a/b))"
  echo "Chia lay du: $((a%b))"
else
  echo "Khong the chia cho 0."
fi
