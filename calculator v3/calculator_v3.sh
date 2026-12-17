#!/bin/bash

is_number(){
    [[ "$1" =~ ^-?[0-9]+([.][0-9]+)?$ ]]
}

get_number(){
    local prompt="$1"
    local value

    while true; do
    read -r -p "$prompt" value

    if is_number "$value";
    then
        REPLY="$value";
        return 0
    else
        echo "Invalid Input. Enter a number."
    fi
done
}

# Display the Calculatr menu
show_menu() {
    echo "==============="
    echo "MY CALCULATOR"
    echo "==============="

    echo "1. Addition"
    echo "2. Subtraction"
    echo "3. Multiplication"
    echo "4. Division"
    echo "5. Exit"
}

#Addition
addition() {
    result=$(awk -v a="$1" -v b="$2" 'BEGIN { printf "%.15g", a + b }')
    echo "Answer: $result"
}
#Subtraction
subtraction() {
    result=$(awk -v a="$1" -v b="$2" 'BEGIN { printf "%.15g", a - b }')
    echo "Answer: $result"
}
#Multiplication
multiplication() {
    result=$(awk -v a="$1" -v b="$2" 'BEGIN { printf "%.15g", a * b }')
    echo "Answer: $result"
}
#Division
division() {
    if awk -v b="$2" 'BEGIN { exit (b == 0 ? 0 : 1) }'; then
        echo "Error cannot divide by zero"
    else
        result=$(awk -v a="$1" -v b="$2" 'BEGIN { printf "%.2f", a / b }')
        echo "Answer: $result"
    fi
}

while true
do
    show_menu

    read -p "Choose an operation: " choice
    if ! [[ "$choice" =~ ^[1-5]$ ]];
    then
        echo "Invalid choice, choose 1,2,3,4, or 5."
        continue
    fi
    
    if [ "$choice" -eq 5 ]; then
        echo "Goodbye"
        break
    fi
get_number "Enter first number: " 
first_number="$REPLY"

get_number "Enter second number: " 
second_number="$REPLY"

if [ "$choice" -eq 1 ]; then
    addition "$first_number" "$second_number"

elif [ "$choice" -eq 2 ]; then
    subtraction "$first_number" "$second_number"

elif [ "$choice" -eq 3 ]; then
    multiplication "$first_number" "$second_number"

elif [ "$choice" -eq 4 ]; then
    division "$first_number" "$second_number"

else
    echo "Invalid choice"
fi

done