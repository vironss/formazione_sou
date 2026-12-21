#!/usr/bin/env bash

# spostamento dentro la cartella del progetto nel caso in cui lo script viene eseguito fuori
cd "$(dirname "$0")" || exit 1

# funzione per tenere traccia del proseguimento con una barra puntinata
statusbar() {
	dot=1
	echo -n "INIZIO"
    for((i=0;i<$1;i++))
    do
    	echo -n '.'
        sleep $dot
    done
	echo "FINE"
}

# rimuove il container da entrambe le VM
pulizia() {
	vagrant ssh ping -c 'docker rm -f echo' &> /dev/null
	vagrant ssh pong -c 'docker rm -f echo' &> /dev/null
}

vagrant up

# controllo che le vm siano running prima di andare ad eseguire comandi ed evitare possibili errori
vagrant status ping --machine-readable | grep -q "state,running" || { echo "ping spento"; exit 2; }
vagrant status pong --machine-readable | grep -q "state,running" || { echo "pong spento"; exit 2; }

# se esiste già un container "echo", anche fermo, lo rimuovo: il nome sarebbe occupato
vagrant ssh ping -c '[ -n "$(docker ps -aq -f name=^echo$)" ]' && { echo "container già esistente in ping"; echo "Eseguo pulizia"; pulizia; }
vagrant ssh pong -c '[ -n "$(docker ps -aq -f name=^echo$)" ]' && { echo "container già esistente in pong"; echo "Eseguo pulizia"; pulizia; }

# a ogni uscita (ctrl+c o errore) eseguo la pulizia
trap "echo -e '\nChiusura in corso..'; pulizia" EXIT	

# ogni 60 secondi il conteiner si ferma su un nodo e viene creato sull'altro
while true
do
	echo "PING:"
	
	vagrant ssh ping -c 'docker run --rm -qd --name echo -p 8080:80 ealen/echo-server' || { echo "run ping fallita"; exit 4; }
	
	# attesa di 60 secondi sul computer host, senza tenere aperta la connessione ssh
	statusbar 60
	
	# se lo stop fallisce esco, altrimenti i container accesi sarebbero due
	vagrant ssh ping -c 'docker stop echo' || { echo "stop ping fallito"; exit 5; }

	echo "PONG:"
	
	vagrant ssh pong -c 'docker run --rm -qd --name echo -p 8080:80 ealen/echo-server' || { echo "run pong fallita"; exit 4; }

	statusbar 60
	
	vagrant ssh pong -c 'docker stop echo' || { echo "stop pong fallito"; exit 5; }

done
