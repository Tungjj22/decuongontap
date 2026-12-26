#!/bin/bash
read -p "Nhap xA yA: " xA yA
read -p "Nhap xB yB: " xB yB
read -p "Nhap xC yC: " xC yC
AB=$(awk -v x1="$xA" -v y1="$yA" -v x2="$xB" -v y2="$yB" 'BEGIN {print sqrt((x2-x1)^2+(y2-y1)^2)}')
BC=$(awk -v x1="$xB" -v y1="$yB" -v x2="$xC" -v y2="$yC" 'BEGIN {print sqrt((x2-x1)^2+(y2-y1)^2)}')
CA=$(awk -v x1="$xC" -v y1="$yC" -v x2="$xA" -v y2="$yA" 'BEGIN {print sqrt((x2-x1)^2+(y2-y1)^2)}')
awk -v ab="$AB" -v bc="$BC" -v ca="$CA" 'BEGIN {printf "Chu vi tam giac: %.2f\n", ab+bc+ca}'
