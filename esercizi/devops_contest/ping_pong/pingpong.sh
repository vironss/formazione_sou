#!/usr/bin/env bash

# spostamento dentro la cartella del progetto nel caso in cui lo script viene eseguito fuori
cd "$(dirname "$0")" || exit 1

# funzione per creare la barra di caricamento per tenere traccia del proseguo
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

# funzione per assicurarsi che alla chiusura improvvisa il container si chiude su entrambe le vm
pulizia() {
	vagrant ssh ping -c 'docker rm -f echo' &> /dev/null
	vagrant ssh pong -c 'docker rm -f echo' &> /dev/null
}

# primo avvio
vagrant up

# controllo che le vm siano running
vagrant status ping --machine-readable | grep -q "state,running" || { echo "ping spento"; exit 2; }
vagrant status pong --machine-readable | grep -q "state,running" || { echo "pong spento"; exit 2; }

#controllo iniziale che niente sia avviato
vagrant ssh ping -c '[ -n "$(docker ps -aq -f name=^echo$)" ]' && { echo "container già esistente in ping"; echo "Eseguo pulizia"; pulizia; }
vagrant ssh pong -c '[ -n "$(docker ps -aq -f name=^echo$)" ]' && { echo "container già esistente in pong"; echo "Eseguo pulizia"; pulizia; }

trap "echo -e '\nChiusura in corso..'; pulizia" EXIT	

# avvio loop
while true
do
	echo "PING:"
	
	# ping: esecuzione del comando di creazione e start del container su porta 8080
	vagrant ssh ping -c 'docker run --rm -qd --name echo -p 8080:80 ealen/echo-server' || { echo "run ping fallita"; exit 4; }
	
	# sleep eseguito sulla macchina principale per evitare di rimanere collegato in ssh
	# sleep 60 
		
	# versione con la barra che conta i secondi
	statusbar 60
	
	# stop del container
	vagrant ssh ping -c 'docker stop echo' || { echo "stop fallito"; exit 5; }

	# attesa di un secondo 
	sleep 1

	echo "PONG:"
	
	# pong: esecuzione del comando di creazione e start del container su porta 8080
	vagrant ssh pong -c 'docker run --rm -qd --name echo -p 8080:80 ealen/echo-server' || { echo "run pong fallita"; exit 4; }

	# sleep eseguito sulla macchina principale per evitare di rimanere collegato in ssh
	# sleep 60
	
	# sleep alternativo con la barra puntinata
	statusbar 60
	
	# stop del container
	vagrant ssh pong -c 'docker stop echo' || { echo "stop fallito"; exit 5; }

done
