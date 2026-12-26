#!/bin/bash
if [ "$EUID" -ne 0 ]; then echo "Hay chay bang sudo: sudo $0"; exit 1; fi
read -p "Nhap ten user can tao: " ten
if id "$ten" >/dev/null 2>&1; then echo "User da ton tai."; exit 1; fi
useradd -m "$ten" && passwd "$ten"
