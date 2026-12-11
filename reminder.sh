#!/bin/bash

echo "================================"
echo "        SIMPLE REMINDER"
echo "================================"

read -p "What should I remind you? " message

if [ -z "$message" ]; then
echo "Reminder message cannot be empty!"
exit 1
fi

read -p "After how many seconds? " seconds

if ! [[ "$seconds" =~ ^[0-9]+$ ]] || [ "$seconds" -eq 0 ]; then
echo "Please enter a valid positive number!"
exit 1
fi

echo ""
echo "Reminder set successfully!"
echo "Waiting for $seconds seconds..."

sleep "$seconds"

echo ""
echo "================================"
echo "           REMINDER!"
echo "================================"
echo "$message"
echo "================================"
