-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: ym1.bim229
-- Generation Time: Jan 14, 2026 at 10:09 AM
-- Server version: 10.11.6-MariaDB-0+deb12u1
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `030723029`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`030723029`@`%` PROCEDURE `SPMuayeneSonrasiRecete` (IN `MuayeneID` INT, IN `IlacAdi` VARCHAR(99))   BEGIN 
     INSERT INTO TBLTedaviler (
          muayene_id,
          ilac_adi
     )
     VALUES (
         MuayeneID,
         IlacAdi
     );
END$$

CREATE DEFINER=`030723029`@`%` PROCEDURE `SPTransaction` (IN `StokID` INT, IN `KullanilanMiktar` INT)   BEGIN 
      START TRANSACTION;
      UPDATE TBLTibbiStok -- kullanılan miktar verimi tibbi stok tablosundan çekicem
      SET miktar= miktar - KullanilanMiktar
      WHERE stok_id = StokID;
      
   COMMIT;
END$$

--
-- Functions
--
CREATE DEFINER=`030723029`@`%` FUNCTION `FNHayvanYasiInsanYasi` (`HayvanYasi` INT) RETURNS INT(11) DETERMINISTIC BEGIN 
-- 1 HAYVAN YILI = 7 İNSAN YILI İMİŞ, BU BİLGİYE GÖRE HAYVAN YAŞINI 7 İLE ÇARPAN BİR FONKSİYON YAZDIM.
-- AYNI ZAMANDA RETURN YAPTIM DEĞER GERİ DÖNSÜN DİYE.

   RETURN HayvanYasi * 7;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `TBLAsılar`
--

CREATE TABLE `TBLAsılar` (
  `asi_id` int(11) NOT NULL,
  `hayvan_id` int(11) DEFAULT NULL,
  `asi_adi` varchar(45) DEFAULT NULL,
  `asi_tarihi` date DEFAULT NULL,
  `sonraki_asi_tarihi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `TBLHayvanlar`
--

CREATE TABLE `TBLHayvanlar` (
  `hayvan_id` int(11) NOT NULL,
  `sahip_id` int(11) DEFAULT NULL,
  `ad` varchar(40) DEFAULT NULL,
  `tur` varchar(25) DEFAULT NULL,
  `dogum_tarihi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `TBLMuayeneler`
--

CREATE TABLE `TBLMuayeneler` (
  `muayene_id` int(11) NOT NULL,
  `hayvan_id` int(11) DEFAULT NULL,
  `muayene_tarihi` date DEFAULT NULL,
  `aciklama` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `TBLRandevular`
--

CREATE TABLE `TBLRandevular` (
  `randevu_id` int(11) NOT NULL,
  `hayvan_id` int(11) DEFAULT NULL,
  `randevu_tarihi` datetime DEFAULT NULL,
  `durum` varchar(18) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Triggers `TBLRandevular`
--
DELIMITER $$
CREATE TRIGGER `TRGRandevuIptal` BEFORE UPDATE ON `TBLRandevular` FOR EACH ROW BEGIN 
-- RANDEVU SAATİ GEÇMİŞ VE GELİNMEMİŞSE O RANDEVUYU İPTAL KONUMUNA DÜŞÜRÜR.
IF NEW.randevu_tarihi < NOW()
AND ESKI.gelindi_mi = 0
AND ESKI.durum = 'Beklenıyor' THEN 
SET NEW.durum ='Iptal';
END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `TBLSahipler`
--

CREATE TABLE `TBLSahipler` (
  `sahip_id` int(11) NOT NULL,
  `ad` varchar(50) NOT NULL,
  `soyad` varchar(48) NOT NULL,
  `telefon` varchar(12) DEFAULT NULL,
  `email` varchar(90) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `TBLTedaviler`
--

CREATE TABLE `TBLTedaviler` (
  `tedavi_id` int(11) NOT NULL,
  `muayene_id` int(11) DEFAULT NULL,
  `ilac_adi` varchar(99) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `TBLTibbiStok`
--

CREATE TABLE `TBLTibbiStok` (
  `stok_id` int(11) NOT NULL,
  `urun_adi` varchar(99) DEFAULT NULL,
  `adet` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `VWAsıZamaniGelenHayvanlar`
-- (See below for the actual view)
--
CREATE TABLE `VWAsıZamaniGelenHayvanlar` (
`Hayvan Adı` varchar(40)
,`Sahip Adı` varchar(50)
,`Sahip Soyadı` varchar(48)
,`Telefon` varchar(12)
,`Aşı Tarihi` date
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `TBLAsılar`
--
ALTER TABLE `TBLAsılar`
  ADD PRIMARY KEY (`asi_id`),
  ADD KEY `hayvan_id` (`hayvan_id`);

--
-- Indexes for table `TBLHayvanlar`
--
ALTER TABLE `TBLHayvanlar`
  ADD PRIMARY KEY (`hayvan_id`),
  ADD KEY `sahip_id` (`sahip_id`);

--
-- Indexes for table `TBLMuayeneler`
--
ALTER TABLE `TBLMuayeneler`
  ADD PRIMARY KEY (`muayene_id`),
  ADD KEY `hayvan_id` (`hayvan_id`);

--
-- Indexes for table `TBLRandevular`
--
ALTER TABLE `TBLRandevular`
  ADD PRIMARY KEY (`randevu_id`),
  ADD KEY `hayvan_id` (`hayvan_id`);

--
-- Indexes for table `TBLSahipler`
--
ALTER TABLE `TBLSahipler`
  ADD PRIMARY KEY (`sahip_id`);

--
-- Indexes for table `TBLTedaviler`
--
ALTER TABLE `TBLTedaviler`
  ADD PRIMARY KEY (`tedavi_id`),
  ADD KEY `muayene_id` (`muayene_id`);

--
-- Indexes for table `TBLTibbiStok`
--
ALTER TABLE `TBLTibbiStok`
  ADD PRIMARY KEY (`stok_id`);

-- --------------------------------------------------------

--
-- Structure for view `VWAsıZamaniGelenHayvanlar`
--
DROP TABLE IF EXISTS `VWAsıZamaniGelenHayvanlar`;

CREATE ALGORITHM=UNDEFINED DEFINER=`030723029`@`%` SQL SECURITY DEFINER VIEW `VWAsıZamaniGelenHayvanlar`  AS SELECT `h`.`ad` AS `Hayvan Adı`, `s`.`ad` AS `Sahip Adı`, `s`.`soyad` AS `Sahip Soyadı`, `s`.`telefon` AS `Telefon`, `a`.`sonraki_asi_tarihi` AS `Aşı Tarihi` FROM ((`TBLHayvanlar` `h` join `TBLSahipler` `s` on(`h`.`sahip_id` = `s`.`sahip_id`)) join `TBLAsılar` `a` on(`h`.`hayvan_id` = `a`.`hayvan_id`)) WHERE `a`.`sonraki_asi_tarihi` <= curdate() ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `TBLAsılar`
--
ALTER TABLE `TBLAsılar`
  ADD CONSTRAINT `TBLAsılar_ibfk_1` FOREIGN KEY (`hayvan_id`) REFERENCES `TBLHayvanlar` (`hayvan_id`);

--
-- Constraints for table `TBLHayvanlar`
--
ALTER TABLE `TBLHayvanlar`
  ADD CONSTRAINT `TBLHayvanlar_ibfk_1` FOREIGN KEY (`sahip_id`) REFERENCES `TBLSahipler` (`sahip_id`);

--
-- Constraints for table `TBLMuayeneler`
--
ALTER TABLE `TBLMuayeneler`
  ADD CONSTRAINT `TBLMuayeneler_ibfk_1` FOREIGN KEY (`hayvan_id`) REFERENCES `TBLHayvanlar` (`hayvan_id`);

--
-- Constraints for table `TBLRandevular`
--
ALTER TABLE `TBLRandevular`
  ADD CONSTRAINT `TBLRandevular_ibfk_1` FOREIGN KEY (`hayvan_id`) REFERENCES `TBLHayvanlar` (`hayvan_id`);

--
-- Constraints for table `TBLTedaviler`
--
ALTER TABLE `TBLTedaviler`
  ADD CONSTRAINT `TBLTedaviler_ibfk_1` FOREIGN KEY (`muayene_id`) REFERENCES `TBLMuayeneler` (`muayene_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
