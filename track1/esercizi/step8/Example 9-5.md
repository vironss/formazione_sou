
Script che fa un controllo sull'utente che lo esegue per verificare se è root o no.
La prima versione lo fa tramite UID numerico confrontando i due valori e stampa di conseguenza.
La versione alternativa fa uso del nome invece che dello UID
```sh
#!/bin/bash
# am-i-root.sh:   Am I root or not?

ROOT_UID=0   # Root has $UID 0.

if [ "$UID" -eq "$ROOT_UID" ]  # confronto tra uid attuale e quello root
then
  echo "You are root."
else
  echo "You are just an ordinary user (but mom loves you just the same)."
fi

exit 0 # uscita con successo

# ============================================================= #
# Code below will not execute, because the script already exited.

# An alternate method of getting to the root of matters:

ROOTUSER_NAME=root # assegnazione variabile

username=`id -nu`              # Or...   username=`whoami`
if [ "$username" = "$ROOTUSER_NAME" ]
then
  echo "Rooty, toot, toot. You are root."
else
  echo "You are just a regular fella."
fi
```