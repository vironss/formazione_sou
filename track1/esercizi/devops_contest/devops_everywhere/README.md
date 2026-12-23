# DevOps Everywhere
DevOps Everywhere è un progetto Vagrant con una macchina Linux che avvia un web server Apache e mostra una pagina web.

## Requisiti
Programmi da installare:
- `Vagrant`
- `VirtualBox`

## Avvio
`vagrant up` dalla cartella del progetto.

## Come si ferma
Con `vagrant halt`, che spegne la macchina virtuale.
Per eliminarla si usa `vagrant destroy`.

## Verifica
Visitare `localhost:8090` dal browser oppure usare `curl localhost:8090`. La pagina mostra `Hello DevOpsTribe!`.

## Struttura

| File          | Descrizione                                           |
| ------------- | ----------------------------------------------------- |
| `Vagrantfile` | Definisce la VM, l'inoltro della porta e il provision |

## Scelte progettuali

**Provision inline:**
Lo script è breve, quindi l'ho scritto direttamente nel `Vagrantfile`. Installa Apache, lo avvia e crea la pagina web.

**Gestione degli errori:**
`set -euo pipefail` ferma lo script al primo errore.
`export DEBIAN_FRONTEND=noninteractive` evita che l'installazione dei pacchetti rimanga in attesa di un input.

**Avvio di Apache:**
`systemctl --now enable apache2` avvia Apache subito e a ogni accensione della VM.

**Porta:**
La porta `80` della VM è inoltrata sulla porta `8090` del computer host.
