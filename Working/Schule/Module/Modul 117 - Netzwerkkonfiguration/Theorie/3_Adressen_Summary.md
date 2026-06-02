#Netzwerktechnik 
MAC-Adresse: Physische (unveränderbare Adresse)  
48 Bit = Anz. Adresse?  
2^48 = 281’474’976’710’656  
24Bit VendoreCode, 24Bit s/n  
==========================================  
IPv4-Adresse:  
32 Bit = Anz. Adressen?  
2^32 = 4’294’967’296 Erdbevölkerung: 8.037 Mia  
Anz. Geräte mit IP pro Person? Meist mehrere!  
Darum: IPs sind sehr knapp! IP-Adresse  
-------- = 8 Bit = 0..255 (1 Oktett von 4) -------- . -------- . -------- . -------- SM-Adresse (SM=Subnetzmaske) Ebenfalls 32 Bit wie IP-Adresse -------- . -------- . -------- . --------  
11111111 . 11111111 . 00000000 . 00000000 /16  
   255   .    255   .     0    .      0 Ist 255.248.255.0 eine gültige SM? Nein!  
SM: Reihe von binären 1 die (nur einmal !) in binäre 0 wechselt:11111111.11111111.11111111.00000000 Definition Netzwerkadresse: Alle Hostbits sind 0  
Definition Broadcastadresse: Alle Hostbits sind 1  
==================================  
Bsp1: IP: 192.168.23.46   SM: 255.255.255.0  
Netz-ID: 192.168.23  
Host-ID: 46  
Netzwerkadresse: 192.168.23.0  
Broadcastadresse: 192.168.23.255 Anz. Hosts im Subnetz: 256-2 = 254  
2^8 Adresse= 256 , 0..255  
=====================================  
Bsp2: IP 172.14.23.45  SM 255.255.0.0  
NetzID: 172.14  
Host-ID: 23.45  
Netzwerkadresse: 172.14.0.0  
Broadcastadresse: 172.14.255.255  
Anz. IPs: 16Bit 2^16=65536 IP's  
Anz Hosts im Netz: Abzüglich Netzwerkadresse+Broadcastadresse: 65534(Eigentlich sogar noch abzüglich Routeradresse)  
========================================  
Begriff in WIN: Standardgateway gemeint ist der  
Router, der aus dem Subnetz führt. Hinweis: DHCP und DNS sind Thema in Modul123