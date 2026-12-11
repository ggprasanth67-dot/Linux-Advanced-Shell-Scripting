#!/bin/bash

echo "================================"
echo "       FILE DOWNLOADER"
echo "================================"

read -p "Enter file URL: " url

if [ -z "$url" ]; then
echo "URL cannot be empty!"
exit 1
fi

if command -v wget >/dev/null 2>&1; then

echo "Downloading using WGET..."
wget "$url"

elif command -v curl >/dev/null 2>&1; then

echo "Downloading using CURL..."
curl -LO "$url"

else

echo "Please install wget or curl."
exit 1

fi

if [ $? -eq 0 ]; then
echo "Download completed successfully!"
else
echo "Download failed!"
fi
