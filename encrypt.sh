#!/bin/bash

echo "================================"
echo "         FILE ENCRYPTOR"
echo "================================"

echo "1. Encrypt File"
echo "2. Decrypt File"

read -p "Choose an option: " choice

case $choice in

1) read -p "Enter file name: " file
   
   if [ ! -f "$file" ]; then
   echo "File not found!"
   exit 1
   fi
   
   openssl enc -aes-256-cbc -salt -pbkdf2 
   -in "$file" -out "$file.enc"
   
   if [ $? -eq 0 ]; then
   echo "File encrypted successfully!"
   echo "Output file: $file.enc"
   else
   echo "Encryption failed!"
   fi
   ;;

2) read -p "Enter encrypted file name: " file
   
   if [ ! -f "$file" ]; then
   echo "File not found!"
   exit 1
   fi
   
   output="${file%.enc}.decrypted"
   
   openssl enc -d -aes-256-cbc -pbkdf2 
   -in "$file" -out "$output"
   
   if [ $? -eq 0 ]; then
   echo "File decrypted successfully!"
   echo "Output file: $output"
   else
   echo "Decryption failed!"
   rm -f "$output"
   fi
   ;;

*)
echo "Invalid option!"
;;

esac
