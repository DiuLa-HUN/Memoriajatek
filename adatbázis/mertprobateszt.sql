-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: mysql.omega:3306
-- Létrehozás ideje: 2025. Sze 06. 09:21
-- Kiszolgáló verziója: 5.7.42-log
-- PHP verzió: 7.2.34-55+0~20250707.109+debian12~1.gbp140deb

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `mertprobateszt`
--
CREATE DATABASE IF NOT EXISTS `mertprobateszt` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `mertprobateszt`;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `Felhasznalok`
--

DROP TABLE IF EXISTS `Felhasznalok`;
CREATE TABLE `Felhasznalok` (
  `ID` int(11) NOT NULL,
  `Felhasznalonev` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Jelszo` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- A tábla adatainak kiíratása `Felhasznalok`
--

INSERT INTO `Felhasznalok` (`ID`, `Felhasznalonev`, `Email`, `Jelszo`) VALUES
(4, 'tesztfelh1', 'teszt@teszt.hu', '$2y$10$T5ufjobH56STLVsAP98ysO/GGBjNtXwnroxXcLEIGqa57aFDgAjqO'),
(5, 'tesztfelh2', 'teszt2@teszt.hu', '$2y$10$9GFCD0JmTOWXU5E3xJACCuCz3tCZhGMSOuZH3sH6ROdHD96Fhw6dO'),
(6, 'tesztfelh3', 'teszt3@teszt.hu', '$2y$10$irqbe7jAbRP8YI8pKD0PA.54msZ5.3ygawS6cHFs/b140bxsazbrm'),
(8, 'Kolompár Artúr', 'kolomparartur@gmail.com', '$2y$10$PLCQOPcSPDa9mRSB0JHdEODjog8emk1.eH70Lb4PxaM1izzaY4Z0G'),
(9, 'Próba János', 'probajanos@gmai.com', '$2y$10$stbiVcRMw9UvKv7iCivobuzyM2Px0XXh8dF1zJ1ozjTHxnu9ArjDq'),
(10, 'Próba János2', 'probajanos@gmail.com', '$2y$10$S.0ERBu2wxW5KodjkIX1AO1IRj5l5gJTr2UVDXXHBkoNEAFyc6Nrm'),
(11, 'Foglalt Ferenc', 'foglalt@gmail.com', '$2y$10$aWBsVM1jRkSLR1kZmov2SOkFoO170iSZhqCRZRFg2/gowfU5Kwt/O'),
(12, 'Próba Péter', 'valami@valami.hu', '$2y$10$J6j0GhGU.OIb1l07qLO5nuBEgB6ioVD5n7jTQQRJI9feZVWS86MIi'),
(13, 'liszto', 'liszto88@gmail.com', '$2y$10$3sMvQ/RigkdCsCNgsOap7e3RTSCbTkGT7mw3q6sMoIvltdK8ekBx.'),
(14, 'Richardka', 'teszt@teszt.com', '$2y$10$yoxLHk4K9e5sjxPZdVt0VuO.0LZlUFO8Q23E6KWEgb3yBc7gsGVVe'),
(15, 'MF', 'molnar.ferenc@classroom.oktav.hu', '$2y$10$yhymMfxKYXzgFHBiIo09zOeqcicjO1837vZOj9MII7RmsHWvAhT.u');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `Gyermekek`
--

DROP TABLE IF EXISTS `Gyermekek`;
CREATE TABLE `Gyermekek` (
  `ID` int(11) NOT NULL,
  `Nev` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- A tábla adatainak kiíratása `Gyermekek`
--

INSERT INTO `Gyermekek` (`ID`, `Nev`) VALUES
(4, 'Tesztgyermek1'),
(4, 'Tesztgyermek2'),
(5, 'Tesztgyermek1'),
(4, 'Andriska'),
(5, 'Juliska'),
(6, 'Béla'),
(6, 'Gizi'),
(8, 'Kolompár Antika'),
(14, 'Richardka son'),
(8, 'Kolompár Winnetou');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `Pontok`
--

DROP TABLE IF EXISTS `Pontok`;
CREATE TABLE `Pontok` (
  `ID` int(11) NOT NULL,
  `Pontoknev` varchar(200) NOT NULL,
  `Pontok` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- A tábla adatainak kiíratása `Pontok`
--

INSERT INTO `Pontok` (`ID`, `Pontoknev`, `Pontok`) VALUES
(4, 'tesztfelh1', 7),
(4, 'Tesztgyermek1', 0),
(4, 'Tesztgyermek2', 0),
(5, 'tesztfelh2', 0),
(5, 'Tesztgyermek1', 0),
(4, 'Andriska', 3),
(5, 'Juliska', 0),
(6, 'tesztfelh3', 0),
(6, 'Béla', 0),
(6, 'Gizi', 0),
(7, '', 0),
(8, 'Kolompár Artúr', 36),
(8, 'Kolompár Antika', 1),
(9, 'Próba János', 16),
(10, 'Próba János2', 0),
(11, 'Foglalt Ferenc', 1),
(12, 'Próba Péter', 0),
(13, 'liszto', 2),
(14, 'Richardka', 1),
(14, 'Richardka son', 0),
(15, 'MF', 1),
(8, 'Kolompár Winnetou', 0);

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `Felhasznalok`
--
ALTER TABLE `Felhasznalok`
  ADD PRIMARY KEY (`ID`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `Felhasznalok`
--
ALTER TABLE `Felhasznalok`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
