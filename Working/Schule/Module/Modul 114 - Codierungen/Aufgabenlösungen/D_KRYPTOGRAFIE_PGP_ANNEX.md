#Codierung #Security
**Wie kann ich einen Public-Key verifizieren?**
Mithilfe eines digitalen Zertifikat lässt sich der Schlüssel von Bob zertifizieren. Das ist wie eine Person die am Server steht und garantiert, dass der Public Key von Bob auch wirklich der Public Key von Bob ist.

**Was versteht man unter Public Key Infrastruktur (PKI)?**
Die Public Key Infrastruktur besteht aus verschiedenen Dingern, die zum Schutze des Public Keys beitragen. "Mit Public Key Infrastruktur bezeichnet man in der Kryptografie ein System was digitale Zertifikate ausstellen, prüfen und vergeben kann.

**Was bedeutet Certification-Authority (CA) und was Trust-Center (TC)?**
Die Certification-Authority ist tatsächlich die Zertifizierungsstelle, wo die Zertifikate überprüft und die Personen weitergelassen werden. Währenddessen ist das Trust-Center eine Anlaufsstelle, wo Zertifikate ausgestellt werden.

**Wer hat das Zertifikat für die Bankwebseite www.ubs.com ausgestellt und wie lange ist es gültig?**
Das Zertifikat wurde von DigiCert inc. ausgestellt und ist noch bis zum 13. Dezember 2024 gültig.

**Wer hat das Zertifikat für die für die Schulwebseite www.tbz.ch ausgestellt und wie lange ist es gültig?**
Das Zertifikat ist von Let's Encrypt und bis zum 30. Juni gültig.

**Wer hat das Zertifikat für die für die Webseite www.example.ch ausgestellt und wie lange ist es gültig?**
Diese Webseite hat tatsächlich gar kein Zertifikat.

**Untersuchen sie speziell die OSI-Layer 2,3,4 und 7. Was stellen sie fest? Wo liegen die Unterschiede zwischen http und https?**
In http kann ich die OSI-Layer 5-7 ohne Probleme mitverfolgen und unverschlüsselt anzeigen lassen. In Https ist dies nicht möglich.

**Zusatzfrage: Kann man mit Wireshark bei einer https-Verbindung trotzdem herausfinden, welche Webseite besucht wurde?**
Ja kann man, da diese Namen nicht verschlüsselt werden.

**Öffnen sie die beiden folgen Webseiten und achten sie auf die Unterschiede in der Webadresszeile. Was stellen sie bezüglich Protokoll und Zertifikat fest?**
Let's Encrypt entschlüsselt echt nicht viel und sehr stark und ist dazu auch noch kostenlos erwerbbar. SwissSign im Gegenzug dazu, ist sehr seriös und achtet sehr gut auf Security und wird deswegen auch von Banken genutzt.

**Wenn sie sich mit Zertifikaten befassen, fallen ihnen früher oder später folgende Anbieter bzw. Webseiten auf:**
http://www.cacert.org
https://letsencrypt.org/de

**Was genau wird hier zu welchen Konditionen angeboten?**
Cacert ist seröser, kostet dafür und Lets Encrypt ist kostenlos und anscheinend auch open Source? Auf der Liste steht ausserdem dass es automatisch erneuert.

**Folgende TLS Zertifikatsarten werden unterschieden:**
**Domain Validated, Organization Validated und Extended Validation.**

**Sie mögen einen Webshop betreiben, wo mit der Kreitkarte bezahlt werden kann. Welcher Zertifikatstyp ist der richtige?**
Extended Validation würde ich empfehlen, da mit Kreditkarten bezahlt werden kann und sehr gute Validation benötigt werden sollte.

**Was ist der Unterschied zwischen OpgenPGP und X.509?**
Die OpenPGP Schlüssel werden allem Anschein nach einfach nicht wirklich seriös Zertifiziert. Bei X.509 wird der Public Key an eine CA Zertifikationsstelle gebracht, bevor er zum Client rüberswitched damit sichergestellt werden kann, dass der Public Key der selbe ist und auch 100%ig der vom richtigen Server kommt.

**Erklären sie den Aufruf einer sicheren Webseite. (HTTPS) Wie ist der Ablauf beim Protokoll TLS? Wo genau kommen die Zertifikate ins Spiel?**
Also zuallererst wird der Webserver sich mit der Zertifizierungsstelle auseinandersetzen. Dieser bekommt dann das Zertifikat auf den Public Key und gibt den dann daraufhin auf eine kommende SSL-Request dem Client. Der Client schaut sich das mit der Zertifizierungsstelle nochmals an und überprüft ob der Schlüssel wirklich Zertifiziert ist und falls die Antwort ja ist, dann geht es weiter und die Daten werden normal ausgetauscht.

**Was bedeutet S/MIME?**
S-MIME ist eine E-Mail Verschlüsselung, die sicherstellt, dass kein middleman sich einschalten kann und zb sogar Emailadressen lesen kann. Diese Verschlüsselung funktioniert per Hybrid Verschlüsselung. Es erfordert ausserdem X.509-basierte Zertifikat für den Betrieb.

**Aus gesetzlichen Gründen sind sie verpflichtet, den gesamten geschäftlichen EMail-Verkehr zu archivieren, auch den verschlüsselten. Was ist das Problem dabei und wie könnte man dies lösen?**
Wenn zu einem späteren Zeitpunkt die Email immer noch verschlüsselt ist und der Key dazu über Zeit verschwindet, dann kann man die Email tatsächlich nicht mehr lesen. Um dieses Problem zu lösen kann man theoretisch die Emails entschlüsseln und daraufhin mit dem Admin nochmals neu entschlüsseln, da dieser eher langfristig besteht.