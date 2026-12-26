#!/bin/bash
read -p "Nhap xA yA: " xA yA
read -p "Nhap xB yB: " xB yB
read -p "Nhap xC yC: " xC yC
awk -v xa="$xA" -v ya="$yA" -v xb="$xB" -v yb="$yB" -v xc="$xC" -v yc="$yC" 'BEGIN {
  s=xa*(yb-yc)+xb*(yc-ya)+xc*(ya-yb)
  if (s<0) s=-s
  printf "Dien tich tam giac: %.2f\n", s/2
}'
