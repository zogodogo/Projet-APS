#!/bin/bash

make clean
make


if [ $# -ge 1 ]; then
    # Si un argument est fourni, on ne teste que ce fichier
    test_files=("$@")
else
    # Sinon, on prend tous les fichiers .aps du dossier tests
    test_files=(../APS0/tests/*.aps ../APS1/tests/*.aps ../APS1A/tests/*.aps ../APS2/tests/*.aps tests/*.aps)
fi


for test_file in "${test_files[@]}"; do
    echo ""
    echo "🔍 Test du fichier : $test_file"

    echo ""

    cat $test_file 

    echo ""

    # Génère le terme depuis le fichier APS
    term=$(./prologTerm "$test_file")


    # Appelle SWI-Prolog avec le programme et récupère la sortie
    output=$(echo "$term" | swipl -q -s typeur.pl  2>&1)



    # Vérifie si la sortie contient un message de succès (à adapter selon ton `typeur.pl`)
    if echo "$output" | grep -q "Warning: Goal (directive) failed"; then
         echo "❌ Mauvais typage"
    else
        echo "✅ Bien typé"
        output_eval=$(./eval "$test_file"  2>&1)
        echo "$output_eval"
    fi
done
