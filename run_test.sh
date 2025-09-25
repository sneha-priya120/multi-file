#!/usr/bin/env bash
set -e

./build/firmware.elf > /tmp/out.txt
if grep -q "Hello from automotive firmware" /tmp/out.txt; then
echo "Test Passed"
else 
echo "Test Failed"
cat /tmp/out.txt
exit 1
fi 
