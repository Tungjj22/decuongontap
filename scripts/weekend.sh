#!/bin/bash
ngay=$(date +%u)
if [ "$ngay" -eq 6 ] || [ "$ngay" -eq 7 ]; then
  echo "Today is weekend. Goodbye!"
  exit
fi
