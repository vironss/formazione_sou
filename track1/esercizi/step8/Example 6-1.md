L'esecuzione di un comando può produrre due tipi di ritorno:
0: successo
1+: errore o anomalia
Si può verificare il ritorno con `echo $?` che stampa l'ultimo valore di stato ottenuto
Scrivere un exit con un nr termina lo script con l'errore numerico scelto.

```sh
#!/bin/bash

echo hello # stampa la stringa hello
echo $?    # Exit status 0 returned because command executed successfully.

lskdf      # Unrecognized command.
echo $?    # Non-zero exit status returned -- command failed to execute. Errore 127

echo # stringa vuota

exit 113   # Will return 113 to shell.
           # To verify this, type "echo $?" after script terminates.

#  By convention, an 'exit 0' indicates success,
#+ while a non-zero exit value means an error or anomalous condition.
#  See the "Exit Codes With Special Meanings" appendix.
```