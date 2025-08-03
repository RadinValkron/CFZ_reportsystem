-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             9.5.0.5315
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


-- Dumping database structure for CFZ_servertest

ALTER TABLE `users` ADD COLUMN `CFZ_admin_xp` INT(255) DEFAULT "0";

-- Dumping structure for table CFZ_servertest.CFZ_report
CREATE TABLE IF NOT EXISTS `CFZ_report` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `sub` longtext DEFAULT NULL,
  `title` longtext DEFAULT NULL,
  `identifier` longtext DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `admin` longtext DEFAULT NULL,
  `chat` longtext DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table CFZ_servertest.CFZ_report: ~0 rows (approximately)
/*!40000 ALTER TABLE `CFZ_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `CFZ_report` ENABLE KEYS */;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
