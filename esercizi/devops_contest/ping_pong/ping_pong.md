ID: ping_pong
Difficoltà: difficile

Creare un progetto Vagrant a due nodi Linux con dentro Docker.

Solamente un nodo alla volta deve girare il container [https://hub.docker.com/r/ealen/echo-server](https://hub.docker.com/r/ealen/echo-server) Ogni 60 secondi, il container deve migrare sul nodo "scarico". Questo significa che il container è come se facesse ping pong da un nodo all'altro.

Potete utilizzare quello che volete, soluzioni particolari con Bash, orchestratori di container, Jenkins, linguaggi vari. Lo scopo dell'attività non è puramente tecnico.

Si vuole testare la capacità di trovare soluzione anche temporanee ma funzionanti.

Link utili:

https://www.vagrantup.com/

https://www.vagrantup.com/intro/getting-started/project_setup.html

** Se già usate Bash potete utilizzare un provisioning bastato su shell scripting

https://www.vagrantup.com/docs/provisioning/shell.html

https://github.com/sourcesense/demo-liferay

https://github.com/patrickdlee/vagrant-examples

https://github.com/lucky-sideburn/chef_training