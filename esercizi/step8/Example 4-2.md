
Nello script vengono fatti vedere i metodi si assegnazione di una variabile. 
Una variabile viene detta naked durante la creazione, l'assegnazione, l'annullamento e l'esportazione.
Fa vedere come nel primo caso si ha una assegnazione stringa, quindi anche se scrivo 19+6 l'output sarà "19+6"
La variante con `let` considera gli argomenti come espressione aritmetica, quindi l'assegnazione di 19+6 produce "25"
Usando `a` nel ciclo for, quella a non è locale, ma globale parte dal primo valore del for e assume ad ogni iterazione il valore successivo, sovrascrivendo il valore precedente. Alla fine del ciclo la variabile avrà l'ultimo valore ottenuto.
Con `read a` prendo in stdin un valore e lo immetto dentro `a`

```sh
#!/bin/bash
# Naked variables

echo #stampa valore vuoto

# When is a variable "naked", i.e., lacking the '$' in front?
# When it is being assigned, rather than referenced.
# Una variabile viene detta 'naked' quando la dichiari o assegni un valore, quando la annulli o quando la esporti.

a=879 # assegnazione di 879 alla variabile a
echo "The value of \"a\" is $a." # stampa la stringa e il valore di a

let a=16+5 # assegnazione tramite let, a prende il valore della addizione
echo "The value of \"a\" is now $a." # stampa la stringa e il valore di a attuale

echo # stampa riga vuota

# In a 'for' loop (really, a type of disguised assignment):
echo -n "Values of \"a\" in the loop are: " # stampa la riga
for a in 7 8 9 11	# per a nei valori 7 8 9 11
do
  echo -n "$a "	# stampa il valore di a ( 7 8 9 11 )
done

echo # riga vuota
echo # riga vuota

# In a 'read' statement (also a type of assignment):
echo -n "Enter \"a\" " # stampa la riga
read a # riempio a tramite stdin
echo "The value of \"a\" is now $a." # stampo il valore di a inserito in stdin

echo # riga vuota

exit 0 # uscita con successo
```