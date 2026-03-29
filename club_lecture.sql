-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : dim. 29 mars 2026 à 22:15
-- Version du serveur : 8.4.7
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `club_lecture`
--

-- --------------------------------------------------------

--
-- Structure de la table `documents`
--

DROP TABLE IF EXISTS `documents`;
CREATE TABLE IF NOT EXISTS `documents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `book_id` int DEFAULT NULL,
  `filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filepath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uploaded_by` int DEFAULT NULL,
  `uploaded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `documents`
--

INSERT INTO `documents` (`id`, `book_id`, `filename`, `filepath`, `uploaded_by`, `uploaded_at`) VALUES
(1, 13, 'mis__rable.pdf', '../upload/mis__rable.pdf', 5, '2026-03-27 10:09:30'),
(3, 19, 'L___Odyss__e.pdf', '../upload/L___Odyss__e.pdf', 1, '2026-03-27 10:47:07'),
(4, 23, 'Le_Rouge_et_le_Noir_.pdf', '../upload/Le_Rouge_et_le_Noir__1.pdf', 1, '2026-03-28 12:26:07');

-- --------------------------------------------------------

--
-- Structure de la table `livre`
--

DROP TABLE IF EXISTS `livre`;
CREATE TABLE IF NOT EXISTS `livre` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auteur` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descrip` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cover_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `nbr_de_page` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `livre`
--

INSERT INTO `livre` (`id`, `titre`, `auteur`, `descrip`, `cover_path`, `created_at`, `nbr_de_page`) VALUES
(23, 'Le Rouge et le Noir', 'Stendhal', 'Julien Sorel, jeune homme ambitieux issu d’un milieu modeste, veut s’élever dans la société.\r\nIl devient précepteur chez M. de Rênal et vit une liaison secrète avec Mme de Rênal.\r\nPlus tard, il entre au séminaire puis travaille à Paris chez le marquis de La Mole.\r\nIl y séduit Mathilde de La Mole, mais ses ambitions et les intrigues sociales compliquent tout.\r\nAprès avoir tiré sur Mme de Rênal, Julien est jugé et condamné à mort.', '69c7b5b67e00f_Le_rouge_et_le_noir.jpg', '2026-03-28 11:04:22', 1),
(21, 'misérable', 'victor hugo', 'Les Misérables raconte la vie de Jean Valjean, ancien forçat condamné à dix‑neuf ans pour avoir volé un pain, qui cherche à se racheter après sa libération. Il est d’abord pourchassé par l’inspecteur Javert, incarnation de la loi sans pitié, tandis qu’il protège Fantine, ouvrière abandonnée et ruinée par la misère. Valjean sauve ensuite sa fille Cosette, élevée comme une pupille par les Thénardier, puis la mène vers une vie meilleure à Paris.\r\n\r\nPlus tard, Cosette tombe amoureuse du jeune révolutionnaire Marius, entraînant Valjean dans la tentative de soulèvement de 1832. À travers ces destins entrelacés, le roman dénonce la pauvreté, l’injustice sociale et la dureté de la loi, tout en mettant en avant la rédemption par la bonté et le sacrifice.', '69c7b3ff1a729_miserable.jpg', '2026-03-28 10:57:03', 100),
(19, 'l\'Odyssée', 'Homère', 'Après la Guerre de Troie, Ulysse met 10 ans à rentrer à Ithaque.\r\nIl affronte de nombreux dangers (cyclope, sirènes, dieux).\r\nPendant ce temps, Pénélope l’attend fidèlement.\r\nÀ son retour, il élimine les prétendants et retrouve sa famille.', '69c5b0f4ae981_l\'Odyssée.jpg', '2026-03-26 22:19:32', 350);

-- --------------------------------------------------------

--
-- Structure de la table `progress`
--

DROP TABLE IF EXISTS `progress`;
CREATE TABLE IF NOT EXISTS `progress` (
  `id` int NOT NULL AUTO_INCREMENT,
  `book_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `pourcentage` int DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `progress`
--

INSERT INTO `progress` (`id`, `book_id`, `user_id`, `pourcentage`, `updated_at`) VALUES
(85, 21, 1, 55, '2026-03-28 15:12:19'),
(84, 21, 4, 99, '2026-03-28 15:02:49'),
(83, 19, 1, 86, '2026-03-27 08:06:48'),
(82, 13, 4, 86, '2026-03-26 22:47:16'),
(81, 19, 4, 49, '2026-03-26 22:40:47'),
(80, 13, 1, 0, '2026-03-26 21:54:52'),
(79, 18, 1, 5, '2026-03-26 21:52:11');

-- --------------------------------------------------------

--
-- Structure de la table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
CREATE TABLE IF NOT EXISTS `reviews` (
  `id` int NOT NULL AUTO_INCREMENT,
  `book_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `note` int DEFAULT NULL,
  `commentaire` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `verify` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`book_id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `reviews`
--

INSERT INTO `reviews` (`id`, `book_id`, `user_id`, `note`, `commentaire`, `created_at`, `verify`) VALUES
(11, 13, 1, 4, 'bla', '2026-03-27 08:34:30', 0),
(18, 19, 1, 1, '1', '2026-03-28 14:47:24', 1),
(12, 18, 3, 3, 'blabla', '2026-03-27 09:55:45', 0),
(13, 18, 5, 1, 'blabla', '2026-03-27 09:56:34', 0),
(19, 21, 4, 5, 'k', '2026-03-28 15:04:37', 1),
(20, 21, 1, 5, 'l', '2026-03-28 15:13:24', 1);

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `book_id` int DEFAULT NULL,
  `titre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_heure` datetime DEFAULT NULL,
  `lieu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sessions`
--

INSERT INTO `sessions` (`id`, `book_id`, `titre`, `date_heure`, `lieu`, `description`) VALUES
(5, 21, 'misérable', '2007-10-10 01:01:00', 'paris', '101'),
(6, 19, 'l\'Odyssée', '2026-10-10 17:05:00', 'paris', 'b');

-- --------------------------------------------------------

--
-- Structure de la table `session_attendance`
--

DROP TABLE IF EXISTS `session_attendance`;
CREATE TABLE IF NOT EXISTS `session_attendance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `session_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `statut` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'inscrit',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_session` (`user_id`,`session_id`),
  UNIQUE KEY `user_id` (`user_id`,`session_id`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `session_attendance`
--

INSERT INTO `session_attendance` (`id`, `session_id`, `user_id`, `statut`, `created_at`) VALUES
(29, 4, 4, 'inscrit', '2026-03-28 12:08:56'),
(31, 5, 1, 'inscrit', '2026-03-28 15:24:56'),
(30, 4, 7, 'inscrit', '2026-03-28 12:20:56');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

DROP TABLE IF EXISTS `utilisateur`;
CREATE TABLE IF NOT EXISTS `utilisateur` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('admin','modérateur','membre','invité') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'membre',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id`, `nom`, `email`, `password_hash`, `role`, `created_at`) VALUES
(1, 'admin', 'admin@test.com', '$2y$10$vH8eAniAryQJC5F7ImNtkefM/ta.vTGc8uYtsjeFoNNRtacR2UmDi', 'admin', '2026-03-26 10:05:21'),
(2, 'invité', 'invité@test.com', '$2y$10$b/Fts6kBSWHL/EaQgTKKo.vTJ2mbpQ8QT4a9jbzkDmpMi96TRW6D.', 'invité', '2026-03-26 10:06:06'),
(3, 'mathias', 'mathias@test.com', '$2y$10$eUXUwGFb63njf1raKCrTtuHbG24rQSAB/poZUvkbVWnKaLUWuMYy.', 'modérateur', '2026-03-26 10:26:00'),
(4, 'jean', 'jean@test.com', '$2y$10$B4s4kxl..A0WGqi.ysIipOAhZtryntLmHsSHKF5Caxa9HzAC852T2', 'membre', '2026-03-26 10:29:08'),
(5, 'kevin', 'kevin@test.com', '$2y$10$iIQyDo6xICsKT.Ad1wB2B.L4oKk5WnOTjWVTXJYfP5R5GNUI0/Ffi', 'modérateur', '2026-03-26 10:33:18'),
(7, 'leo', 'leo@test.com', '$2y$10$YaZjwQFT.R.hxms4VYE1B.QQLfSG3WzRB32Tks9zkMGPA08WJ73E2', 'membre', '2026-03-28 12:19:48'),
(8, 'chloe', 'chloe@test.com', '$2y$10$3nZNBRGObFzHR7OpF95TaudEM7Qfigzp4idmWsWwHl21TqFgNV/mO', 'modérateur', '2026-03-28 15:22:47');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
