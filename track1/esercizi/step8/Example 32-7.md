Script che simula una barra di caricamento tramite l'uso di processi in background. 
Utilizza un gruppo di comandi da mandare in background gestendo l'uscita con trap e il segnale manuale SIGUSR1. Nel caso di un arresto anomalo o improvviso, agisce il primo trap a chiudere il processo figlio, altrimenti si attende l'intervallo e viene chiuso il processo. 
```sh
#! /bin/bash
# progress-bar2.sh
# Author: Graham Ewart (with reformatting by ABS Guide author).
# Used in ABS Guide with permission (thanks!).

# Invoke this script with bash. It doesn't work with sh.

interval=1 				# dichiarazione e assegnazione variabile
long_interval=10 		# dichiarazione e assegnazione variabile

# gruppo di comandi che viene avviato in bg
{
     trap "exit" SIGUSR1	# gestore di segnale che termina il processo
     sleep $interval; sleep $interval # aspetta 2 interval
     while true 		# ciclo infinito
     do
       echo -n '.'     	# Use dots.
       sleep $interval 
     done; } &         	# mette il gruppo di comandi come processo in background

pid=$! 					# prende il pid del processo
trap "echo !; kill -USR1 $pid; wait $pid"  EXIT        # Gestisce interruzioni improvvise come il ctrl+c inviando il

echo -n 'Long-running process ' 
sleep $long_interval 	# aspetta 10s
echo ' Finished!'

kill -USR1 $pid 		# uccide il processo figlio in background
wait $pid             	# aspetta la fine del processo
trap EXIT				# pulisce lo stato trap di EXIT

exit $?					# ultimo stato di uscita
```