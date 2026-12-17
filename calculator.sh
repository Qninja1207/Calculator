#!/bin/bash

while true
do
echo "Calculator"

echo "Choose an operation:"
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"
echo "5. Exit"
read choice

if [ "$choice" -eq 5 ]; then
    echo "Goodbye"
    break
fi

echo "Enter first number:"
read first_number

echo "Enter second number:"
read second_number

if [ "$choice" -eq 1 ]; then
    result=$((first_number + second_number))
    echo Your answer is: $result

elif [ "$choice" -eq 2 ]; then
    result=$((first_number - second_number))
    echo Your answer is: $result

elif [ "$choice" -eq 3 ]; then
    result=$((first_number * second_number))
    echo Your answer is: $result

elif [ "$choice" -eq 4 ]; then
    if [ "$second_number" -eq 0 ]; then
        echo "Error cannot divide by zero"
    else
        result=$((first_number / second_number))
        echo Your answer is: $result
    fi

else
    echo "Invalid choice"
fi

done