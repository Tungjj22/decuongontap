#!/bin/bash
read -p "Nhap ten user: " ten
if id "$ten" >/dev/null 2>&1; then
  echo "User ton tai."
  id "$ten"
  getent passwd "$ten"
else
  echo "User khong ton tai."
fi
