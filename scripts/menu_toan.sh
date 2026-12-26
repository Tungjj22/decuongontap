#!/bin/bash
while true; do
  echo "===== MENU PHEP TOAN ====="
  echo "1. Cong"; echo "2. Tru"; echo "3. Nhan"; echo "4. Chia"; echo "0. Thoat"
  read -p "Chon: " chon
  if [ "$chon" -eq 0 ]; then echo "Ket thuc."; break; fi
  read -p "Nhap a: " a
  read -p "Nhap b: " b
  case "$chon" in
    1) echo "Ket qua: $((a+b))" ;;
    2) echo "Ket qua: $((a-b))" ;;
    3) echo "Ket qua: $((a*b))" ;;
    4) if [ "$b" -eq 0 ]; then echo "Khong the chia cho 0."; else echo "Ket qua: $((a/b))"; fi ;;
    *) echo "Lua chon khong hop le." ;;
  esac
done
