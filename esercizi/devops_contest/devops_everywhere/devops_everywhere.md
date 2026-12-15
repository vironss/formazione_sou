ID: devops_everywhere
Difficoltà: semplice

Creare un progetto Vagrant. Tramite un provisioner a vostra scelta (shell scripting, Puppet, Ansible, Chef, ecc...) configurate una macchina Linux ( nessuna preferenza sulla distribuzione ). Sarete liberi di decidere cosa far fare alla macchina. L'importante è che sia portabile. Colui che analizzerà il vostro progetto dovrà eseguire 'vagrant up' e utilizzarla.

Se non conoscete Vagrant, questo è il momento giusto!!!.

Il progetto deve veramente essere di base. Date spazio alla fantasia, potete configurare anche una web radio per quanto mi riguarda. L’aspetto fantasioso sarà un dato preferenziale.

Vagrantfile:
```bash
# -*- mode: ruby -*-
# vi: set ft=ruby :

# Versione di configurazione: default (2)
Vagrant.configure("2") do |config|

# come VM ne prendo una dal Vagrant Cloud in modo che possa essere scaricata
  config.vm.box = "bento/debian-13"
  
# creo un inoltro delle porte per la porta 80 sulla 8090 dell'host
  config.vm.network "forwarded_port", guest: 80, host: 8090

# configurazione del provision
  config.vm.provision "shell", inline: <<-SHELL
     set -euo pipefail
     export DEBIAN_FRONTEND=noninteractive
     apt-get update -q
     apt-get install -y apache2
     systemctl --now enable apache2 > /dev/null
     echo "Hello DevOpsTribe!" | tee /var/www/html/index.html
     echo "Provisioning finito: $(date)"
  SHELL
  config.vm.post_up_message = "Visitare localhost:8090 per la visualizzazione della pagina web"
end
```

Inizialmente ho effettuato un `vagrant init` per la creazione del file `Vagrantfile`.
Il Vagrantfile utilizza la configurazione di version `2`.
Come vm prendo una distro debian 13 dal Vagrant Cloud.
Attivo l'inoltro della porta `80` sulla porta `8090`.
Utilizzo un provision di tipo inline.

Provision:
```sh
# set necessario in caso di errore sulla pipeline, ferma l'esecuzione.
set -euo pipefail
# export necessario durante l'installazione dei pacchetti per evitare che la vm rimanga in attesa di un input da parte dell'utente
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
# installazione apache web server
apt-get install -y apache2
# abilitazione con avvio (--now) di apache2 se per qualche motivo non si è avviato
systemctl --now enable apache2 > /dev/null
echo "Hello DevOpsTribe!" | tee /var/www/html/index.html
echo "Provisioning finito: $(date)"
```

Per l'avvio della pagina web, visitare: `localhost:8090`