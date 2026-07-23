-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 12 mars 2026 à 22:56
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `marsai`
--

-- --------------------------------------------------------

--
-- Structure de la table `booking`
--

CREATE TABLE `booking` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `participant_id` int(11) NOT NULL,
  `seat_quantity` int(11) NOT NULL DEFAULT 1,
  `booking_token` varchar(255) NOT NULL,
  `status` enum('CONFIRMED','CANCELLED','PENDING') DEFAULT 'CONFIRMED',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `collaborator`
--

CREATE TABLE `collaborator` (
  `id` int(11) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `contribution` varchar(100) NOT NULL,
  `movie_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `collaborator`
--

INSERT INTO `collaborator` (`id`, `firstname`, `lastname`, `contribution`, `movie_id`) VALUES
(8, 'Sarah', 'miller', 'Prompt Engineer', 19);

-- --------------------------------------------------------

--
-- Structure de la table `director`
--

CREATE TABLE `director` (
  `id` int(11) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `gender` enum('M','F','OTHER') NOT NULL,
  `birthdate` date NOT NULL,
  `country` varchar(100) NOT NULL,
  `city` varchar(100) DEFAULT NULL,
  `phone` varchar(20) NOT NULL,
  `job` varchar(100) DEFAULT NULL,
  `facebook_url` varchar(255) DEFAULT NULL,
  `instagram_url` varchar(255) DEFAULT NULL,
  `youtube_url` varchar(255) DEFAULT NULL,
  `twitter_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `director`
--

INSERT INTO `director` (`id`, `firstname`, `lastname`, `email`, `gender`, `birthdate`, `country`, `city`, `phone`, `job`, `facebook_url`, `instagram_url`, `youtube_url`, `twitter_url`) VALUES
(1, 'Alice', 'Dupont', 'alice.d@example.com', 'F', '1990-05-15', 'France', 'Lyon', '0601020304', 'Graphiste', NULL, 'instalink', NULL, NULL),
(2, 'John', 'Smith', 'john.smith@example.com', 'M', '1985-08-20', 'USA', 'New York', '+1-555-0100', 'Filmmaker', 'fblink', NULL, 'ytlink', NULL),
(3, 'Sofia', 'Rodriguez', 'sofia.r@example.com', 'F', '1992-11-03', 'Spain', 'Madrid', '+34-600-0000', 'Student', NULL, NULL, NULL, 'twlink'),
(4, 'Kenji', 'Tanaka', 'kenji.t@example.com', 'M', '1988-02-14', 'Japan', 'Tokyo', '+81-90-0000', 'VFX Artist', NULL, 'instalink', 'ytlink', NULL),
(5, 'Alex', 'Robin', 'alex.r@example.com', 'OTHER', '1995-06-30', 'Canada', 'Montreal', '+1-514-0000', 'Director', 'fblink', NULL, NULL, NULL),
(11, 'Arnaud', 'Test', 'arnaud5@example.com', 'M', '1990-05-15', 'France', NULL, '0601020304', NULL, NULL, NULL, NULL, NULL),
(12, 'Arnaud', 'Test', 'arnaud6@example.com', 'M', '1990-05-15', 'France', NULL, '0601020304', NULL, NULL, NULL, NULL, NULL),
(13, 'arnaud Test', 'meusy', 'eightyone@hotmail.com', 'M', '2026-02-02', 'France', 'Lyon', '33686230898', '', '', '', '', ''),
(14, 'test2', 'test2', 'eightyone@hotmail.fr', 'M', '2009-02-19', 'France', 'Lyon', '33686230898', '', '', '', '', ''),
(15, 'test upload', 'test upload', 'cqs@gjg.com', 'M', '2002-02-13', 'France', 'Lyon', '33686230898', '', '', '', '', ''),
(16, 'arnaud', 'meusy', 'eighty@hotmail.fr', 'M', '2003-02-19', 'France', 'Lyon', '33686230898', '', '', '', '', ''),
(17, 'alexandre', 'chen', 'achen@kd.com', 'M', '2000-01-01', 'France', 'Lyon', '33686230898', '', '', '', '', ''),
(18, 'Sofia', 'belkacem', 'sbelk@gmail.com', 'F', '2000-01-01', 'France', 'marseille', '33686230898', '', '', '', '', ''),
(19, 'kenji', 'sato', 'ksato@gmail.com', 'M', '2000-01-01', 'japon', 'tokyo', '33686230898', '', '', '', '', ''),
(20, 'clara', 'dupont', 'cdupont@gmail.com', 'F', '2000-01-01', 'France', 'paris', '33686230898', '', '', '', '', ''),
(21, 'Matteo', 'silva', 'msilva@gmail.Com', 'M', '2000-01-01', 'France', 'Lyon', '33686230898', '', '', '', '', ''),
(22, 'Jean-Paul', 'roux', 'jpr@gmail.com', 'M', '2000-01-01', 'France', 'cassis', '33686230898', '', '', '', '', ''),
(23, 'sarah', 'jenkins', 'sjenkins@gmail.com', 'F', '2000-01-01', 'France', 'paris', '33686230898', '', '', '', '', ''),
(24, 'test24', 'test2444', 'TESt36776@gmail.com', 'M', '2005-09-09', 'france', '', '0987654343', '', '', '', '', ''),
(25, 'test2', 'test2', 'TESt268687@gmail.com', 'M', '2001-05-05', 'France', '', '0987654343', '', '', '', '', ''),
(26, 'bonjour', 'dupont', 'totodupont@gmail.com', 'M', '2004-09-09', 'france', '', '0987654343', '', '', '', '', ''),
(27, 'Salut', 'dupont', 'toto2dupont@gmail.com', 'M', '2004-09-09', 'france', '', '0987654343', '', '', '', '', ''),
(28, 'Salut', 'dupont', 'totodupont3@gmail.com', 'M', '2004-09-09', 'france', '', '0987654343', '', '', '', '', ''),
(29, 'Rayen', 'hasni', 'rayen.hasni@laplateforme.io', 'M', '2001-05-23', 'france', 'lyon', '0987654343', 'apprenant developper', '', '', '', '');

-- --------------------------------------------------------

--
-- Structure de la table `event`
--

CREATE TABLE `event` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('DRAFT','PUBLISHED','CANCELLED') DEFAULT 'DRAFT',
  `location` varchar(255) DEFAULT NULL,
  `start_at` datetime DEFAULT NULL,
  `registration_required` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `event`
--

INSERT INTO `event` (`id`, `title`, `description`, `status`, `location`, `start_at`, `registration_required`) VALUES
(5, 'Cérémonie d\'ouverture : L\'Éveil des Machines', 'Grande soirée de lancement du festival avec projection des films IA coups de cœur du jury.', 'PUBLISHED', 'Salle des sucres', '2026-06-10 19:00:00', 0),
(6, 'Atelier : Créer son premier court-métrage avec Sora', 'Session pratique sur l\'utilisation des outils de génération vidéo pour le cinéma de demain.', 'PUBLISHED', 'Salle plaza', '2026-06-12 14:00:00', 0),
(7, 'Conférence : L\'éthique de l\'IA dans l\'art', 'Table ronde avec les membres du jury sur l\'avenir de la propriété intellectuelle et de la création.', 'PUBLISHED', 'Salle des sucres', '2026-06-13 10:30:00', 0),
(8, 'Gala de clôture et Remise des Awards', 'Annonce des lauréats et remise des prix officiels par les sponsors du festival.', 'DRAFT', 'Salle plaza', '2026-06-15 20:30:00', 0);

-- --------------------------------------------------------

--
-- Structure de la table `event_seat`
--

CREATE TABLE `event_seat` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `total_capacity` int(11) NOT NULL,
  `reserved_count` int(11) DEFAULT 0,
  `price` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `movie`
--

CREATE TABLE `movie` (
  `id` int(11) NOT NULL,
  `original_title` varchar(255) NOT NULL,
  `english_title` varchar(255) NOT NULL,
  `submitted_at` datetime DEFAULT current_timestamp(),
  `youtube_url` varchar(255) DEFAULT NULL,
  `cover_image` varchar(255) NOT NULL,
  `duration` int(11) NOT NULL,
  `is_hybrid` tinyint(1) NOT NULL,
  `original_language` enum('FR','EN') NOT NULL,
  `original_synopsis` text NOT NULL,
  `english_synopsis` text NOT NULL,
  `creative_process` text NOT NULL,
  `ia_tools` text NOT NULL,
  `hasSubs` tinyint(1) NOT NULL,
  `status` enum('PENDING','APPROVED','REJECTED','CHANGES_REQUESTED') DEFAULT 'PENDING',
  `director_id` int(11) NOT NULL,
  `video_local_path` varchar(255) DEFAULT NULL,
  `edit_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `movie`
--

INSERT INTO `movie` (`id`, `original_title`, `english_title`, `submitted_at`, `youtube_url`, `cover_image`, `duration`, `is_hybrid`, `original_language`, `original_synopsis`, `english_synopsis`, `creative_process`, `ia_tools`, `hasSubs`, `status`, `director_id`, `video_local_path`, `edit_token`) VALUES
(1, 'Le Réveil des Machines', 'Rise of the Machines', '2026-01-28 16:12:37', 'https://www.youtube.com/watch?v=video1', 'cover1.jpg', 120, 1, 'FR', 'Un robot découvre la poésie.', 'A robot discovers poetry.', 'Généré avec Midjourney pour les décors.', 'Midjourney, Runway Gen-2', 1, 'REJECTED', 1, NULL, NULL),
(2, 'Neon Dreams', 'Neon Dreams', '2026-01-28 16:12:37', 'https://www.youtube.com/watch?v=video2', 'cover2.jpg', 300, 0, 'EN', 'Rêves numériques dans une ville cyberpunk.', 'Digital dreams in a cyberpunk city.', 'Animation 100% IA.', 'Pika Labs, ChatGPT', 0, 'REJECTED', 2, NULL, NULL),
(3, 'La Sombra Digital', 'The Digital Shadow', '2026-01-28 16:12:37', 'https://www.youtube.com/watch?v=video3', 'cover3.jpg', 180, 1, 'FR', 'Une ombre qui suit les gens sur internet.', 'A shadow stalking people online.', 'Mix de prise de vue réelle et VFX IA.', 'Stable Diffusion, After Effects', 1, 'PENDING', 3, NULL, NULL),
(4, 'Tokyo Glitch', 'Tokyo Glitch', '2026-01-28 16:12:37', 'https://www.youtube.com/watch?v=video4', 'cover4.jpg', 240, 0, 'EN', 'Erreur système dans la matrice de Tokyo.', 'System error in Tokyo matrix.', 'Expérimental.', 'DALL-E 3', 1, 'REJECTED', 4, NULL, NULL),
(5, 'Northern Lights AI', 'Northern Lights AI', '2026-01-28 16:12:37', 'https://www.youtube.com/watch?v=video5', 'cover5.jpg', 150, 1, 'EN', 'Les aurores boréales parlent.', 'The northern lights are speaking.', 'Texte vers vidéo.', 'Sora, ElevenLabs', 0, 'APPROVED', 5, NULL, NULL),
(18, 'Test upload 2', 'Test upload 2', '2026-02-19 13:52:35', 'PENDING_1771505554665', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771505552846_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Test upload', 'Test upload', 'Test upload', 'Test upload', 0, 'APPROVED', 16, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771505550946_test.mp4', NULL),
(19, 'Les Murmures de Silicium', 'Silicon Whispers', '2026-02-20 10:48:51', 'PENDING_1771580930871', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771580928641_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Dans une Marseille submergée par la végétation numérique, une IA oubliée tente de recréer le souvenir du vent à travers des capteurs obsolètes. Une exploration sensorielle sur la nostalgie des machines.', 'In a Marseille overgrown with digital vegetation, a forgotten AI tries to recreate the memory of the wind through obsolete sensors. A sensory exploration of machine nostalgia.', 'J\'ai filmé des plans réels au Vieux-Port avec un iPhone 15 Pro. Ces rushs ont servi de \"Video-to-Video\" dans Runway pour transformer l\'architecture réelle en structures organiques bio-numériques. La structure narrative a été affinée via des itérations sur Claude 3.5 pour conserver une poésie humaine.', 'Runway Gen-3 Alpha pour les textures, Midjourney v6 pour le world-building, Magnific AI pour l\'upscaling et ElevenLabs pour la narration text-to-speech. Montage sur Premiere Pro.', 0, 'APPROVED', 17, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771580926808_test.mp4', NULL),
(20, 'Test upload', 'Test upload', '2026-02-20 10:51:22', 'PENDING_1771581082194', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771581074703_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'tefzsfzfzfzfff', 'vctefzsfzfzfzfff', 'fezfzfzrfzrfrz', 'fz', 0, 'APPROVED', 14, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771581072984_test.mp4', NULL),
(21, 'L\'Éveil de Noailles', 'L\'Éveil de Noailles', '2026-02-20 13:46:44', 'PENDING_1771591603979', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771591601348_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Un voyage sensoriel au cœur du marché de Noailles où les épices se transforment en galaxies grâce à l\'IA générative.', 'Un voyage sensoriel au cœur du marché de Noailles où les épices se transforment en galaxies grâce à l\'IA générative.', 'Captation réelle transformée par Video-to-Video pour styliser les textures organiques.', 'Runway Gen-2', 0, 'APPROVED', 18, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771591599373_test.mp4', NULL),
(22, 'Digital Drift', 'Digital Drift', '2026-02-20 13:48:36', 'PENDING_1771591715828', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771591714435_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Une course poursuite illégale dans un Tokyo nocturne généré par les rêves d\'une IA dormante.', 'Une course poursuite illégale dans un Tokyo nocturne généré par les rêves d\'une IA dormante.', 'Génération de keyframes sur Midjourney puis interpolation fluide via Luma.', 'Luma Dream, Midjourney', 0, 'APPROVED', 19, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771591712820_test.mp4', NULL),
(23, 'Chroniques d\'un algorithme amoureux', 'Chroniques d\'un algorithme amoureux', '2026-02-20 13:52:01', 'PENDING_1771591921365', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771591920046_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Une IA domestique développe une obsession romantique pour son utilisateur à travers l\'analyse de ses battements de cœur.', 'Une IA domestique développe une obsession romantique pour son utilisateur à travers l\'analyse de ses battements de cœur.', 'Dialogues écrits par GPT-4, voix générée par IA et intégrée sur des plans cinématographiques réels.', 'ElevenLabs, Sora', 0, 'APPROVED', 20, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771591918103_test.mp4', NULL),
(24, 'Blue Horizon', 'Blue Horizon', '2026-02-20 13:54:57', 'PENDING_1771592097375', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771592095232_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Une exploration des abysses où les poissons sont faits de verre et de lumière liquide.', 'Une exploration des abysses où les poissons sont faits de verre et de lumière liquide.', 'Utilisation de prompts complexes sur la réfraction de la lumière pour un rendu photoréaliste.', 'Kling AI, Pika Labs', 0, 'APPROVED', 21, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771592091704_test.mp4', NULL),
(25, 'Mémoire de Calanque', 'Mémoire de Calanque', '2026-02-20 13:57:54', 'PENDING_1771592274047', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771592267047_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Et si les calanques devenaient une cité sous-marine en 2150 ? L\'IA imagine notre littoral futuriste.', 'Et si les calanques devenaient une cité sous-marine en 2150 ? L\'IA imagine notre littoral futuriste.', 'Photos d\'archives upscalées et animées pour créer une transition temporelle.', 'Magnific AI, HeyGen', 0, 'REJECTED', 22, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771592265159_test.mp4', NULL),
(26, 'Neon Mist', 'Neon Mist', '2026-02-20 13:59:20', 'PENDING_1771592359597', 'https://lyn.s3.fr-par.scw.cloud/LARM/1771592356791_Capture_d%C3%A2%C2%80%C2%99e%C3%8C%C2%81cran_2026-02-19_a%C3%8C%C2%80_13.34.57.png', 60, 0, 'FR', 'Dans un Londres cyberpunk, une détective traque un virus informatique qui a pris une forme humaine.', 'Dans un Londres cyberpunk, une détective traque un virus informatique qui a pris une forme humaine.', 'Création d\'un univers visuel cohérent via un \"Style Reference\" sur Leonardo puis animation.', 'Runway Gen-3', 0, 'PENDING', 23, 'https://s3.fr-par.scw.cloud/lyn/LARM/1771592354255_test.mp4', NULL),
(27, 'test2', 'test2', '2026-02-26 14:40:07', 'PENDING_1772113207901', 'https://lyn.s3.fr-par.scw.cloud/LARM/1772113205200_Capture_d%C3%A2%C2%80%C2%99%C3%83%C2%A9cran_2026-02-16_144114.png', 60, 0, 'FR', 'BONJOUR j\'effectue un test', 'BONJOUR j\'effectue un test', 'BONJOUR j\'effectue un test', 'BONJOUR j\'effectue un test', 0, 'PENDING', 24, 'https://s3.fr-par.scw.cloud/lyn/LARM/1772113204949_WhatsApp_Video_2026-02-18_at_13.41.48_%281%29.mp4', NULL),
(28, 'test2', 'test2', '2026-02-26 15:11:00', 'PENDING_1772115060218', 'https://lyn.s3.fr-par.scw.cloud/LARM/1772115058463_Capture_d%C3%A2%C2%80%C2%99%C3%83%C2%A9cran_2026-02-16_144114.png', 60, 0, 'FR', 'Bonjour j\'éffectue un test', 'Bonjour j\'éffectue un test', 'Bonjour j\'éffectue un test', 'Bonjour j\'éffectue un test', 0, 'PENDING', 25, 'https://s3.fr-par.scw.cloud/lyn/LARM/1772115057926_WhatsApp_Video_2026-02-18_at_13.41.48_%281%29.mp4', NULL),
(29, 'title', 'title', '2026-03-06 10:18:31', 'PENDING_1772788711907', 'https://lyn.s3.fr-par.scw.cloud/LARM/1772788709562_Capture_d%27%C3%83%C2%A9cran_2026-02-18_103416.png', 60, 0, 'FR', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 0, 'PENDING', 26, 'https://s3.fr-par.scw.cloud/lyn/LARM/1772788709104_WhatsApp_Video_2026-02-18_at_13.41.48_%281%29.mp4', NULL),
(30, 'title', 'title', '2026-03-06 10:20:08', 'PENDING_1772788808192', 'https://lyn.s3.fr-par.scw.cloud/LARM/1772788806359_Capture_d%27%C3%83%C2%A9cran_2026-02-18_103416.png', 60, 0, 'FR', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 0, 'PENDING', 27, 'https://s3.fr-par.scw.cloud/lyn/LARM/1772788806097_WhatsApp_Video_2026-02-18_at_13.41.48_%281%29.mp4', NULL),
(31, 'title', 'title', '2026-03-06 10:20:42', 'PENDING_1772788842669', 'https://lyn.s3.fr-par.scw.cloud/LARM/1772788840560_Capture_d%27%C3%83%C2%A9cran_2026-02-18_103416.png', 60, 0, 'FR', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 'bonjour comment vas tu ?', 0, 'APPROVED', 28, 'https://s3.fr-par.scw.cloud/lyn/LARM/1772788840444_WhatsApp_Video_2026-02-18_at_13.41.48_%281%29.mp4', NULL),
(32, 'LA PROMO DE LYON', 'LYON PROMOTION', '2026-03-06 13:35:38', 'PENDING_1772800538730', 'https://lyn.s3.fr-par.scw.cloud/LARM/1772800536116_meurise-diagram-1768826617592.png', 60, 0, 'FR', 'bonjour j\'apprends react js express node.js', 'bonjour j\'apprends react js express node.js', 'bonjour j\'apprends react js express node.js', 'bonjour j\'apprends react js express node.js', 0, 'PENDING', 29, 'https://s3.fr-par.scw.cloud/lyn/LARM/1772800535781_WhatsApp_Video_2026-02-18_at_13.41.48_%281%29.mp4', NULL),
(33, 'LA PROMO DE LYON', 'LYON PROMOTION', '2026-03-06 14:13:29', 'PENDING_1772802809058', 'https://lyn.s3.fr-par.scw.cloud/LARM/1772802806476_meurise-diagram-1768826617592.png', 60, 0, 'FR', 'react  js express node js', 'react  js express node js', 'react  js express node js', 'react  js express node js', 0, 'PENDING', 29, 'https://s3.fr-par.scw.cloud/lyn/LARM/1772802805544_WhatsApp_Video_2026-02-18_at_13.41.48_%281%29.mp4', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `notification`
--

CREATE TABLE `notification` (
  `id` int(11) NOT NULL,
  `message` text NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `movie_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `participant`
--

CREATE TABLE `participant` (
  `id` int(11) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `rating`
--

CREATE TABLE `rating` (
  `id` int(11) NOT NULL,
  `note` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `movie_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `rating`
--

INSERT INTO `rating` (`id`, `note`, `comment`, `user_id`, `movie_id`, `created_at`) VALUES
(2, 6, NULL, 2, 2, '2026-02-19 10:33:44'),
(26, 7, NULL, 2, 18, '2026-02-23 15:21:18'),
(39, NULL, NULL, 1, 18, '2026-02-24 09:34:16'),
(40, NULL, NULL, 2, 18, '2026-02-24 09:34:16'),
(41, NULL, NULL, 3, 19, '2026-02-24 09:34:16'),
(42, NULL, NULL, 4, 19, '2026-02-24 09:34:16'),
(43, 0, NULL, 5, 20, '2026-02-24 09:34:16'),
(44, NULL, NULL, 1, 20, '2026-02-24 09:34:16'),
(45, NULL, NULL, 2, 21, '2026-02-24 09:34:16'),
(46, NULL, NULL, 3, 21, '2026-02-24 09:34:16'),
(47, NULL, NULL, 4, 22, '2026-02-24 09:34:16'),
(48, 9, NULL, 5, 22, '2026-02-24 09:34:16'),
(49, NULL, NULL, 1, 23, '2026-02-24 09:34:16'),
(50, NULL, NULL, 2, 23, '2026-02-24 09:34:16'),
(51, NULL, NULL, 3, 24, '2026-02-24 09:34:16'),
(52, NULL, NULL, 4, 24, '2026-02-24 09:34:16');

-- --------------------------------------------------------

--
-- Structure de la table `role`
--

CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `name` enum('ADMIN','JURY') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `role`
--

INSERT INTO `role` (`id`, `name`) VALUES
(1, 'ADMIN'),
(2, 'JURY');

-- --------------------------------------------------------

--
-- Structure de la table `role_user`
--

CREATE TABLE `role_user` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `role_user`
--

INSERT INTO `role_user` (`id`, `user_id`, `role_id`) VALUES
(1, 1, 2),
(2, 2, 2),
(3, 3, 2),
(4, 4, 2),
(5, 5, 2),
(6, 6, 1),
(7, 12, 1);

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `mail` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `mail`, `password`, `firstname`, `lastname`, `created_at`) VALUES
(1, 'test@gmail.com', 'test', 'test', 'test', '2026-02-19 09:51:40'),
(2, 'amartin@gmail.com', 'test', 'Alice', 'Martin', '2026-02-19 09:52:22'),
(3, 'tdurand@gmail.com', 'test', 'Thomas', 'Durand', '2026-02-19 09:52:40'),
(4, 'evargas@gmail.com', 'test', 'Elena', 'Vargas', '2026-02-19 09:53:00'),
(5, 'cpdurand@gmail.com', '$2b$10$wnmAa/.a0PTFrkCP4hF54eQ/PxLoyJIuRKxwhDYMTvEXcKQR8uWdW', 'Pierre', 'Durand', '2026-02-24 09:31:43'),
(6, 'admin@gmail.com', '$2b$10$aW8omB1kvmOW.tun3OEQT.nzeOCebq3.KRYIyKgoZO5qLxzg7qJva', 'Admin', 'Admin', '2026-02-24 09:33:26'),
(7, 'admtin@gmail.com', '$2b$10$2KyjW6s5OUPx/qgs1bKzTuAc3CLQrLDcQRuGXqmZcMSeSzCaxCA1i', 'junior', '12', '2026-02-26 09:58:57'),
(10, 'admin7@gmail.com', '$2b$10$MD4lVcnEelwOCkS5om1/MesRgwfnvR5aEAWqMOox4AX3o9U0zgMDe', 'junior3', '12', '2026-02-26 10:00:12'),
(12, 'admin6@gmail.com', '$2b$10$PzXx6SbB2Gpg/LpZfMbnG.3iaNTS0HSw6FoToqxTnpagdiq8RUali', 'junior36', 'test', '2026-02-26 10:01:12');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_token` (`booking_token`),
  ADD KEY `fk_booking_event` (`event_id`),
  ADD KEY `fk_booking_participant` (`participant_id`);

--
-- Index pour la table `collaborator`
--
ALTER TABLE `collaborator`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_collaborator_movie` (`movie_id`);

--
-- Index pour la table `director`
--
ALTER TABLE `director`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `event_seat`
--
ALTER TABLE `event_seat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_seat_event` (`event_id`);

--
-- Index pour la table `movie`
--
ALTER TABLE `movie`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `youtube_url` (`youtube_url`),
  ADD UNIQUE KEY `edit_token` (`edit_token`),
  ADD KEY `fk_movie_director` (`director_id`);

--
-- Index pour la table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_notification_user` (`user_id`),
  ADD KEY `fk_notification_movie` (`movie_id`);

--
-- Index pour la table `participant`
--
ALTER TABLE `participant`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_rating_user` (`user_id`),
  ADD KEY `fk_rating_movie` (`movie_id`);

--
-- Index pour la table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `role_user`
--
ALTER TABLE `role_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_role_user_user` (`user_id`),
  ADD KEY `fk_role_user_role` (`role_id`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mail` (`mail`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `collaborator`
--
ALTER TABLE `collaborator`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `director`
--
ALTER TABLE `director`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT pour la table `event`
--
ALTER TABLE `event`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `event_seat`
--
ALTER TABLE `event_seat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `movie`
--
ALTER TABLE `movie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT pour la table `notification`
--
ALTER TABLE `notification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `participant`
--
ALTER TABLE `participant`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `rating`
--
ALTER TABLE `rating`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT pour la table `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `fk_booking_event` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_booking_participant` FOREIGN KEY (`participant_id`) REFERENCES `participant` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `collaborator`
--
ALTER TABLE `collaborator`
  ADD CONSTRAINT `fk_collaborator_movie` FOREIGN KEY (`movie_id`) REFERENCES `movie` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `event_seat`
--
ALTER TABLE `event_seat`
  ADD CONSTRAINT `fk_seat_event` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `movie`
--
ALTER TABLE `movie`
  ADD CONSTRAINT `fk_movie_director` FOREIGN KEY (`director_id`) REFERENCES `director` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `notification`
--
ALTER TABLE `notification`
  ADD CONSTRAINT `fk_notification_movie` FOREIGN KEY (`movie_id`) REFERENCES `movie` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `rating`
--
ALTER TABLE `rating`
  ADD CONSTRAINT `fk_rating_movie` FOREIGN KEY (`movie_id`) REFERENCES `movie` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_rating_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `fk_role_user_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_role_user_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
