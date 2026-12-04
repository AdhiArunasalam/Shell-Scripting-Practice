#!/bin/bash

read -p "Do you want to create (1) or delete account (0): " choice

if [[ "$choice" -eq 1 ]]; then
    echo "------------Creating Account-------------"
    read -p "Enter username to create account: " name
    if sudo useradd -m "$name"; then
        echo "Account created successfully!"
        grep  "$name" /etc/passwd
    else
        echo "Failed to create account."
    fi
elif [[ "$choice" -eq 0 ]]; then
    echo "------------Deleting Account-------------"
    read -p "Enter Username to delete account: " name
    if sudo userdel -r "$name"; then
        echo "Account deleted successfully"
    else
        echo "Failed to delete account."
    fi
else
    echo "Enter valid choice (1 or 0)"
fi
