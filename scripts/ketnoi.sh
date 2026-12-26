#!/bin/bash
echo "Danh sach ket noi ESTABLISHED:"
ss -tan state established
echo
echo -n "So ket noi ESTABLISHED: "
ss -tan state established | tail -n +2 | wc -l
