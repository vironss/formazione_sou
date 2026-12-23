Simulare un merge conflict tra due branch. Dare evidenza dall'intera sessione Git, l'errore riscontrato e risoluzione del conflitto.


Per la simulazione creo un branch di prova chiamato `test1`. Dal branch principale e da quello di prova modificherò lo stesso file.
Procedimento:
- uso il file di esercizio 1
- creo il nuovo branch e lavoro su quello
- cambio il file e lo push
- ritorno su main  e modifico il file e pusho
- Faccio merge ed ottengo:
```sh
$ git merge test1
Merge automatico di esercizi/track_extra/git/es1.md in corso
CONFLITTO (contenuto): conflitto di merge in esercizi/track_extra/git/es1.md
Merge automatico fallito; risolvi i conflitti ed esegui il commit
del risultato.
```

Soluzione:
Il merge error modifica il file e scrive entrambe le versioni. Correggo a mano cosa voglio mantenere ed effettuo il nuovo push.


Sessione git:
1. Creazione del branch

```console
$ git checkout -b test1
Si è passati a un nuovo branch 'test1'
```

2. Commit e push su `test1`

```console
$ git add .

$ git commit -m "test1"
[test1 3300863] test1
 1 file changed, 1 insertion(+), 1 deletion(-)

$ git push -u origin test1
To github.com:vironss/formazione_sou.git
 * [new branch]      test1 -> test1
branch 'test1' set up to track 'origin/test1'.

$ git add .

$ git commit -m "test1"
[test1 5f5d3ff] test1
 1 file changed, 5 insertions(+), 1 deletion(-)

$ git push
To github.com:vironss/formazione_sou.git
   3300863..5f5d3ff  test1 -> test1
```

3. Modifica dello stesso file su `main`

```console
$ git checkout main
Si è passati al branch 'main'
Il tuo branch è aggiornato rispetto a 'origin/main'.

$ git add .

$ git commit -m "test1"
[main 4db4fea] test1
 1 file changed, 1 insertion(+), 1 deletion(-)

$ git push
To github.com:vironss/formazione_sou.git
   d9a2a9f..4db4fea  main -> main
```

4. Nuova modifica su `test1`

```console
$ git checkout test1
Si è passati al branch 'test1'
Il tuo branch è aggiornato rispetto a 'origin/test1'.

$ git add .

$ git commit -m "test2"
[test1 27383fb] test2
 1 file changed, 3 insertions(+), 1 deletion(-)

$ git push
To github.com:vironss/formazione_sou.git
   5f5d3ff..27383fb  test1 -> test1
```

5. Nuova modifica su `main`

```console
$ git checkout main
Si è passati al branch 'main'
Il tuo branch è aggiornato rispetto a 'origin/main'.

$ git add .

$ git commit -m "secondo test"
[main 2a59582] secondo test
 1 file changed, 6 insertions(+)

$ git push
To github.com:vironss/formazione_sou.git
   4db4fea..2a59582  main -> main
```

6. Merge di `test1` in `main`: conflitto

```console
$ git merge test1
Merge automatico di esercizi/track_extra/git/es1.md in corso
CONFLITTO (contenuto): conflitto di merge in esercizi/track_extra/git/es1.md
Merge automatico fallito; risolvi i conflitti ed esegui il commit
del risultato.

$ git status
Sul branch main
Il tuo branch è aggiornato rispetto a 'origin/main'.

Hai dei percorsi non sottoposti a merge.
  (risolvi i conflitti ed esegui "git commit")
  (usa "git merge --abort" per interrompere il merge)

Percorsi non sottoposti a merge:
  (usa "git add <file>..." per contrassegnare il conflitto come risolto)
	entrambi modificati: esercizi/track_extra/git/es1.md

File non tracciati:
  (usa "git add <file>..." per includere l'elemento fra quelli di cui verrà eseguito il commit)
	esercizi/track_extra/git/e1.md

nessuna modifica aggiunta al commit (usa "git add" e/o "git commit -a")
```

7. Risoluzione: commit e push

Dopo aver corretto a mano il file in conflitto:

```console
$ git add .

$ git commit -m "commit del merge conflict"
[main e3314df] commit del merge conflict

$ git push
To github.com:vironss/formazione_sou.git
   2a59582..e3314df  main -> main
```

8. Grafo finale

```console
$ git log --oneline --graph --decorate
*   e3314df (HEAD -> main, origin/main, origin/HEAD) commit del merge conflict
|\  
| * 27383fb (origin/test1, test1) test2
| * 5f5d3ff test1
| * 3300863 test1
* | 2a59582 secondo test
* | 4db4fea test1
|/  
*   d9a2a9f Merge branch 'es1git'
[...]