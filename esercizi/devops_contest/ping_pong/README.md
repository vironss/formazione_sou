
# Ping Pong
Ping Pong è un progetto con due nodi Vagrant in cui un container si sposta ogni 60 secondi tra i due nodi. In questo progetto il container non si sposta veramente: viene fermato ed eliminato, poi ne viene creato uno nuovo sull'altro nodo.

## Requisiti
Programmi da installare:
- `Vagrant` 
- `VirtualBox`

## Avvio
`bash pingpong.sh` oppure, con i permessi di esecuzione, `./pingpong.sh`.

## Come si ferma
Con `Ctrl+C`, che rimuove il container dai nodi. 
Le macchine virtuali rimangono accese: per spegnerle si usa `vagrant halt`.

## Verifica
`curl 192.168.60.11:8080` per ping e `.12` per pong. Risponde solo il nodo attivo.

## Struttura

| File           | Descrizione                                           |
| -------------- | ----------------------------------------------------- |
| `Vagrantfile`  | Definisce le due VM e la rete privata                 |
| `pingpong.sh`  | Gestisce la migrazione del container tra le due VM    |
| `provision.sh` | Configura le VM: installa Docker e scarica l'immagine |

## Scelte progettuali

**Creazione di un nuovo container ogni volta:**
`vagrant ssh ping -c 'docker run --rm -qd --name echo -p 8080:80 ealen/echo-server' || { echo "run ping fallita"; exit 4; }`
Utilizzo `--rm` per eliminare il container una volta finito. Se il container salvasse i dati, andrebbero persi, ma `echo-server` è stateless, quindi non ci sono particolari vantaggi nel tenerlo.

**Gestione degli errori:**
`set -euo pipefail` ferma lo script al primo errore.
`export DEBIAN_FRONTEND=noninteractive` evita che l'installazione dei pacchetti rimanga in attesa di un input.

**Sleep:**
Per lo sleep ho creato una funzione che mi avvisa all'inizio, durante e alla fine della run di un container. L'esecuzione avviene sul computer host, senza tenere aperta la connessione ssh. 
Lo script è visibile nel file `pingpong.sh`.

