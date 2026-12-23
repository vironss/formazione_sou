Script eseguito con bash 4
Lo script dichiara un nuovo array/dizionario (chiave valore) e lo riempie con 3 elementi.
Stampa i 3 valori tramite il richiamo per chiave e infine stampa tutte le chiavi con il costrutto di espansione `!` e la chiave `*`. 

```sh
#!/bin/bash4
# fetch_address.sh

declare -A address # dichiara l'array address

# assegnazione dei valori del dizionario
address[Charles]="414 W. 10th Ave., Baltimore, MD 21236"
address[John]="202 E. 3rd St., New York, NY 10009"
address[Wilma]="1854 Vermont Ave, Los Angeles, CA 90023"

# stampa dei valori del dizionario
echo "Charles's address is ${address[Charles]}."
# Charles's address is 414 W. 10th Ave., Baltimore, MD 21236.
echo "Wilma's address is ${address[Wilma]}."
# Wilma's address is 1854 Vermont Ave, Los Angeles, CA 90023.
echo "John's address is ${address[John]}."
# John's address is 202 E. 3rd St., New York, NY 10009.

echo # riga vuota

echo "${!address[*]}"   # stampa tutte le chiavi del dizionario
```