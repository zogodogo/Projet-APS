#!/bin/bash

make clean
make 
make eval




for test_file in tests/*.aps1; do
    echo "🔍 Test du fichier : $test_file"

    # Génère le terme depuis le fichier APS
    term=$(./prologTerm "$test_file")


    # Appelle SWI-Prolog avec le programme et récupère la sortie
    # output=$(echo "$term" | swipl -q -s typeur.pl  2>&1)



    # Vérifie si la sortie contient un message de succès (à adapter selon ton `typeur.pl`)
    if echo "$output" | grep -q "Typage réussi"; then
        echo "✅ Bien typé"
        output_eval=$(./eval "$test_file"  2>&1)
        echo "$output_eval"
    else
        echo "❌ Mauvais typage"
    fi
done
