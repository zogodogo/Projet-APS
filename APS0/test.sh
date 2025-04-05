#!/bin/bash

make clean
make



for test in tests/*.aps; do 
    echo "Test en cours sur le fichier $test"
    typage_output=$(./prologTerm "$test_file")
    ./prologTerm  "$test" | (swipl -s typeur.pl -g "$typage_output" )
done
