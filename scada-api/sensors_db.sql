-- --------------------------------------------------------
-- Сервер:                       127.0.0.1
-- Версія сервера:               8.4.3 - MySQL Community Server - GPL
-- ОС сервера:                   Win64
-- HeidiSQL Версія:              12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for таблиця sensors_db.category
CREATE TABLE IF NOT EXISTS `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(30) NOT NULL,
  `title` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_64C19C177153098` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table sensors_db.category: ~2 rows (приблизно)
INSERT INTO `category` (`id`, `code`, `title`) VALUES
	(1, '01', 'Temperature'),
	(2, '02', 'Pressure'),
	(3, '03', 'Flow');

-- Dumping structure for таблиця sensors_db.device
CREATE TABLE IF NOT EXISTS `device` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `protocol` varchar(50) NOT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `category_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_92FB68E12469DE2` (`category_id`),
  CONSTRAINT `FK_92FB68E12469DE2` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table sensors_db.device: ~2 rows (приблизно)
INSERT INTO `device` (`id`, `name`, `protocol`, `unit`, `category_id`) VALUES
	(1, 'Pt100 Sensor', 'Modbus TCP', '°C', 1),
	(2, 'Danfoss MBS 3000', '4-20mA', 'бар', 2),
	(3, 'ТХА-У-1-4-К', '4-20mA', '°C', 1),
	(4, 'Siemens SITRANS TF', 'HART', '°C', 1),
	(5, 'Rosemount 3051CD', 'Modbus RTU', 'кПа', 2),
	(6, 'Endress+Hauser Promag', 'Modbus TCP', 'м³/год', 3),
	(7, 'Yokogawa ADMAG', '4-20mA', 'т/год', 3);

-- Dumping structure for таблиця sensors_db.doctrine_migration_versions
CREATE TABLE IF NOT EXISTS `doctrine_migration_versions` (
  `version` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int DEFAULT NULL,
  PRIMARY KEY (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table sensors_db.doctrine_migration_versions: ~2 rows (приблизно)
INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
	('DoctrineMigrations\\Version20261120180453', '2026-11-20 18:05:23', 43),
	('DoctrineMigrations\\Version20261120181417', '2026-11-20 18:14:28', 179),
	('DoctrineMigrations\\Version20261121110254', '2026-11-21 11:03:13', 69);

-- Dumping structure for таблиця sensors_db.messenger_messages
CREATE TABLE IF NOT EXISTS `messenger_messages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `headers` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue_name` varchar(190) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `available_at` datetime NOT NULL,
  `delivered_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_75EA56E0FB7336F0E3BD61CE16BA31DBBF396750` (`queue_name`,`available_at`,`delivered_at`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table sensors_db.messenger_messages: ~0 rows (приблизно)

-- Dumping structure for таблиця sensors_db.user
CREATE TABLE IF NOT EXISTS `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(180) NOT NULL,
  `roles` json NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_IDENTIFIER_EMAIL` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table sensors_db.user: ~0 rows (приблизно)
INSERT INTO `user` (`id`, `email`, `roles`, `password`) VALUES
	(1, 'admin@scada.local', '["ROLE_ADMIN"]', '$2y$13$iKuD64sl/SUMb3cO/J4/nOR3iLyyu90i4VlwvDV0chPwkzsqezJ36');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
