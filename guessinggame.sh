#!/usr/bin/env bash

# Fonction pour compter le nombre de fichiers dans le répertoire courant
count_files() {
    local file_count
    file_count=$(ls -1A | wc -l)
    echo "$file_count"
}

# Fonction principale du jeu
play_game() {
    local actual_count
    local guess

    actual_count=$(count_files)

    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

    while true
    do
        read -p "Entrez votre estimation : " guess

        # Vérifie que l'entrée est un nombre
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Veuillez entrer un nombre valide."
            continue
        fi

        if [ "$guess" -lt "$actual_count" ]; then
            echo "Trop bas ! Essayez encore."
        elif [ "$guess" -gt "$actual_count" ]; then
            echo "Trop haut ! Essayez encore."
        else
            echo "Félicitations ! Vous avez deviné le bon nombre de fichiers."
            break
        fi
    done
}

# Appel de la fonction principale
play_game
