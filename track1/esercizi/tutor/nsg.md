**NSG A:** VNet `10.0.0.0/16`, subnet `10.0.1.0/24`

**Esercizio 1.** Inbound da 203.0.113.77 , TCP 443.
```
Passa per la regola 1. 
Range /25: 128 indirizzi, host da .0 a .127  
Protocollo e porta sono giuste
```

**Esercizio 2.** Inbound da 203.0.113.130 , TCP 443.
```
Non passa per la regola 2. 
Range /24: 256 indirizzi, host da .0 a .255
Protocollo e porta sono any
```

**Esercizio 3.** Outbound verso 10.0.2.20 , TCP 25.
```
Passa per la regola 2.
```



**NSG B:** VNet 10.1.0.0/16 , subnet 10.1.2.0/24

**Esercizio 4.** Outbound verso 172.32.5.5 , TCP 443.
```
Non passa per regola 1.
```

**Esercizio 5.** Inbound da 192.0.2.100 , TCP 22.
```
Passa per la regola 1.
Range /26: 64 indirizzi, host da .64 a .127
Protocollo e porta sono corrette
```

**Esercizio 6.** Inbound da 192.0.2.127 , TCP 22.
```
Passa per la regola 1.
Protocollo e porta sono corrette 
```


**NSG C:** VNet 10.2.0.0/16 , subnet 10.2.5.0/24

**Esercizio 7.** Inbound da 10.2.5.32 , TCP 5432.
```
Non passa per la regola 2.
Range /16: 65536 indirizzi, host da .0.0 a .255.255
```

**Esercizio 8.** Inbound da 10.2.5.31 , TCP 5432.
```
Passa per la regola 1.
Range /28: 16 indirizzi, host da .16 a .31
```

**Esercizio 9.** Inbound da 10.2.5.15 , TCP 5432
```
Non passa per la regola 2.
```


**NSG D:** VNet 10.3.0.0/16 , subnet 10.3.8.0/24

**Esercizio 10.** Inbound da 10.3.31.200 , TCP 22.
```
Passa per regola 1.
Range /20: 4096 indirizzi, host da .16.0 a .31.255
```

**Esercizio 11.** Inbound da 10.3.32.5 , TCP 22.
```
Non passa per la regola 2.
```

**Esercizio 12.** Inbound da 10.3.15.250 , TCP 22.
```
Non passa per la regola 2.
```

**Esercizio 13.** Inbound da 10.3.24.9 , TCP 22.
```
Passa per la regola 1.
```


**NSG E:** VNet 10.4.0.0/16 , subnet 10.4.1.0/24

**Esercizio 14.** Inbound da 10.4.100.7 , TCP 8080.
```
Passa per la regola 1.
Range /18: 16384 indirizzi, host da .64.0 a .127.255
```

**Esercizio 15.** Inbound da 10.4.70.5 , TCP 80.
```
Passa per regola 3 (default)
```

**Esercizio 16.** Inbound da 203.0.113.50 , TCP 8080.
```
Non passa per la regola 2.
```