-- --------------------------------------------------------
-- Database: rete_ferroviaria
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE IF NOT EXISTS `rete_ferroviaria` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `rete_ferroviaria`;

-- Drop tables se già esistono
DROP TABLE IF EXISTS `tratta`;
DROP TABLE IF EXISTS `stazione`;

-- Creazione tabella stazione
CREATE TABLE IF NOT EXISTS `stazione` (
  `id` int(6) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `localita` varchar(100) NOT NULL,
  `altitudine` int(5) NOT NULL,
  `binari` int(4) NOT NULL,
  `attiva` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Inserimento stazioni
LOCK TABLES `stazione` WRITE;
/*!40000 ALTER TABLE `stazione` DISABLE KEYS */;
INSERT INTO `stazione` (`id`, `nome`, `localita`, `altitudine`, `binari`, `attiva`) VALUES

(1, 'Albaverde', 'Piana Azzurra', 650, 4, 1),
(2, 'Brinaldo', 'Piana Azzurra', 340, 3, 1),
(3, 'Calvera', 'Piana Azzurra', 240, 8, 1),
(4, 'Dorvalle', 'Piana Azzurra', 740, 10, 1),
(5, 'Eltrano', 'Piana Azzurra', 720, 4, 1),
(6, 'Fiorlago', 'Costa Dorata', 300, 2, 1),
(7, 'Garbena', 'Costa Dorata', 730, 9, 1),
(8, 'Helmora', 'Costa Dorata', 240, 9, 1),
(9, 'Iselvano', 'Costa Dorata', 20, 9, 1),
(10, 'Jorgato', 'Costa Dorata', 790, 4, 1),
(11, 'Kalmora', 'Altopiano Verde', 680, 10, 1),
(12, 'Lorvento', 'Altopiano Verde', 460, 5, 1),
(13, 'Marvella', 'Altopiano Verde', 700, 5, 1),
(14, 'Nerbasco', 'Altopiano Verde', 390, 8, 1),
(15, 'Orvelda', 'Altopiano Verde', 20, 6, 1),
(16, 'Pradonero', 'Valle Nebbiosa', 510, 7, 1),
(17, 'Quarenza', 'Valle Nebbiosa', 500, 7, 1),
(18, 'Rovendo', 'Valle Nebbiosa', 360, 12, 1),
(19, 'Selvamora', 'Valle Nebbiosa', 490, 9, 1),
(20, 'Tarvese', 'Valle Nebbiosa', 780, 12, 1),
(21, 'Umbrera', 'Colline del Sole', 160, 10, 1),
(22, 'Valdoria', 'Colline del Sole', 740, 10, 1),
(23, 'Welmara', 'Colline del Sole', 90, 6, 1),
(24, 'Zandora', 'Colline del Sole', 580, 5, 1),
(25, 'Altamora', 'Colline del Sole', 70, 4, 1),
(26, 'Borgoscuro', 'Riviera Bruna', 70, 6, 1),
(27, 'Cervalto', 'Riviera Bruna', 470, 6, 1),
(28, 'Dolceriva', 'Riviera Bruna', 80, 7, 1),
(29, 'Erbavento', 'Riviera Bruna', 770, 12, 1),
(30, 'Fenarda', 'Riviera Bruna', 850, 11, 1),
(31, 'Glaciana', 'Monti Rossi', 30, 11, 1),
(32, 'Isolabruna', 'Monti Rossi', 600, 6, 1),
(33, 'Lagonera', 'Monti Rossi', 750, 7, 1),
(34, 'Montevetro', 'Monti Rossi', 710, 4, 1),
(35, 'Nuvolara', 'Monti Rossi', 620, 4, 1),
(36, 'Olmarino', 'Pianura Ovest', 830, 4, 1),
(37, 'Pietrasole', 'Pianura Ovest', 700, 12, 1),
(38, 'Rivadoro', 'Pianura Ovest', 330, 4, 1),
(39, 'Sassoverde', 'Pianura Ovest', 380, 2, 1),
(40, 'Torrefosca', 'Pianura Ovest', 870, 3, 1),
(41, 'Vallecupa', 'Val Serena', 400, 8, 1),
(42, 'Zaffirana', 'Val Serena', 750, 3, 1),
(43, 'Campoalto', 'Val Serena', 680, 3, 1),
(44, 'Foscavalle', 'Val Serena', 500, 4, 1),
(45, 'Gelsomora', 'Val Serena', 320, 4, 1),
(46, 'Lupinara', 'Lago Grande', 520, 6, 1),
(47, 'Mandorlo', 'Lago Grande', 40, 10, 1),
(48, 'Noceverde', 'Lago Grande', 860, 7, 1),
(49, 'Pescalba', 'Lago Grande', 880, 10, 1),
(50, 'Ruscaldo', 'Lago Grande', 850, 12, 1);

/*!40000 ALTER TABLE `stazione` ENABLE KEYS */;
UNLOCK TABLES;

-- Creazione tabella tratta
CREATE TABLE IF NOT EXISTS `tratta` (
  `id` int(6) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `id_stazione1` int(6) NOT NULL,
  `id_stazione2` int(6) NOT NULL,
  `distanza` decimal(5,2) NOT NULL,
  `tipo` enum('locale','regionale','rapida') NOT NULL,
  `durata` time NOT NULL,
  `anno` int(4) NOT NULL,
  KEY `id_stazione1` (`id_stazione1`),
  KEY `id_stazione2` (`id_stazione2`),
  CONSTRAINT `FK_tratta_stazione1` FOREIGN KEY (`id_stazione1`) REFERENCES `stazione` (`id`),
  CONSTRAINT `FK_tratta_stazione2` FOREIGN KEY (`id_stazione2`) REFERENCES `stazione` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Inserimento tratte
LOCK TABLES `tratta` WRITE;
/*!40000 ALTER TABLE `tratta` DISABLE KEYS */;
INSERT INTO `tratta` (`id_stazione1`, `id_stazione2`, `distanza`, `tipo`, `durata`, `anno`) VALUES

(1,2,60.00,'regionale','00:51:00',1955),
(1,3,25.00,'locale','00:35:00',1958),
(2,4,89.00,'regionale','01:13:00',1960),
(2,5,83.00,'regionale','01:11:00',1963),
(3,6,39.00,'locale','00:56:00',1965),
(3,7,62.00,'rapida','00:30:00',1966),
(4,8,17.00,'locale','00:27:00',1968),
(5,9,38.00,'regionale','00:33:00',1969),
(6,10,50.00,'rapida','00:24:00',1970),
(7,11,14.00,'locale','00:22:00',1972),
(8,12,44.00,'regionale','00:35:00',1973),
(9,13,88.00,'rapida','00:41:00',1975),
(10,14,69.00,'regionale','00:57:00',1977),
(11,15,69.00,'rapida','00:35:00',1978),
(12,16,38.00,'rapida','00:18:00',1980),
(13,17,89.00,'rapida','00:43:00',1982),
(14,18,21.00,'locale','00:28:00',1985),
(15,19,68.00,'regionale','00:58:00',1987),
(16,20,68.00,'regionale','00:58:00',1989),
(17,21,23.00,'locale','00:31:00',1990),
(18,22,41.00,'regionale','00:33:00',1992),
(19,23,70.00,'rapida','00:35:00',1994),
(20,24,48.00,'regionale','00:43:00',1997),
(21,25,18.00,'locale','00:28:00',1999),
(22,26,32.00,'regionale','00:29:00',2000),
(23,27,40.00,'regionale','00:34:00',2002),
(24,28,13.00,'locale','00:17:00',2003),
(25,29,75.00,'rapida','00:38:00',2005),
(26,30,52.00,'regionale','00:46:00',2006),
(27,31,29.00,'regionale','00:27:00',2008),
(28,32,10.00,'locale','00:14:00',2009),
(29,33,81.00,'rapida','00:40:00',2010),
(30,34,16.00,'locale','00:23:00',2011),
(31,35,30.00,'regionale','00:28:00',2012),
(32,36,8.00,'locale','00:16:00',2013),
(33,37,81.00,'regionale','01:08:00',2014),
(34,38,28.00,'rapida','00:16:00',2015),
(35,39,38.00,'locale','00:55:00',2016),
(36,40,14.00,'regionale','00:14:00',2017),
(37,41,19.00,'locale','00:25:00',2018),
(38,42,70.00,'regionale','00:56:00',2019),
(39,43,62.00,'regionale','00:50:00',2020),
(40,44,84.00,'rapida','00:41:00',2020),
(41,45,71.00,'rapida','00:33:00',2021),
(42,46,56.00,'regionale','00:50:00',2021),
(43,47,46.00,'regionale','00:38:00',2022),
(44,48,9.00,'locale','00:12:00',2022),
(45,49,66.00,'regionale','00:55:00',2023),
(46,50,36.00,'locale','00:48:00',2023),
(1,10,44.00,'locale','01:04:00',1952),
(2,11,71.00,'regionale','01:02:00',1956),
(3,12,81.00,'rapida','00:35:00',1959),
(4,13,59.00,'regionale','00:51:00',1961),
(5,14,35.00,'regionale','00:31:00',1964),
(6,15,67.00,'regionale','00:54:00',1967),
(7,16,44.00,'regionale','00:37:00',1971),
(8,17,67.00,'rapida','00:33:00',1974),
(9,18,46.00,'regionale','00:42:00',1976),
(10,19,15.00,'locale','00:20:00',1979),
(11,20,52.00,'locale','01:12:00',1981),
(12,21,77.00,'rapida','00:37:00',1983),
(13,22,72.00,'rapida','00:31:00',1984),
(14,23,55.00,'rapida','00:28:00',1986),
(15,24,11.00,'regionale','00:10:00',1988),
(16,25,79.00,'rapida','00:38:00',1991),
(17,26,29.00,'rapida','00:16:00',1993),
(18,27,57.00,'regionale','00:46:00',1995),
(19,28,73.00,'rapida','00:35:00',1996),
(20,29,34.00,'locale','00:48:00',1998),
(21,30,62.00,'rapida','00:29:00',2001),
(22,31,40.00,'regionale','00:35:00',2004),
(23,32,32.00,'locale','00:47:00',2007),
(24,33,47.00,'locale','01:07:00',2010),
(25,34,47.00,'locale','01:07:00',2012),
(26,35,54.00,'regionale','00:45:00',2013),
(27,36,84.00,'regionale','01:12:00',2014),
(28,37,58.00,'regionale','00:48:00',2015),
(29,38,16.00,'locale','00:21:00',2016),
(30,39,80.00,'regionale','01:10:00',2017),
(31,40,82.00,'rapida','00:41:00',2018),
(32,41,30.00,'locale','00:45:00',2019),
(33,42,70.00,'regionale','00:58:00',2020),
(34,43,53.00,'rapida','00:28:00',2021),
(35,44,67.00,'regionale','01:00:00',2022),
(36,45,78.00,'regionale','01:02:00',2023),
(37,46,48.00,'locale','01:06:00',2024),
(38,47,44.00,'rapida','00:19:00',2024),
(39,48,31.00,'rapida','00:16:00',2019),
(40,49,58.00,'rapida','00:27:00',2018),
(41,50,52.00,'regionale','00:47:00',2017),
(50,1,18.00,'regionale','00:19:00',2016),
(5,6,56.00,'rapida','00:26:00',1950),
(7,8,11.00,'locale','00:18:00',1951),
(15,16,48.00,'locale','01:10:00',1962),
(26,27,63.00,'rapida','00:28:00',1970),
(33,34,26.00,'regionale','00:27:00',1975),
(42,43,71.00,'regionale','00:59:00',1980),
(2,3,77.00,'regionale','01:02:00',1982),
(18,19,37.00,'regionale','00:30:00',1984),
(8,9,36.00,'regionale','00:33:00',1989),
(14,15,57.00,'rapida','00:30:00',1992),
(24,25,56.00,'rapida','00:28:00',1995),
(34,35,38.00,'regionale','00:36:00',1999),
(44,45,67.00,'regionale','00:58:00',2002),
(11,12,40.00,'regionale','00:38:00',2005),
(19,20,28.00,'regionale','00:24:00',2008),
(28,29,66.00,'regionale','00:58:00',2011),
(36,37,75.00,'regionale','01:04:00',2013),
(46,47,61.00,'regionale','00:55:00',2015),
(3,4,37.00,'regionale','00:33:00',2016),
(12,13,41.00,'regionale','00:39:00',2017),
(21,22,45.00,'rapida','00:19:00',2018),
(30,31,53.00,'regionale','00:43:00',2019),
(38,39,49.00,'regionale','00:45:00',2020),
(47,48,87.00,'rapida','00:42:00',2021),
(9,10,71.00,'rapida','00:35:00',2022),
(16,17,27.00,'rapida','00:12:00',2023),
(27,28,50.00,'rapida','00:26:00',2024);

/*!40000 ALTER TABLE `tratta` ENABLE KEYS */;
UNLOCK TABLES;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
