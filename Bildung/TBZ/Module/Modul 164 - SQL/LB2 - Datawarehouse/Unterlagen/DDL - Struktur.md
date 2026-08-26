```sql
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Erstellungszeit: 12. Mai 2023 um 08:31
-- Server-Version: 10.4.28-MariaDB
-- PHP-Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Datenbank: `lb2_data_warehouse`
--

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `artikel`
--

CREATE TABLE `artikel` (
  `ID` int(11) NOT NULL,
  `Artikelname` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Stellvertreter-Struktur des Views `datawarehouseview`
-- (Siehe unten für die tatsächliche Ansicht)
--
CREATE TABLE `datawarehouseview` (
`filialen` varchar(45)
,`quartal` varchar(45)
,`artikelname` varchar(45)
,`umsatz` int(11)
,`gewinn` int(11)
);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `facts`
--

CREATE TABLE `facts` (
  `ID` int(11) NOT NULL,
  `Umsatz` int(11) DEFAULT NULL,
  `Gewinn` int(11) DEFAULT NULL,
  `Anzahl` int(11) DEFAULT NULL,
  `fk_Artikel` int(11) NOT NULL,
  `fk_Quartale` int(11) NOT NULL,
  `fk_Filiale` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `filiale`
--

CREATE TABLE `filiale` (
  `ID` int(11) NOT NULL,
  `Filialen` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `importe`
--

CREATE TABLE `importe` (
  `Filialen` varchar(45) DEFAULT NULL,
  `Quartal` varchar(45) DEFAULT NULL,
  `Artikel` varchar(45) DEFAULT NULL,
  `Anzahl` int(11) DEFAULT NULL,
  `Umsatz` float DEFAULT NULL,
  `Gewinn` float DEFAULT NULL,
  `ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `quartale`
--

CREATE TABLE `quartale` (
  `ID` int(11) NOT NULL,
  `Quartal` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Struktur des Views `datawarehouseview`
--
DROP TABLE IF EXISTS `datawarehouseview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `datawarehouseview`  AS SELECT `f`.`Filialen` AS `filialen`, `q`.`Quartal` AS `quartal`, `a`.`Artikelname` AS `artikelname`, `facts`.`Anzahl` AS `umsatz`, `facts`.`Gewinn` AS `gewinn` FROM (((`facts` join `artikel` `a` on(`facts`.`fk_Artikel` = `a`.`ID`)) join `quartale` `q` on(`facts`.`fk_Quartale` = `q`.`ID`)) join `filiale` `f` on(`facts`.`fk_Filiale` = `f`.`ID`)) ORDER BY `facts`.`ID` ASC ;

--
-- Indizes der exportierten Tabellen
--

--
-- Indizes für die Tabelle `artikel`
--
ALTER TABLE `artikel`
  ADD PRIMARY KEY (`ID`);

--
-- Indizes für die Tabelle `facts`
--
ALTER TABLE `facts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_Bestellung_Artikel1_idx` (`fk_Artikel`),
  ADD KEY `fk_Bestellung_Quartale1_idx` (`fk_Quartale`),
  ADD KEY `fk_Bestellung_Filiale1_idx` (`fk_Filiale`);

--
-- Indizes für die Tabelle `filiale`
--
ALTER TABLE `filiale`
  ADD PRIMARY KEY (`ID`);

--
-- Indizes für die Tabelle `importe`
--
ALTER TABLE `importe`
  ADD PRIMARY KEY (`ID`);

--
-- Indizes für die Tabelle `quartale`
--
ALTER TABLE `quartale`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT für exportierte Tabellen
--

--
-- AUTO_INCREMENT für Tabelle `artikel`
--
ALTER TABLE `artikel`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT für Tabelle `facts`
--
ALTER TABLE `facts`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT für Tabelle `filiale`
--
ALTER TABLE `filiale`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT für Tabelle `importe`
--
ALTER TABLE `importe`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT für Tabelle `quartale`
--
ALTER TABLE `quartale`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints der exportierten Tabellen
--

--
-- Constraints der Tabelle `facts`
--
ALTER TABLE `facts`
  ADD CONSTRAINT `fk_Bestellung_Artikel1` FOREIGN KEY (`fk_Artikel`) REFERENCES `artikel` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_Bestellung_Filiale1` FOREIGN KEY (`fk_Filiale`) REFERENCES `filiale` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_Bestellung_Quartale1` FOREIGN KEY (`fk_Quartale`) REFERENCES `quartale` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

```