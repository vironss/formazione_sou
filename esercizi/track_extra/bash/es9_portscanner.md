**PORTSCANNER:** Supponiamo di avere 2 VM sul vostro laptop che riescano a "vedersi" lato rete. Scrivere uno script Bash che si comporti come un "port scanner" per capire quali porte TCP sono in ascolto sull'altra VM. E' richiesto di farlo tramite un ciclo che invochi il comando nc (NetCat) e non usando l'apposita feature di tale comando. E' inoltre gradita la customizzazione dell'ip/host target e del range di porte da linea di comando tramite argomenti e relativa sanificazione dell'input.

Soluzione:

```sh
#! /usr/bin/env bash

# svuto il file di log prima di iniziare
>out.txt
re='^[1-9][0-9]{0,4}'	#regex per iniziare con valore >0 e avere fino ad altri 4 valori
ip='\b(^|[[:space:]])((0|1[0-9]{2}|[1-9][0-9]?|2[0-4][0-9]|25[0-5])\.){3}(0|1[0-9]{2}|[1-9][0-9]?|2[0-4][0-9]|25[0-5])([[:space:]]|$)\b'	#regex per il controllo dell'ip

# controllo sul numero totale dei parametri
if [[ $# != 3 ]]; then
	echo "Errore: Inserire tre valori"
	echo "Info parametri: ip inizio_porta fine_porta"
	exit 1
fi 
# controllo regex per validare l'ip dato in input
if ! [[ $1 =~ $ip ]]; then
	echo "Errore: Inserire un indirizzo ip valido"
	exit 2
fi

# controllo seul rispetto della regex
if ! [[ $2 =~ $re && $3 =~ $re ]]; then
	echo "Errore: Valori delle porte invalidi"
	exit 3
fi
# controllo sul valore mnassimo delle porte
if ! [[ $2 -lt "65536" && $3 -lt "65536" ]]; then
	echo "Errore: Inserire due valori compresi tra 1 e 65535"
	exit 4
fi
# controllo sul confronto tra le porte
if ! [[ $2 -lt $3 || $2 -eq $3 ]]; then
	echo "Errore: Il range delle porte deve essere del tipo x y con x<y"
	exit 5
fi

# ciclo for che va in sequenza a partire dal valore di $2 al valore di $3
for i in $(seq $2 $3); do
	ncat -vi 1ms $1 $i &>> out.txt
done

echo "Le porte aperte nel range $2-$3 sono: "
# filtro il file usato come log per prendere solo le porte aperte
cat out.txt | tr "." " " | awk -F ':' '$NF ~ /[0-9]+ $/ {print $NF}'
```

