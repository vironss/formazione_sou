Individuare i comandi necessari per creare un secondo repository remoto oltre a quello principale. Eseguire pull e push puntando ai diversi remote configurati ed effettuare il mirroring completo di un repository A verso un repository B.

Fare anche il test nel caso in cui qualcuno carichi una modifica sul repo mirror e poi, dal repo principale, venga modificato lo stesso file.


Soluzione:
Lavoro in un lab locale con 2 repository: `A.git` (principale) e `B.git` (secondario, poi mirror). Sono repo `--bare`, cioè senza file di lavoro, e fanno la parte del server.

Per fare i commit uso dei cloni: `lavoro` (clone di A) e `collega` (clone di B, usato solo nel test).

Procedimento:
1. creo la cartella del lab
2. creo i 2 repo bare locali, `A.git` e `B.git`
3. clono `A.git` nella cartella `lavoro` con che A diventa il remote `origin`
4. da dentro `lavoro` aggiungo `B.git` come secondo remote con `git remote add secondario <percorso>`
5. creo il primo file, faccio il commit e il push su entrambi i remote
6. faccio un secondo commit e lo carico solo su A
7. faccio il push anche su B
8. creo un nuovo branch `prova` con un file di prova e un tag, e li carico solo su A
9. da dentro `A.git` faccio il mirror completo su B con `git push --mirror`
10. elimino `prova` da A e rilancio il mirror: sparisce anche da B
11. test: clono B in `collega`, modifico il file e lo carico su B, poi modifico lo stesso file in `lavoro` e lo carico su A
12. da A provo un push normale su B, che viene rifiutato, poi il mirror, che sovrascrive la modifica del collega
13. da `collega` faccio pull da A, risolvo il conflitto e carico il risultato su A
14. rilancio il mirror per riallineare B


Sessione git:
1. Creazione dei due repo e del secondo remote

```console
$ mkdir lab-remote && cd lab-remote
$ git init --bare -b main A.git
$ git init --bare -b main B.git
$ git clone A.git lavoro
$ cd lavoro

$ git remote add secondario ../B.git

$ git remote -v
origin	~/lab-remote/A.git (fetch)
origin	~/lab-remote/A.git (push)
secondario	../B.git (fetch)
secondario	../B.git (push)
```


2. Push del primo commit su entrambi i remote

```console
$ echo "prima riga" >> file.txt
$ git add file.txt
$ git commit -m "commit 1"

$ git push -u origin main
To ~/lab-remote/A.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.

$ git push secondario main
To ../B.git
 * [new branch]      main -> main
```

3. Push del secondo commit solo su A

```console
$ echo "prova" >> file.txt
$ git commit -am "commit 2"

$ git push origin main
To ~/lab-remote/A.git
   3a14828..f6f76fa  main -> main

$ git log --oneline --all --decorate
f6f76fa (HEAD -> main, origin/main) commit 2
3a14828 (secondario/main) commit 1
```

B è rimasto al primo commit. Lo riallineo e faccio pull da entrambi:

```console
$ git push secondario main
To ../B.git
   3a14828..f6f76fa  main -> main

$ git pull origin main
Già aggiornato.

$ git pull secondario main
Già aggiornato.
```

4. Mirror completo di A su B

Aggiungo ad A un branch, un tag e un nuovo commit su `main`, senza caricarli su B:

```console
$ git switch -c prova
$ echo "prova" >> prova.txt
$ git add prova.txt
$ git commit -m "prova"
$ git push origin prova
$ git tag 1.0
$ git push origin 1.0
$ git switch main
$ echo "ciao" >> file.txt
$ git commit -am "ciao"
$ git push origin main
```

Poi lancio il mirror direttamente da A:

```console
$ cd ../A.git

$ git push --mirror ../B.git
To ../B.git
   f6f76fa..6fa9381  main -> main
 * [new branch]      prova -> prova
 * [new tag]         1.0 -> 1.0

$ git ls-remote ../B.git
6fa9381ef7cf56e3e9647197a85a12bed2adf66b	HEAD
6fa9381ef7cf56e3e9647197a85a12bed2adf66b	refs/heads/main
6f935c75434d3b90c9a940d90f96f2726aaa06f7	refs/heads/prova
6f935c75434d3b90c9a940d90f96f2726aaa06f7	refs/tags/1.0
```

Elimino prova per testare il mirror

```console
$ cd ../lavoro
$ git push origin --delete prova
$ cd ../A.git

$ git push --mirror ../B.git
To ../B.git
 - [deleted]         prova
```

5. Test

Clono B e carico una modifica:

```console
$ cd ..
$ git clone B.git collega
$ cd collega
$ echo "versione modificata" >> file.txt
$ git commit -am "edite"

$ git push origin main
To ~/lab-remote/B.git
   6fa9381..caa0afb  main -> main
```

Modifico lo stesso file su A:

```console
$ cd ../lavoro
$ echo "versione originale" >> file.txt
$ git commit -am "originale"

$ git push origin main
To ~/lab-remote/A.git
   6fa9381..7ad1238  main -> main
```

Ora ho due modifiche differenti. Da A, un push normale viene rifiutato:

```console
$ cd ../A.git

$ git push ../B.git main
To ../B.git
 ! [rejected]        main -> main (fetch first)
error: push di alcuni riferimenti su '../B.git' non riuscito
```

Il mirror invece passa, e sovrascrive:

```console
$ git push --mirror ../B.git
To ../B.git
 + caa0afb...7ad1238 main -> main (forced update)

$ git --git-dir=../B.git log --oneline main
7ad1238 originale
6fa9381 ciao
f6f76fa commit 2
3a14828 commit 1
```

L'ultimo commit di B è stato sovrascritto. Git non segnala nessun conflitto, solo `forced update`.

6. Recupero della modifica e conflitto

Il commit esiste ancora nel clone `collega`. Da lì aggiungo A come remote e unisco le due storie:

```console
$ cd ../collega
$ git remote add principale ../A.git

$ git pull --no-rebase principale main
Merge automatico di file.txt in corso
CONFLITTO (contenuto): conflitto di merge in file.txt
Merge automatico fallito; risolvi i conflitti ed esegui il commit
del risultato.

$ cat file.txt
prima riga
prova
ciao
<<<<<<< HEAD
versione modificata
=======
versione originale
>>>>>>> 7ad1238fd21be34e32ce31de645bfd4e635833d9
```

Il conflitto compare adesso, perché con `pull` provo a unire due modifiche. Correggo a mano e poi carico su A:

```console
$ git add file.txt
$ git commit -m "versione merge"

$ git push principale main
To ../A.git
   7ad1238..6d0289d  main -> main
```

7. Riallineamento di B

```console
$ cd ../A.git

$ git push --mirror ../B.git
To ../B.git
   7ad1238..6d0289d  main -> main

$ git --git-dir=../B.git log --oneline --graph main
*   6d0289d versione merge
|\  
| * 7ad1238 originale
* | caa0afb edite
|/  
* 6fa9381 ciao
* f6f76fa commit 2
* 3a14828 commit 1
```

