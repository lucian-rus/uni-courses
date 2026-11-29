#!/usr/bin/env bash

# postgresql nu foloseste sintaxa de import/export, dar avem posibilitatea de a face pg_dump
# https://stackoverflow.com/questions/37984733/postgresql-export-database-to-sql-file
# exercitiul 10 se rezolva sub forma de shell script si se poate rula inafara psql

# toate detaliile de rezolvare se pot gasi pe pg_dump
# https://www.postgresql.org/docs/current/app-pgdump.html

# pg_dump       - comanda folosita pentru export
# -U <user>     - user-ul student
# -d <db>       - baza de date pe care vrem sa o exportam
# -F p          - format plain
# -f <nume>     - fisierul in care face export-ul
pg_dump -U student -d formula1 -F p -f formula1_backup.sql

# cream o baza noua de date folosind psql fara a intra in cli
# -d <db>       - in ce baza de date lucram
# -c <cmd>      - comanda pe care vrem sa rulam
psql -U student -d postgres -c "CREATE DATABASE formula1_backup;"

# facem import-ul
# https://www.w3resource.com/PostgreSQL/snippets/import-sql-dump-into-postgresql-database.php
psql -U student -d formula1_backup -f formula1_backup.sql

# daca deschidem psql acum, putem sa vedem ca toate datele s-au restaurat
# putem sa facem o afisare a view-urilor definite pentru clasamente pentru a avea siguranta ca s-a facut corect backup-ul
psql -U student -d formula1_backup -c "SELECT * FROM v_driver_standings;"
psql -U student -d formula1_backup -c "SELECT * FROM v_team_standings;"