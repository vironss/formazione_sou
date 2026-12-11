Si fa uso solo dei comandi visti nel pdf dello step

1. Determinare il numero di files nella directory /bin la cui prima
lettera è “c”.
Soluzione:
Devo mettere `/` alla fine di bin poiché `/bin` è un link per `/usr/bin` e viene interpretato come file altrimenti
```bash
find /bin/ -name "c*" | wc -l
```

2. Creare un file contenente i nomi dei primi 7 files della
directory /etc.

```bash
ls /etc | head -n 7 > file.txt
```

3. Determinare il numero dei files della current directory nel cui
nome compare la stringa “string”.

```bash
find . -name "*string*" | wc -l 
```

4. Creare un file contenente una lista col nome di 10 comandi di
/bin ordinati secondo il momento dell’ultimo accesso.

```bash
ls /bin/ --time=u --sort=time | head -n 10 > file.txt
```

5. Creare un file contenente i nomi dei primi 7 files e gli ultimi 6
files (in ordine alfabetico) della directory /etc.

```bash
(ls /etc | head -n 7 && ls /etc | tail -n 6) > file.txt
```

6. Creare un file contenente una lista coi nomi di 8 files in
/usr/sbin ordinati secondo il momento dell’ultima modifica.

```bash 
ls -t /usr/sbin/ | head -n 8 > file.txt
```



**PDF_2**
1. Si stampi l’insieme dei metadati per i file seguenti:
   $HOME
   /tmp/.X11-unix/X0
   /dev/sda1
   /dev/tty0
   Notate delle differenze?

Soluzione:
Uso `stat` per stampare i metadati
La seconda richiesta produce errore: missing file
Le differenze:
`/dev/sda1` e `/dev/tty0` hanno il campo extra `Tipo device` e tutti si differenziano dal tipo di file scritto dopo `Blocco di IO`
```bash
$ **stat** /dev/sda1
  File: /dev/sda1
  Dim.: 0         Blocchi: 0          Blocco di IO: 512    file speciale a blocchi
Device: 6h/6d Inode: 330         Coll.: 1     Tipo device: 8,1
Accesso: (0660/brw-rw----)  Uid: (    0/    root)   Gid: (    6/    disk)
Contesto: system_u:object_r:fixed_disk_device_t:s0
Accesso  : 2026-12-04 09:07:33.298000515 +0100
Modifica : 2026-12-04 09:07:32.553000476 +0100
Cambio   : 2026-12-04 09:07:32.553000476 +0100
Creazione: 2026-12-04 09:07:27.044000186 +0100

$ stat /dev/tty0
  File: /dev/tty0
  Dim.: 0         Blocchi: 0          Blocco di IO: 4096   file speciale a caratteri
Device: 6h/6d Inode: 13          Coll.: 1     Tipo device: 4,0
Accesso: (0620/crw--w----)  Uid: (    0/    root)   Gid: (    5/     tty)
Contesto: system_u:object_r:tty_device_t:s0
Accesso  : 2026-12-04 09:07:31.616000427 +0100
Modifica : 2026-12-04 09:07:31.616000427 +0100
Cambio   : 2026-12-04 09:07:31.616000427 +0100
Creazione: 2026-12-04 09:07:27.646107211 +0100

$ stat $HOME
  File: /home/viron
  Dim.: 4096      Blocchi: 8          Blocco di IO: 4096   directory
Device: fd00h/64768d Inode: 1132177     Coll.: 21
Accesso: (0700/drwx------)  Uid: ( 1000/   viron)   Gid: ( 1000/   viron)
Contesto: unconfined_u:object_r:user_home_dir_t:s0
Accesso  : 2026-12-04 15:59:08.069974192 +0100
Modifica : 2026-12-04 15:58:33.158593364 +0100
Cambio   : 2026-12-04 15:58:33.158593364 +0100
Creazione: 2026-10-22 09:34:22.794665123 +0200
```


2. Si crei un file nuovo di contenuto nullo.
   Leggendo la pagina manuale del comando relativo, si individui un modo per impostare i timestamp al 1/1/1970, ore 00:00.

Soluzione:
```bash
$ touch file
$ touch -t 197001010000 file
$ stat file
File: es2
  Dim.: 0         Blocchi: 0          Blocco di IO: 4096   file regolare vuoto
Device: fd00h/64768d Inode: 949218      Coll.: 1
Accesso: (0644/-rw-r--r--)  Uid: ( 1000/   viron)   Gid: ( 1000/   viron)
Contesto: unconfined_u:object_r:user_home_t:s0
Accesso  : 1970-01-01 00:00:00.000000000 +0100
Modifica : 1970-01-01 00:00:00.000000000 +0100
Cambio   : 2026-12-04 17:00:06.021220005 +0100
Creazione: 2026-12-04 16:58:43.881467776 +0100
```

3. Si crei la seguente gerarchia di directory: 3 directory annidati dir1>dir2>dir3
Soluzione:
```bash 
mkdir -p dir1/dir2/dir3
```

4. Esaminando la pagina di manuale del comando relativo, si individui un modo per forzare la cancellazione di file in maniera batch.

Soluzione:
```bash
rm -f file
```

5. Che cosa fa in più l’opzione -a di cp rispetto a --preserve=all?

Soluzione:
```sh
-a equivale a -dR --preserve=all
```
--preserve=all, copia integralmente in metadati del file sorgente;
-d ricrea tutti i collegamenti simbolici (e non li sostituisce con i file da essi puntanti)
-R discende ricorsivamente le directory

6. Leggendo la pagina di manuale del comando opportuno, si individui un modo per stampare un file “al contrario” (dall’ultima alla prima riga). Si applichi tale metodo per stampare il file mkfs.trace al contrario

Soluzione:
Uso del comando `tac`
```sh
tac mkfs.trace
```

7. Si visualizzino in formato lungo i cinque file più recenti nella directory attuale.

Soluzione:
6 perché all'inizio della pagina viene stampata una riga per indicare il totale dei file stampati.
```sh
ls -lt | head -n 6
```

9. Si produca un file contenente gli username e le shell da essi utilizzate.

Soluzioni:
```sh
cut -f1,7 -d: /etc/passwd > file.txt
```

10. Si ordini nel modo seguente il file /etc/passwd. 
    Ordinamento: numerico crescente. 
    Campo: GID.
Soluzione:
-n per ordinamento numerico
-t : per il separatore
-k per la colonna
```sh
sort -n -t : -k 4 /etc/passwd
```

11. Nell’ipotesi che un file di configurazione verifichi il pattern di shell \*.log, si individuino tutti i file di log nel sistema.
Soluzione:
```sh
find / -name "*.log"
```

12. Si individuino tutti i file HTML nel sistema.
Soluzione:
```sh
find / -name "*.html"

o

find / -regex "^.*\.html$"

# versione più generale:
find / -iregex "^.*|.html?$"
```

13. Si individuino tutti i file più grandi di 1MB presenti nell’intero sistema

Soluzione:
```sh
find /-size +1M
```

14. Si produca un elenco di tutti i file nel sistema con relativa dimensione. Si ordini l’elenco secondo la dimensione. Si estragga la “top ten” dei file più grandi.
Soluzione iniziale:
```sh
find / -type f -printf "%s\t%p\n" | sort -nr | head -n 10
```

Soluzione slide:
```sh
find / -printf "%p %s\n" | sort -nrk 2 | head -n 10
```

15. Si individuino tutti i file di estensione .trace o .strace e li si cancellino forzatamente.

Soluzione:
```sh
find / -type f -regex "^.*\.s?trace$" -exec rm -f {} \;
```

16. Si cerchi di individuare all’interno della directory /usr/include i numeri interi che rappresentano le chiamate di sistema.

Soluzione:
```sh
Non risolto
```

Soluzione slide:
```sh
grep -nRHi syscall /usr/include
```