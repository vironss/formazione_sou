**PORTSCANNER:** Supponiamo di avere 2 VM sul vostro laptop che riescano a "vedersi" lato rete. Scrivere uno script Bash che si comporti come un "port scanner" per capire quali porte TCP sono in ascolto sull'altra VM. E' richiesto di farlo tramite un ciclo che invochi il comando nc (NetCat) e non usando l'apposita feature di tale comando. E' inoltre gradita la customizzazione dell'ip/host target e del range di porte da linea di comando tramite argomenti e relativa sanificazione dell'input.

Soluzione:

```sh
#! /usr/bin/env bash

# regex per le porte, bloccata da ^ e $ per non permettere input diversi da quelli richiesti
re='^[0-9]{1,5}$'

# variabile per semplificare la regex
oct='(0|1[0-9]{2}|[1-9][0-9]?|2[0-4][0-9]|25[0-5])'

# composizione ip tramite uso variabile
ip="^(${oct}\.){3}${oct}$"

# variabile host
host=$1

# controllo sui parametri
if [[ $# != 3 ]]; then
	echo "Errore: Inserire tre valori"
	echo "Info parametri: ip inizio_porta fine_porta"
	exit 1
fi 

# controllo che l'ip input corrisponda alla regex
if ! [[ $host =~ $ip ]]; then
	echo "Errore: Inserire un indirizzo ip valido"
	exit 2
fi

# controllo se rispetto la regex
if ! [[ $2 =~ $re && $3  =~ $re ]]; then
	echo "Errore: Valori delle porte invalidi"
	exit 3
fi

# Se la regex è rispettata, trasformo il valore in decimale
porta1=$(( 10#$2 ))	# variabile porta 1
porta2=$(( 10#$3 ))	# variabile porta 2

# controllo sul valore mnassimo delle porte
if ! [[ $porta1 -lt "65536" && $porta2 -lt "65536" ]]; then
	echo "Errore: Inserire due valori compresi tra 1 e 65535"
	exit 4
fi

# controllo sul confronto tra le porte
if ! [[ $porta1 -le $porta2 ]]; then
	echo "Errore: Il range delle porte deve essere del tipo x y con x<=y"
	exit 5
fi

# ciclo for che va in sequenza a partire dal valore di $2 al valore di $3
for((i=$porta1; i<=$porta2; i++)); do
	ncat "$host" $i < /dev/null &>> /dev/null
	if (( $?==0 )); then
	       	echo "Porta $i aperta"
		state=1
	fi
done

# controllo se almeno una porta era aperta
if ! (( $state )); then
	echo "Non ci sono porte aperte"
fi
```

