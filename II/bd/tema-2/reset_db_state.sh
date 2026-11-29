#!/usr/bin/env bash

# script pentru resetarea state-ului bazei de date
# ne permite sa rulam din nou toate comenzile a.i sa verificam daca totul merge corect

# stergem baza de date originala
psql -U student -d postgres -c "DROP DATABASE formula1;"

# stergem backup-ul
psql -U student -d postgres -c "DROP DATABASE formula1_backup;"

# @todo: update la script ca sa putem face drop in functie de nevoie