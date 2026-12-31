#!/bin/bash

set -e

compiler=g++

echo -e '\033[32m[build]\033[0m creating build folder'
mkdir -p build/linux

echo -e '\033[32m[build]\033[0m compiling'
$compiler -c src/linux/process.cpp -o process.o -Iheaders

echo -e '\033[32m[build]\033[0m packing static library'
ar rcs build/linux/libnox-process.a process.o

echo -e '\033[32m[build]\033[0m cleaning cache'
rm process.o