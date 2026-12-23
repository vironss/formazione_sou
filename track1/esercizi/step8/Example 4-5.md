
Script che prende come parametri 10 valori e per ognuno verifica che la stringa non sia vuota. Stampa poi i valori inseriti uno ad uno e infine tutti insieme.
Alla fine fa un controllo sul numero di parametri per verificare se sono minori di quelli richiesti.
Se i parametri sono meno di 10 lo script esegue i controlli solo sui parametri inseriti e poi restituisce l'avviso dell'if di controllo parametri.
```sh
#!/bin/bash

# Call this script with at least 10 parameters, for example
# ./scriptname 1 2 3 4 5 6 7 8 9 10
MINPARAMS=10 # creazione variabile con assegnazione valore 10

echo # riga vuota

echo "The name of this script is \"$0\"." 
# Adds ./ for current directory
echo "The name of this script is \"`basename $0`\"."
# Strips out path name info (see 'basename')

echo # riga vuota

if [ -n "$1" ]              # controllo che il primo parametro non sia vuoto
then
 echo "Parameter #1 is $1"  # stampa il valore del primo parametro
fi 

# i commenti sono simili per tutti gli if

if [ -n "$2" ]
then
 echo "Parameter #2 is $2"
fi 

if [ -n "$3" ]
then
 echo "Parameter #3 is $3"
fi 

# ...


if [ -n "${10}" ]  # Parameters > $9 must be enclosed in {brackets}.
then
 echo "Parameter #10 is ${10}"
fi 

echo "-----------------------------------"
echo "All the command-line parameters are: "$*""

if [ $# -lt "$MINPARAMS" ]
then
  echo # riga vuota
  echo "This script needs at least $MINPARAMS command-line arguments!"
fi  

echo # riga vuota

exit 0 # uscita con successo

```