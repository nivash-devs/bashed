#!/usr/bin/env bash

RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
RESET="\e[0m"
BLUE="\e[34m"

clear

echo "cooking..."
sleep 1
echo -e "${GREEN}done${RESET}"
echo -e "${YELLOW}type quit to leave the game${RESET}"

echo -e "${BLUE}"
cat <<"EOF"

--------------------------------------------------------------
        --------------------------------------------

        -/-/-/-/-/-/-/- guess bro -/-/-/-/-/-/-/-/-/

        ---------------------------------------------
--------------------------------------------------------------

EOF
echo -e "${RESET}"

while true; do

    number=$((RANDOM % 100 + 1))
    trys=0
    guesses=0
    difficulty=0

    while true; do
        echo -e "${GREEN}easy${RESET}/${YELLOW}medium${RESET}/${RED}hard${RESET}"
        read -p "what difficulty? - " difficulty
        if [ "$difficulty" = easy ]; then
            number=$((RANDOM % 10 + 1))
            break
        elif [ "$difficulty" = medium ]; then
            number=$((RANDOM % 100 + 1))
            break
        elif [ "$difficulty" = hard ]; then
            number=$((RANDOM % 1000 + 1))
            break
        else
            echo  -e "${RED}put a valid difficulty${RESET}"
        fi
    done

    while [ "$guesses" -ne "$number" ]; do
        read -p "guess number - " guesses
        if [ "$guesses" = "quit" ]; then
            echo "catch you later twin"
            exit
        fi
        if [[ ! "$guesses" =~ ^[0-9]+$ ]]; then
            echo -e "${RED}use ${RESET}only numbers"
            guesses=0
            continue
        fi
        trys=$((trys + 1))
        if [ "$trys" -ge 10 ] && [ "$guesses" -ne "$number" ]; then
            echo "lmao imagine losing"
            break
        fi
        if [ "$guesses" -lt "$number" ]; then
            echo -e "${GREEN}go higher bro${RESET}"
        elif [ "$guesses" -gt "$number" ]; then
            echo -e "${BLUE}go lower bro${RESET}"
        fi
    done

    if [ "$guesses" -eq "$number" ]; then
        echo "You guessed the number in $trys tries!"
    fi

    echo -en "u wanna play again? (${GREEN}yes${RESET}/${RED}no${RESET}) "
    read again
    if [ "$again" != "yes" ]; then
        echo -e "${GREEN}thanks for playing${RESET}"
        break
    fi

done

