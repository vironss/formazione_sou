Manca dichiarazione di shebang
Script che esegue la pulizia dei file log tramite l'uso del file null di linux. La stessa situazione si potrebbe ricavare con solo `>` davanti al nome del file: `>file.txt`
```sh
# Cleanup 
# Run as root, of course. 
cd /var/log # si sposta nella cartella log
cat /dev/null > messages # svuota il file messages
cat /dev/null > wtmp # svuota il file messages
echo "Log files cleaned up." # stampa la riga
```
