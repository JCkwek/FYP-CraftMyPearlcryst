/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: craftmypearlcryst_db
-- ------------------------------------------------------
-- Server version	10.4.25-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `ai_custom_orders`
--

DROP TABLE IF EXISTS `ai_custom_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_custom_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `result_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `status` enum('pending','quoted','declined','ordered','paid','in-progress','cancelled','completed') DEFAULT 'pending',
  `admin_price` decimal(10,2) DEFAULT NULL,
  `admin_note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_custom_user` (`user_id`),
  KEY `fk_custom_result` (`result_id`),
  CONSTRAINT `fk_custom_result` FOREIGN KEY (`result_id`) REFERENCES `ai_generated_results` (`result_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_custom_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_custom_orders`
--

LOCK TABLES `ai_custom_orders` WRITE;
/*!40000 ALTER TABLE `ai_custom_orders` DISABLE KEYS */;
INSERT INTO `ai_custom_orders` VALUES
(2,4,'132929c0-6b5e-49a6-a79b-04b91dfdb3b6','pending',NULL,NULL,'2026-05-04 17:12:18','2026-05-04 19:38:05'),
(3,4,'267f0e05-a0b4-46e7-8431-1956bd355de6','declined',NULL,'Reject testing','2026-05-04 19:42:13','2026-06-06 14:15:28'),
(4,4,'bdddd7ac-7513-421d-98cb-d71db31b83fe','ordered',299.00,'accept testin\n','2026-05-25 08:39:57','2026-07-02 19:20:18'),
(5,4,'a401b182-1a5c-4144-8769-50faa91a21fc','quoted',169.00,NULL,'2026-06-20 13:42:35','2026-07-02 19:20:52'),
(6,4,'ea129751-472e-469b-bae7-a5a202606b4d','declined',NULL,'Resource currently unavailable','2026-06-20 15:20:28','2026-06-27 09:47:22'),
(7,4,'a5f8891f-c485-4a34-9cd5-303927526253','pending',NULL,NULL,'2026-06-20 15:24:26','2026-06-20 15:24:26'),
(8,4,'10ab6fe7-c434-40dc-87c7-20f4f8d657d0','',199.00,NULL,'2026-06-26 17:18:54','2026-06-27 09:59:39'),
(9,4,'52b36ddf-1a9c-4321-9855-732ab03b1300','declined',NULL,'resource not available','2026-06-29 05:38:12','2026-07-01 20:07:15'),
(10,4,'97589aa4-4e87-481f-8c24-b91035f4e499','in-progress',199.00,NULL,'2026-07-01 18:52:47','2026-07-02 16:44:12'),
(11,4,'0595ce42-6e7f-4838-bc22-69fe0b30cfd8','pending',NULL,NULL,'2026-07-05 06:24:04','2026-07-05 06:24:04'),
(12,4,'9c56497e-dfde-413b-80f7-a1471887af4d','pending',NULL,NULL,'2026-07-05 07:01:58','2026-07-05 07:01:58'),
(13,4,'560e1996-cd0c-4e2f-9133-4fe840a900a1','pending',NULL,NULL,'2026-07-05 08:10:31','2026-07-05 08:10:31'),
(14,4,'48cb09c3-e205-4393-a84b-013745a3ed5b','pending',NULL,NULL,'2026-07-05 08:20:37','2026-07-05 08:20:37'),
(15,4,'8e840354-c1a8-4709-aecb-3778aced595e','pending',NULL,NULL,'2026-07-05 08:24:14','2026-07-05 08:24:14'),
(16,4,'7543c0be-3e4b-4a7e-a864-ee2e546b34b7','pending',NULL,NULL,'2026-07-05 08:28:42','2026-07-05 08:28:42'),
(17,4,'39f45f69-e3bb-4d88-b01a-fa9b4eb650b0','declined',NULL,'resource not available','2026-07-06 00:55:49','2026-07-06 02:10:26'),
(18,4,'33f59050-859a-4433-b793-0746d60b2011','quoted',199.00,NULL,'2026-07-06 02:06:31','2026-07-06 02:09:59');
/*!40000 ALTER TABLE `ai_custom_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_generated_results`
--

DROP TABLE IF EXISTS `ai_generated_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_generated_results` (
  `result_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `image_url` varchar(255) NOT NULL,
  `full_prompt` text NOT NULL,
  `selections` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`selections`)),
  `total_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`result_id`),
  KEY `fk_ai_results_user` (`user_id`),
  CONSTRAINT `fk_ai_results_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_generated_results`
--

LOCK TABLES `ai_generated_results` WRITE;
/*!40000 ALTER TABLE `ai_generated_results` DISABLE KEYS */;
INSERT INTO `ai_generated_results` VALUES
('01d72f17-efbe-4d2f-9d1a-f6c5ecc96041',NULL,'/uploads/ai_generated/ai_1777736593020.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,15,21,23]',0.00,'2026-05-02 15:43:13','2026-05-02 15:43:13'),
('04211e60-b7f8-44eb-bf4a-93ac6fff53ac',NULL,'/uploads/ai_generated/ai_1776533993507.png','Professional luxury jewelry photography, A single-strand Necklace made entirely of matching Pearls, no metal chain, consistent Pearl texture throughout, with a soft pink hue, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,14,21,24]',0.00,'2026-04-18 17:39:53','2026-04-18 17:39:53'),
('0595ce42-6e7f-4838-bc22-69fe0b30cfd8',NULL,'/uploads/ai_generated/ai_1783232591960.png','A professional macro gallery photograph of a baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting Pearl Necklace. The piece is made of matching baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting hue. black agate teardrop pendant, ornate antique silver filigree, gothic Victorian style, elegant silver chain, longer matinee style falling towards the chest, 22-inch length, small sterling silver round spacer beads, placed evenly after every 2 beads. 23 inch length. The baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,35,31,36,24]',0.00,'2026-07-05 06:23:11','2026-07-05 06:23:11'),
('0a53494d-4749-48c8-8ca0-b859ee6110bc',NULL,'/uploads/ai_generated/ai_1783238088110.png','A macro studio product photograph of a luxury handcrafted Necklace made with Pearl. The design features made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style falling towards the chest, 22-inch length, sterling silver round jewelry spacer beads, placed evenly after every 4 beads. 22 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. The composition includes a baroque pearl , irregular organic pearl shape Pearl base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 07:54:48','2026-07-05 07:54:48'),
('0c81cb0a-d800-484b-8a74-96528617d260',NULL,'/uploads/ai_generated/ai_1781964435230.png','A professional macro gallery photograph of a blood red crystal Crystal Necklace. The piece is made of matching blood red crystal Crystals, where every single bead is a consistent blood red crystal hue. featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length. 22 inch length. The blood red crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,20,3,24]',0.00,'2026-06-20 14:07:15','2026-06-20 14:07:15'),
('0dd85d88-71a5-4c33-879d-0ae8d7696144',NULL,'/uploads/ai_generated/ai_1776505384427.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in a dramatic metallic black, with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length, 22 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,15,4,24]',0.00,'2026-04-18 09:43:04','2026-04-18 09:43:04'),
('10ab6fe7-c434-40dc-87c7-20f4f8d657d0',NULL,'/uploads/ai_generated/ai_1782494231170.png','A professional macro gallery photograph of a with a soft pink hue Pearl Necklace. The piece is made of matching with a soft pink hue Pearls, where every single bead is a consistent with a soft pink hue hue. with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length. 23 inch length. The with a soft pink hue color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,14,4,24]',0.00,'2026-06-26 17:17:11','2026-06-26 17:17:11'),
('12fa9ce3-7639-4b5a-acf9-72269be88aa9',NULL,'/uploads/ai_generated/ai_1777968033638.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 22 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,24]',0.00,'2026-05-05 08:00:33','2026-05-05 08:00:33'),
('132929c0-6b5e-49a6-a79b-04b91dfdb3b6',NULL,'/uploads/ai_generated/ai_1777914733132.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length. 14 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,14,4,22]',0.00,'2026-05-04 17:12:13','2026-05-04 17:12:13'),
('14f8ca3a-2a73-46bc-a21e-45d750f33dbc',NULL,'/uploads/ai_generated/ai_1776915278050.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,15,3,23]',0.00,'2026-04-23 03:34:38','2026-04-23 03:34:38'),
('1728970d-64a5-492a-a705-4a0feb95e234',NULL,'/uploads/ai_generated/ai_1777834607411.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Stones, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Stone texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,7,16,21,24]',0.00,'2026-05-03 18:56:47','2026-05-03 18:56:47'),
('1816b76c-dfb8-4951-84d6-fe65a7df4c04',NULL,'/uploads/ai_generated/ai_1779969959604.png','A professional macro gallery photograph of a in a dramatic metallic black Pearl Necklace. The piece is made of matching in a dramatic metallic black Pearls, where every single bead is a consistent in a dramatic metallic black hue. classic princess length resting on the collarbone, 18-inch length. 18 inch length. The in a dramatic metallic black color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,15,21,23]',0.00,'2026-05-28 12:05:59','2026-05-28 12:05:59'),
('18b77084-d5f5-4dbf-afe1-c283218ab8b7',NULL,'/uploads/ai_generated/ai_1776502688032.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, vibrant sky-blue turquoise stone with natural dark veins, simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length, 18 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,16,21,23]',0.00,'2026-04-18 08:58:08','2026-04-18 08:58:08'),
('1e72143c-cda8-4ca7-b465-9c34fcef1f8e',NULL,'/uploads/ai_generated/ai_1776447094214.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in a dramatic metallic black, with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length, 23 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,15,4,24]',0.00,'2026-04-17 17:31:34','2026-04-17 17:31:34'),
('1f6b0f96-a888-4d9b-8e89-a4930a7d05f7',NULL,'/uploads/ai_generated/ai_1779596192181.png','A professional macro gallery photograph of a in a dramatic metallic black Pearl Necklace. The piece is made of matching in a dramatic metallic black Pearls, where every single bead is a consistent in a dramatic metallic black hue. classic princess length resting on the collarbone, 18-inch length. 18 inch length. The in a dramatic metallic black color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,15,21,23]',0.00,'2026-05-24 04:16:32','2026-05-24 04:16:32'),
('236cfaf2-2ca7-4f61-89e3-9a22163b160b',NULL,'/uploads/ai_generated/ai_1777836032438.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Stones, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Stone texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,7,16,21,24]',0.00,'2026-05-03 19:20:32','2026-05-03 19:20:32'),
('267f0e05-a0b4-46e7-8431-1956bd355de6',NULL,'/uploads/ai_generated/ai_1777923728531.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,23]',0.00,'2026-05-04 19:42:08','2026-05-04 19:42:08'),
('2700f1cb-c738-4dc3-8de3-23c2a513e26b',NULL,'/uploads/ai_generated/ai_1777968063586.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 22 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,24]',0.00,'2026-05-05 08:01:03','2026-05-05 08:01:03'),
('2928ac9e-843d-4ef9-ad0f-d6288ed79afa',NULL,'/uploads/ai_generated/ai_1776500361479.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, transparent clear crystal, simple minimalist style without pendant, short choker style sitting high on the neck, 14-inch length, 14 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,11,21,22]',0.00,'2026-04-18 08:19:21','2026-04-18 08:19:21'),
('2eeadf0f-2dde-41d0-81a2-4b596a041f5d',NULL,'/uploads/ai_generated/ai_1776482093060_0.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, blood red crystal, featuring a minimalist heart pendant, short choker style sitting high on the neck, 14-inch length, 14 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,20,3,22]',0.00,'2026-04-18 03:14:53','2026-04-18 03:14:53'),
('2f41fec8-3774-4921-b26b-8250e889c61b',NULL,'/uploads/ai_generated/ai_1783236733063.png','A macro studio product photograph of a luxury handcrafted Necklace made with Pearl. The design features made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style falling towards the chest, 22-inch length, sterling silver round jewelry spacer beads, placed evenly after every 4 beads. 23 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. sterling silver round jewelry spacer beads, placed evenly after every 4 beads. The composition includes a baroque pearl , irregular organic pearl shape Pearl base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 07:32:13','2026-07-05 07:32:13'),
('30d9cc98-6118-4b47-af1d-ea0b7c15bea0',NULL,'/uploads/ai_generated/ai_1783236616330.png','A macro studio product photograph of a luxury handcrafted Necklace made with Pearl. The design features made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style falling towards the chest, 22-inch length, small sterling silver round jewelry spacer beads, placed evenly after every 2 beads. 23 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. small sterling silver round jewelry spacer beads, placed evenly after every 2 beads. The composition includes a baroque pearl , irregular organic pearl shape Pearl base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 07:30:16','2026-07-05 07:30:16'),
('33f59050-859a-4433-b793-0746d60b2011',NULL,'/uploads/ai_generated/ai_1783303355448.png','A macro studio product photograph of a luxury handcrafted Necklace made of with a soft pink hue Pearl, where every single bead is a consistent with a soft pink hue hue with consistent high-end craftsmanship and symmetrical arrangement.. It features a large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style, silver flat daisy flower jewelry spacer , placed evenly after every 2 beads. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,14,33,38,24]',0.00,'2026-07-06 02:02:35','2026-07-06 02:02:35'),
('34d08f72-1de7-4092-8611-ed41bfaa9f81',NULL,'/uploads/ai_generated/ai_1776520615654.png','Professional luxury jewelry photography, A single-strand Necklace made entirely of matching Stones, no metal chain, consistent Stone texture throughout, polished deep black agate stone with a high-gloss finish, with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length, 23 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,7,19,4,24]',0.00,'2026-04-18 13:56:55','2026-04-18 13:56:55'),
('36e137d4-258e-493d-9f5d-3a2b6abbb8a6',NULL,'/uploads/ai_generated/ai_1776533966815.png','Professional luxury jewelry photography, A single-strand Necklace made entirely of matching Pearls, no metal chain, consistent Pearl texture throughout, with a soft pink hue, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,14,21,24]',0.00,'2026-04-18 17:39:26','2026-04-18 17:39:26'),
('39f45f69-e3bb-4d88-b01a-fa9b4eb650b0',NULL,'/uploads/ai_generated/ai_1783299340610.png','A macro studio product photograph of a luxury handcrafted Necklace made of with a soft pink hue Pearl, where every single bead is a consistent with a soft pink hue hue with consistent high-end craftsmanship and symmetrical arrangement.. It features a large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, classic princess length , big silver round jewelry spacer beads, placed evenly after every 2 beads. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,14,33,36,23]',0.00,'2026-07-06 00:55:40','2026-07-06 00:55:40'),
('409adca2-530d-4e4e-b198-d981cf33f5bc',NULL,'/uploads/ai_generated/ai_1777967701187.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,24]',0.00,'2026-05-05 07:55:01','2026-05-05 07:55:01'),
('45d70d5e-dc73-433d-8651-846ea817d8ff',NULL,'/uploads/ai_generated/ai_1777736607420.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,15,21,23]',0.00,'2026-05-02 15:43:27','2026-05-02 15:43:27'),
('48cb09c3-e205-4393-a84b-013745a3ed5b',NULL,'/uploads/ai_generated/ai_1783239624433.png','A macro studio product photograph of a luxury handcrafted Necklace made of smooth imperial green jade with a soft waxy sheen Stone, where every single bead is a consistent smooth imperial green jade with a soft waxy sheen hue. It features a green jade egg pendant, polished translucent jade, oval gemstone, sterling silver setting with crystal accents, longer matinee style falling towards the chest, 22-inch length, medium sized silver round jewelry spacer beads, placed evenly after every 2 beads. Length is 22 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,7,18,30,36,24]',0.00,'2026-07-05 08:20:24','2026-07-05 08:20:24'),
('4bcde840-cb52-4cee-ad74-4ef2c0e7d6df',NULL,'/uploads/ai_generated/ai_1777968008169.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 22 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,24]',0.00,'2026-05-05 08:00:08','2026-05-05 08:00:08'),
('4e09f187-6358-462e-b394-70c31293f4dd',NULL,'/uploads/ai_generated/ai_1776915297069.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,15,3,23]',0.00,'2026-04-23 03:34:57','2026-04-23 03:34:57'),
('505fa7f3-1281-4ca7-8cdf-404723ee211f',NULL,'/uploads/ai_generated/ai_1776496870245.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, with a soft pink hue, featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,14,3,24]',0.00,'2026-04-18 07:21:10','2026-04-18 07:21:10'),
('5157234c-082a-4b14-9341-0769a6d93b44',NULL,'/uploads/ai_generated/ai_1776915021608.png','A professional luxury jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean white marble background. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is simple and sophisticated, styled for a \nhigh-end jewelry catalog. No floating elements, no debris, just one solid piece of jewelry.','[1,5,15,21,24]',0.00,'2026-04-23 03:30:21','2026-04-23 03:30:21'),
('526c52b2-8e83-441f-abd6-71b6e22e4b16',NULL,'/uploads/ai_generated/ai_1781960564026.png','A professional macro gallery photograph of a deep purple crystal Crystal Necklace. The piece is made of matching deep purple crystal Crystals, where every single bead is a consistent deep purple crystal hue. featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. The deep purple crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,12,3,23]',0.00,'2026-06-20 13:02:44','2026-06-20 13:02:44'),
('52b36ddf-1a9c-4321-9855-732ab03b1300',NULL,'/uploads/ai_generated/ai_1782711484538.png','A professional macro gallery photograph of a with a soft pink hue Pearl Necklace. The piece is made of matching with a soft pink hue Pearls, where every single bead is a consistent with a soft pink hue hue. with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length. 23 inch length. The with a soft pink hue color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,14,4,24]',0.00,'2026-06-29 05:38:04','2026-06-29 05:38:04'),
('560e1996-cd0c-4e2f-9133-4fe840a900a1',NULL,'/uploads/ai_generated/ai_1783239015814.png','A macro studio product photograph of a luxury handcrafted Necklace made with Silver Chain. The design features crafted from high-end Silver Chain. baroque pearl pendant irregular organic pearl shape, natural luster and iridescence, classic princess length resting on the collarbone, 18-inch length, no jewelry spacer, placed evenly after every 2 beads. 18 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. The composition includes a Silver Chain base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,32,4,37,23]',0.00,'2026-07-05 08:10:15','2026-07-05 08:10:15'),
('5a51e01c-21e5-4a71-9285-4f6916ec4f4f',NULL,'/uploads/ai_generated/ai_1777835237705.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Stones, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Stone texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,7,16,21,24]',0.00,'2026-05-03 19:07:17','2026-05-03 19:07:17'),
('5cf24200-2718-4f1c-9cf1-b333a5217478',NULL,'/uploads/ai_generated/ai_1776503552879.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, vibrant sky-blue turquoise stone with natural dark veins, simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length, 19 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,16,21,23]',0.00,'2026-04-18 09:12:32','2026-04-18 09:12:32'),
('5d7f5388-f19f-437b-8199-8682be6408fe',NULL,'/uploads/ai_generated/ai_1783238221649.png','A macro studio product photograph of a luxury handcrafted Necklace made with Pearl. The design features made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style falling towards the chest, 22-inch length, medium sized silver round jewelry spacer beads, placed evenly after every 3 beads. 22 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. The composition includes a baroque pearl , irregular organic pearl shape Pearl base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 07:57:01','2026-07-05 07:57:01'),
('5d9cc0e1-9b7c-4d43-98ea-036526c5a225',NULL,'/uploads/ai_generated/ai_1782931949729.png','A professional macro gallery photograph of a with a soft pink hue Pearl Necklace. The piece is made of matching with a soft pink hue Pearls, where every single bead is a consistent with a soft pink hue hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, silver-plated chain, elegant minimalist jewelry, soft studio lighting, longer matinee style falling towards the chest, 22-inch length. 23 inch length. The with a soft pink hue color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,14,33,24]',0.00,'2026-07-01 18:52:29','2026-07-01 18:52:29'),
('5f70f9ca-d910-49e7-9942-75c558839166',NULL,'/uploads/ai_generated/ai_1776482104057_0.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, blood red crystal, featuring a minimalist heart pendant, short choker style sitting high on the neck, 14-inch length, 14 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,20,3,22]',0.00,'2026-04-18 03:15:04','2026-04-18 03:15:04'),
('614711ff-3d1e-4aa3-98c2-ca75666aa978',NULL,'/uploads/ai_generated/ai_1777967741333.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 22 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,24]',0.00,'2026-05-05 07:55:41','2026-05-05 07:55:41'),
('61e01ef0-d065-431e-a6b4-b5c131b54849',NULL,'/uploads/ai_generated/ai_1777968738243.png','A professional macro gallery photograph of a blood red crystal Crystal Necklace. The piece is made of matching blood red crystal Crystals, where every single bead is a consistent blood red crystal hue. longer matinee style falling towards the chest, 22-inch length. 22 inch length. The blood red crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,20,21,24]',0.00,'2026-05-05 08:12:18','2026-05-05 08:12:18'),
('62ff3dbf-00bd-49b5-b9c9-a7c01ee0a9c7',NULL,'/uploads/ai_generated/ai_1776703562974.png','Professional luxury jewelry photography, A single-strand Necklace made entirely of matching Pearls, no metal chain, consistent Pearl texture throughout, with a single teardrop pearl focal point, classic princess length resting on the collarbone, 18-inch length, 18 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,14,4,23]',0.00,'2026-04-20 16:46:02','2026-04-20 16:46:02'),
('637f2613-e313-4fe7-89f1-5a9c797ba3ab',NULL,'/uploads/ai_generated/ai_1777832832439.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,11,3,24]',0.00,'2026-05-03 18:27:12','2026-05-03 18:27:12'),
('6c6382a9-e1db-4248-a356-9af5c4be8de8',NULL,'/uploads/ai_generated/ai_1776510137555.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, transparent clear crystal, with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length, 22 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,11,4,24]',0.00,'2026-04-18 11:02:17','2026-04-18 11:02:17'),
('6e79c961-6740-430c-b18f-847ec6325820',NULL,'/uploads/ai_generated/ai_1776499462645.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in classic iridescent white, with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length, 15 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,13,4,22]',0.00,'2026-04-18 08:04:22','2026-04-18 08:04:22'),
('6fa0c48f-40c1-4121-82c0-b16d7d8fbc41',NULL,'/uploads/ai_generated/ai_1776507945802.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, vibrant sky-blue turquoise stone with natural dark veins, simple minimalist style without pendant, short choker style sitting high on the neck, 14-inch length, 14 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,16,21,22]',0.00,'2026-04-18 10:25:45','2026-04-18 10:25:45'),
('724289c8-23b2-41f8-bc05-98a0e088d730',NULL,'/uploads/ai_generated/ai_1776914733034.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 23 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, caustics, ray-traced reflections, sharp focus,\n    depth of field, shimmering highlights,simple elegant design.','[1,5,15,21,24]',0.00,'2026-04-23 03:25:33','2026-04-23 03:25:33'),
('74e8a0b9-7159-4c45-a75b-a252deed0f94',NULL,'/uploads/ai_generated/ai_1776507138517.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in a dramatic metallic black, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,15,21,24]',0.00,'2026-04-18 10:12:18','2026-04-18 10:12:18'),
('7543c0be-3e4b-4a7e-a864-ee2e546b34b7',NULL,'/uploads/ai_generated/ai_1783240115432.png','A macro studio product photograph of a luxury handcrafted Necklace made of smooth imperial green jade with a soft waxy sheen Stone, where every single bead is a consistent smooth imperial green jade with a soft waxy sheen hue with consistent high-end craftsmanship and symmetrical arrangement.. It features a green jade egg pendant, polished translucent jade, oval gemstone, sterling silver setting with crystal accents, longer matinee style falling towards the chest, 22-inch length, big silver round jewelry spacer beads, placed evenly after every 2 beads. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,7,18,30,36,24]',0.00,'2026-07-05 08:28:35','2026-07-05 08:28:35'),
('78546777-6c5b-41a4-8b45-ac96ac8b8dcf',NULL,'/uploads/ai_generated/ai_1776503650924.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, transparent clear crystal, with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length, 14 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,11,4,22]',0.00,'2026-04-18 09:14:10','2026-04-18 09:14:10'),
('81ab64f5-40d8-4912-94a0-13b0722eb48f',NULL,'/uploads/ai_generated/ai_1776514383002.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, smooth imperial green jade with a soft waxy sheen, with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length, 15 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,18,4,22]',0.00,'2026-04-18 12:13:03','2026-04-18 12:13:03'),
('8360e0ab-d43d-450b-a9d4-fb18a9a28c81',NULL,'/uploads/ai_generated/ai_1777833907394.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,15,21,23]',0.00,'2026-05-03 18:45:07','2026-05-03 18:45:07'),
('8656baca-68fe-4076-a6e4-ea3d4632fc35',NULL,'/uploads/ai_generated/ai_1777833109966.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,11,3,24]',0.00,'2026-05-03 18:31:49','2026-05-03 18:31:49'),
('8a935374-5c99-4faf-acb7-3687745e1fb6',NULL,'/uploads/ai_generated/ai_1776914603173.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 23 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, caustics, ray-traced reflections, sharp focus,\n    depth of field, jewelry catalog style, shimmering highlights,simple elegant design.','[1,5,15,21,24]',0.00,'2026-04-23 03:23:23','2026-04-23 03:23:23'),
('8e840354-c1a8-4709-aecb-3778aced595e',NULL,'/uploads/ai_generated/ai_1783239837120.png','A macro studio product photograph of a luxury handcrafted Necklace made of smooth imperial green jade with a soft waxy sheen Stone, where every single bead is a consistent smooth imperial green jade with a soft waxy sheen hue. It features a green jade egg pendant, polished translucent jade, oval gemstone, sterling silver setting with crystal accents, longer matinee style falling towards the chest, 22-inch length, medium sized silver round jewelry spacer beads, placed evenly after every 2 beads. Design structure: a clearly visible repeating bead pattern that defines the necklace layout with symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,7,18,30,36,24]',0.00,'2026-07-05 08:23:57','2026-07-05 08:23:57'),
('91ca5a02-0aac-4bea-816f-13eb0a57c761',NULL,'/uploads/ai_generated/ai_1777967056132.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,24]',0.00,'2026-05-05 07:44:16','2026-05-05 07:44:16'),
('91dd7a2c-ba75-4bd7-b7d7-99151298604f',NULL,'/uploads/ai_generated/ai_1777924089574.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,23]',0.00,'2026-05-04 19:48:09','2026-05-04 19:48:09'),
('91f4248d-b829-4736-b6b4-ffd00acc7074',NULL,'/uploads/ai_generated/ai_1776521285721.png','Professional luxury jewelry photography, A single-strand Necklace made entirely of matching Crystals, no metal chain, consistent Crystal texture throughout, transparent clear crystal, featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length, 18 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,6,11,3,23]',0.00,'2026-04-18 14:08:05','2026-04-18 14:08:05'),
('936eb22b-0573-429a-a4c6-a16dc62af5b6',NULL,'/uploads/ai_generated/ai_1776500302738.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in a dramatic metallic black, featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length, 19 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,15,3,23]',0.00,'2026-04-18 08:18:22','2026-04-18 08:18:22'),
('96128e77-f6bb-49e8-ac04-dddad7d449f8',NULL,'/uploads/ai_generated/ai_1776777438570.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, short choker style sitting high on the neck, 14-inch length, 15 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,15,21,22]',0.00,'2026-04-21 13:17:18','2026-04-21 13:17:18'),
('97589aa4-4e87-481f-8c24-b91035f4e499',NULL,'/uploads/ai_generated/ai_1782931961168.png','A professional macro gallery photograph of a with a soft pink hue Pearl Necklace. The piece is made of matching with a soft pink hue Pearls, where every single bead is a consistent with a soft pink hue hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, silver-plated chain, elegant minimalist jewelry, soft studio lighting, longer matinee style falling towards the chest, 22-inch length. 23 inch length. The with a soft pink hue color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,14,33,24]',0.00,'2026-07-01 18:52:41','2026-07-01 18:52:41'),
('987755d6-4f1c-4b83-9f08-227061e35e73',NULL,'/uploads/ai_generated/ai_1777835536848.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Stones, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Stone texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,7,16,21,24]',0.00,'2026-05-03 19:12:16','2026-05-03 19:12:16'),
('9a77e56b-2721-49ac-8784-8bab86cb2512',NULL,'/uploads/ai_generated/ai_1776508812955.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, golden-brown chatoyant tiger eye stone with silky luster, featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length, 18 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,17,3,23]',0.00,'2026-04-18 10:40:12','2026-04-18 10:40:12'),
('9b097186-43bd-418a-b016-b0d04ea8f555',NULL,'/uploads/ai_generated/ai_1783238840629.png','A macro studio product photograph of a luxury handcrafted Necklace made with Pearl. The design features made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style falling towards the chest, 22-inch length, medium sized silver round jewelry spacer beads, placed evenly after every 3 beads. 22 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. The composition includes a baroque pearl , irregular organic pearl shape Pearl base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 08:07:20','2026-07-05 08:07:20'),
('9c295502-0e14-43a1-811a-ba976e93ef6a',NULL,'/uploads/ai_generated/ai_1783232540210.png','A professional macro gallery photograph of a baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting Pearl Necklace. The piece is made of matching baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting hue. black agate teardrop pendant, ornate antique silver filigree, gothic Victorian style, elegant silver chain, longer matinee style falling towards the chest, 22-inch length, small sterling silver round spacer beads, placed evenly after every 2 beads. 23 inch length. The baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,35,31,36,24]',0.00,'2026-07-05 06:22:20','2026-07-05 06:22:20'),
('9c56497e-dfde-413b-80f7-a1471887af4d',NULL,'/uploads/ai_generated/ai_1783234912981.png','A professional macro gallery photograph of a baroque pearl , irregular organic pearl shape Pearl Necklace. The piece is made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style falling towards the chest, 22-inch length, small sterling silver round jewelry spacer beads, placed evenly after every 5 beads. 23 inch length. The baroque pearl , irregular organic pearl shape color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 07:01:52','2026-07-05 07:01:52'),
('9e8bcc85-892e-4231-8747-abb0b9723753',NULL,'/uploads/ai_generated/ai_1776502758133.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, polished deep black agate stone with a high-gloss finish, with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length, 14 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,19,4,22]',0.00,'2026-04-18 08:59:18','2026-04-18 08:59:18'),
('a0b7cfcc-f4d6-4f82-acff-7e2a046694f5',NULL,'/uploads/ai_generated/ai_1777968093069.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 22 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,24]',0.00,'2026-05-05 08:01:33','2026-05-05 08:01:33'),
('a1d7511e-b6e6-403b-916c-74f8ada07fbb',NULL,'/uploads/ai_generated/ai_1776915065396.png','A professional luxury jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean white marble background. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is simple and sophisticated, styled for a \nhigh-end jewelry catalog. No floating elements, no branding, no debris, just one solid piece of jewelry.','[1,5,15,21,24]',0.00,'2026-04-23 03:31:05','2026-04-23 03:31:05'),
('a1e0160e-951b-43d8-a4d6-2ea92943c63f',NULL,'/uploads/ai_generated/ai_1776503395915.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, golden-brown chatoyant tiger eye stone with silky luster, with a single teardrop pearl focal point, classic princess length resting on the collarbone, 18-inch length, 19 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,17,4,23]',0.00,'2026-04-18 09:09:55','2026-04-18 09:09:55'),
('a299ed28-dc9a-4796-a1ca-7710e9142bdc',NULL,'/uploads/ai_generated/ai_1776509018842.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, with a soft pink hue, with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length, 22 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,14,4,24]',0.00,'2026-04-18 10:43:38','2026-04-18 10:43:38'),
('a3919f61-026b-4482-b871-efbc3d92fc9b',NULL,'/uploads/ai_generated/ai_1783238988241.png','A macro studio product photograph of a luxury handcrafted Bracelet made with Pearl. The design features made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. no jewelry spacer, placed evenly after every 2 beads. 6 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. The composition includes a baroque pearl , irregular organic pearl shape Pearl base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[2,5,35,37]',0.00,'2026-07-05 08:09:48','2026-07-05 08:09:48'),
('a401b182-1a5c-4144-8769-50faa91a21fc',NULL,'/uploads/ai_generated/ai_1781962943649.png','A professional macro gallery photograph of a deep purple crystal Crystal Necklace. The piece is made of matching deep purple crystal Crystals, where every single bead is a consistent deep purple crystal hue. featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. The deep purple crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,12,3,23]',0.00,'2026-06-20 13:42:23','2026-06-20 13:42:23'),
('a5f8891f-c485-4a34-9cd5-303927526253',NULL,'/uploads/ai_generated/ai_1781969061035.png','A professional macro gallery photograph of a deep purple crystal Crystal Necklace. The piece is made of matching deep purple crystal Crystals, where every single bead is a consistent deep purple crystal hue. with a single teardrop pearl focal point, classic princess length resting on the collarbone, 18-inch length. 18 inch length. The deep purple crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,12,4,23]',0.00,'2026-06-20 15:24:21','2026-06-20 15:24:21'),
('a80ca8d3-dcb6-4f37-b454-00a0dc0da229',NULL,'/uploads/ai_generated/ai_1776960480752.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,14,4,24]',0.00,'2026-04-23 16:08:00','2026-04-23 16:08:00'),
('a91d156a-210f-4bd5-af21-ba4c7c3906c2',NULL,'/uploads/ai_generated/ai_1776527986693.png','Professional luxury jewelry photography, A single-strand Necklace made entirely of matching Crystals, no metal chain, consistent Crystal texture throughout, blood red crystal, featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,6,20,3,24]',0.00,'2026-04-18 15:59:46','2026-04-18 15:59:46'),
('a9e260e8-0a38-49bd-ba70-8587c524f183',NULL,'/uploads/ai_generated/ai_1776915086617.png','A professional luxury jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean white marble background. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is simple and sophisticated, styled for a \nhigh-end jewelry catalog. No floating elements, no debris, just one solid piece of jewelry.','[1,5,15,21,24]',0.00,'2026-04-23 03:31:26','2026-04-23 03:31:26'),
('aa48628f-388e-4f4f-99b7-e1df74f7d5ff',NULL,'/uploads/ai_generated/ai_1777968720164.png','A professional macro gallery photograph of a blood red crystal Crystal Necklace. The piece is made of matching blood red crystal Crystals, where every single bead is a consistent blood red crystal hue. longer matinee style falling towards the chest, 22-inch length. 22 inch length. The blood red crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,20,21,24]',0.00,'2026-05-05 08:12:00','2026-05-05 08:12:00'),
('aba53efb-d676-4ebe-aa10-5c4d235bc26c',NULL,'/uploads/ai_generated/ai_1776447589533.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in a dramatic metallic black, with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length, 23 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,15,4,24]',0.00,'2026-04-17 17:39:49','2026-04-17 17:39:49'),
('ada582a8-b4ce-4bed-8c92-244250f553a0',NULL,'/uploads/ai_generated/ai_1783234893223.png','A professional macro gallery photograph of a baroque pearl , irregular organic pearl shape Pearl Necklace. The piece is made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style falling towards the chest, 22-inch length, small sterling silver round jewelry spacer beads, placed evenly after every 5 beads. 23 inch length. The baroque pearl , irregular organic pearl shape color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 07:01:33','2026-07-05 07:01:33'),
('af291970-24b4-4e66-9abf-eb00391b2126',NULL,'/uploads/ai_generated/ai_1776516166572.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in a dramatic metallic black, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 23 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,15,21,24]',0.00,'2026-04-18 12:42:46','2026-04-18 12:42:46'),
('b1537ee0-c4a8-4968-9e58-82daa2f7bac5',NULL,'/uploads/ai_generated/ai_1776509364418.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, blood red crystal, featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length, 19 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,20,3,23]',0.00,'2026-04-18 10:49:24','2026-04-18 10:49:24'),
('b40c9298-e3e2-4066-92d4-4a3b5eb14a68',NULL,'/uploads/ai_generated/ai_1783303286800.png','A macro studio product photograph of a luxury handcrafted Necklace made of with a soft pink hue Pearl, where every single bead is a consistent with a soft pink hue hue with consistent high-end craftsmanship and symmetrical arrangement.. It features a large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,14,33,37,24]',0.00,'2026-07-06 02:01:26','2026-07-06 02:01:26'),
('b497f55d-6564-4ee5-8ae7-fec481b0c09f',NULL,'/uploads/ai_generated/ai_1776525187216.png','Professional luxury jewelry photography, A single-strand Necklace made entirely of matching Crystals, no metal chain, consistent Crystal texture throughout, blood red crystal, featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,6,20,3,24]',0.00,'2026-04-18 15:13:07','2026-04-18 15:13:07'),
('b84ea7c0-8c94-409a-94bb-0057a462e23e',NULL,'/uploads/ai_generated/ai_1776776665194.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length, 19 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,14,21,23]',0.00,'2026-04-21 13:04:25','2026-04-21 13:04:25'),
('bb01dfb2-6c8b-4acb-828c-c05849433aab',NULL,'/uploads/ai_generated/ai_1783238963692.png','A macro studio product photograph of a luxury handcrafted Bracelet made with Pearl. The design features made of matching baroque pearl , irregular organic pearl shape Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape hue. no jewelry spacer, placed evenly after every 2 beads. 6 inch length. Design structure: a clearly visible repeating bead pattern that defines the necklace layout. The composition includes a baroque pearl , irregular organic pearl shape Pearl base with consistent high-end craftsmanship and symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white marble or neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[2,5,35,37]',0.00,'2026-07-05 08:09:23','2026-07-05 08:09:23'),
('bdbc6e64-76c4-4596-8283-5e8905c5ef5c',NULL,'/uploads/ai_generated/ai_1781960450742.png','A professional macro gallery photograph of a with a soft pink hue Pearl Necklace. The piece is made of matching with a soft pink hue Pearls, where every single bead is a consistent with a soft pink hue hue. featuring a minimalist heart pendant, short choker style sitting high on the neck, 14-inch length. 15 inch length. The with a soft pink hue color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,14,3,22]',0.00,'2026-06-20 13:00:50','2026-06-20 13:00:50'),
('bdddd7ac-7513-421d-98cb-d71db31b83fe',NULL,'/uploads/ai_generated/ai_1779698384761.png','A professional macro gallery photograph of a in a dramatic metallic black Pearl Necklace. The piece is made of matching in a dramatic metallic black Pearls, where every single bead is a consistent in a dramatic metallic black hue. classic princess length resting on the collarbone, 18-inch length. 19 inch length. The in a dramatic metallic black color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,15,21,23]',0.00,'2026-05-25 08:39:44','2026-05-25 08:39:44'),
('c327ef0d-979c-49a7-bba5-6f4a3e079538',NULL,'/uploads/ai_generated/ai_1777968481935.png','A professional macro gallery photograph of a blood red crystal Crystal Necklace. The piece is made of matching blood red crystal Crystals, where every single bead is a consistent blood red crystal hue. The item is a single continuous unbroken strand. longer matinee style falling towards the chest, 22-inch length. 22 inch length. The blood red crystal color is vibrant, rich, and highly saturated throughout the entire piece. Perfectly centered on a clean white marble surface. Soft studio lighting emphasizing the blood red crystal textures and lustrous reflections. Sharp focus, 8k resolution, pristine minimalist product photography, no text.','[1,6,20,21,24]',0.00,'2026-05-05 08:08:01','2026-05-05 08:08:01'),
('c373c9f6-56c0-481f-babc-915b443423fd',NULL,'/uploads/ai_generated/ai_1776914753152.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 23 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, caustics, ray-traced reflections, sharp focus,\n    depth of field, jewelry catalog style, shimmering highlights,simple elegant design.','[1,5,15,21,24]',0.00,'2026-04-23 03:25:53','2026-04-23 03:25:53'),
('c99f6f75-0779-49c1-acbe-809814378825',NULL,'/uploads/ai_generated/ai_1776484420898.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, vibrant sky-blue turquoise stone with natural dark veins, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 23 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,16,21,24]',0.00,'2026-04-18 03:53:40','2026-04-18 03:53:40'),
('cb158077-547d-4eb2-87ea-fce25a06c110',NULL,'/uploads/ai_generated/ai_1783232176660.png','A professional macro gallery photograph of a baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting Pearl Necklace. The piece is made of matching baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting Pearls, where every single bead is a consistent baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting hue. large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, silver-plated chain, elegant minimalist jewelry, soft studio lighting, longer matinee style falling towards the chest, 22-inch length, small sterling silver round spacer beads, placed evenly after every 5 beads. 23 inch length. The baroque pearl , irregular organic pearl shape, natural luster and iridescence, soft studio lighting color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,35,33,36,24]',0.00,'2026-07-05 06:16:16','2026-07-05 06:16:16'),
('cd9a3ea7-0d4a-4fd7-ae99-1dcc0fae84b9',NULL,'/uploads/ai_generated/ai_1776510726833.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, vibrant sky-blue turquoise stone with natural dark veins, with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length, 15 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,16,4,22]',0.00,'2026-04-18 11:12:06','2026-04-18 11:12:06'),
('cf4f7d71-4853-40c8-b7b4-2640848f65ef',NULL,'/uploads/ai_generated/ai_1776776651977.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length, 19 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,14,21,23]',0.00,'2026-04-21 13:04:11','2026-04-21 13:04:11'),
('d57219e8-8a11-492a-abf2-e801835d5328',NULL,'/uploads/ai_generated/ai_1776914694745.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 23 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, caustics, ray-traced reflections, sharp focus,\n    depth of field, jewelry catalog style, shimmering highlights,simple elegant design.','[1,5,15,21,24]',0.00,'2026-04-23 03:24:54','2026-04-23 03:24:54'),
('d97ada6f-47ac-47b7-8ac4-ca1ce05f3fe7',NULL,'/uploads/ai_generated/ai_1776777476391.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, short choker style sitting high on the neck, 14-inch length, 15 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,15,21,22]',0.00,'2026-04-21 13:17:56','2026-04-21 13:17:56'),
('de0a544a-f699-4330-b7aa-4c1f42c0bb4d',NULL,'/uploads/ai_generated/ai_1777712436507.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length. 15 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,15,4,22]',0.00,'2026-05-02 09:00:36','2026-05-02 09:00:36'),
('df3b4fab-b5ee-445e-a100-f58eb22ffbb9',NULL,'/uploads/ai_generated/ai_1781895404811.png','A professional macro gallery photograph of a with a soft pink hue Pearl Necklace. The piece is made of matching with a soft pink hue Pearls, where every single bead is a consistent with a soft pink hue hue. featuring a minimalist heart pendant, short choker style sitting high on the neck, 14-inch length. 15 inch length. The with a soft pink hue color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,5,14,3,22]',0.00,'2026-06-19 18:56:44','2026-06-19 18:56:44'),
('e1b841fb-1270-4f84-bb77-a51dc761af1d',NULL,'/uploads/ai_generated/ai_1776496852071.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, with a soft pink hue, featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,14,3,24]',0.00,'2026-04-18 07:20:52','2026-04-18 07:20:52'),
('e29e76be-1597-411b-aab3-a70af54966c0',NULL,'/uploads/ai_generated/ai_1777924129161.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury  single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length. 18 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,15,21,23]',0.00,'2026-05-04 19:48:49','2026-05-04 19:48:49'),
('e6de4df6-9128-4ccd-89df-e479fc21a5b6',NULL,'/uploads/ai_generated/ai_1776482064115_0.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, blood red crystal, featuring a minimalist heart pendant, short choker style sitting high on the neck, 14-inch length, 14 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,20,3,22]',0.00,'2026-04-18 03:14:24','2026-04-18 03:14:24'),
('e77ea2c9-40df-480f-95e8-351cb04923ce',NULL,'/uploads/ai_generated/ai_1776960454061.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length. 23 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,14,4,24]',0.00,'2026-04-23 16:07:34','2026-04-23 16:07:34'),
('e846e5bf-fbf4-4253-a030-5d8217f99132',NULL,'/uploads/ai_generated/ai_1783303178669.png','A macro studio product photograph of a luxury handcrafted Necklace made of with a soft pink hue Pearl, where every single bead is a consistent with a soft pink hue hue with consistent high-end craftsmanship and symmetrical arrangement.. It features a large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish, longer matinee style. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,5,14,33,37,24]',0.00,'2026-07-06 01:59:38','2026-07-06 01:59:38'),
('ea129751-472e-469b-bae7-a5a202606b4d',NULL,'/uploads/ai_generated/ai_1781968804322.png','A professional macro gallery photograph of a deep purple crystal Crystal Necklace. The piece is made of matching deep purple crystal Crystals, where every single bead is a consistent deep purple crystal hue. featuring a minimalist heart pendant, longer matinee style falling towards the chest, 22-inch length. 22 inch length. The deep purple crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,12,3,24]',0.00,'2026-06-20 15:20:04','2026-06-20 15:20:04'),
('ea9dbbae-868c-4aeb-8065-ce40a2d3e2d4',NULL,'/uploads/ai_generated/ai_1783240074539.png','A macro studio product photograph of a luxury handcrafted Necklace made of smooth imperial green jade with a soft waxy sheen Stone, where every single bead is a consistent smooth imperial green jade with a soft waxy sheen hue. It features a green jade egg pendant, polished translucent jade, oval gemstone, sterling silver setting with crystal accents, longer matinee style falling towards the chest, 22-inch length, big silver round jewelry spacer beads, placed evenly after every 2 beads. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,7,18,30,36,24]',0.00,'2026-07-05 08:27:54','2026-07-05 08:27:54'),
('eb7a1ddd-91c8-4423-9af3-d30e9e2303fb',NULL,'/uploads/ai_generated/ai_1781960782296.png','A professional macro gallery photograph of a deep purple crystal Crystal Necklace. The piece is made of matching deep purple crystal Crystals, where every single bead is a consistent deep purple crystal hue. featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. The deep purple crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,12,3,23]',0.00,'2026-06-20 13:06:22','2026-06-20 13:06:22'),
('ebf0269e-6248-436f-a211-c66781678ca6',NULL,'/uploads/ai_generated/ai_1776503601220.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, featuring natural semi-precious stones with unique textures, polished deep black agate stone with a high-gloss finish, simple minimalist style without pendant, longer matinee style falling towards the chest, 22-inch length, 22 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,7,19,21,24]',0.00,'2026-04-18 09:13:21','2026-04-18 09:13:21'),
('f0af360c-b36b-4eb3-98b0-c3d3a6df9928',NULL,'/uploads/ai_generated/ai_1783239813391.png','A macro studio product photograph of a luxury handcrafted Necklace made of smooth imperial green jade with a soft waxy sheen Stone, where every single bead is a consistent smooth imperial green jade with a soft waxy sheen hue. It features a green jade egg pendant, polished translucent jade, oval gemstone, sterling silver setting with crystal accents, longer matinee style falling towards the chest, 22-inch length, medium sized silver round jewelry spacer beads, placed evenly after every 2 beads. Design structure: a clearly visible repeating bead pattern that defines the necklace layout with symmetrical arrangement. If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow. Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style. Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.','[1,7,18,30,36,24]',0.00,'2026-07-05 08:23:33','2026-07-05 08:23:33'),
('f4287a20-a83a-4c89-bc6b-8e1ed9c4e943',NULL,'/uploads/ai_generated/ai_1777923714116.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Crystals, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Crystal texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. simple minimalist style without pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,6,20,21,23]',0.00,'2026-05-04 19:41:54','2026-05-04 19:41:54'),
('f444fdff-5961-436e-85e7-beeda1e50663',NULL,'/uploads/ai_generated/ai_1781960645746.png','A professional macro gallery photograph of a deep purple crystal Crystal Necklace. The piece is made of matching deep purple crystal Crystals, where every single bead is a consistent deep purple crystal hue. featuring a minimalist heart pendant, classic princess length resting on the collarbone, 18-inch length. 19 inch length. The deep purple crystal color is vibrant and saturated. Perfectly centered on a clean white marble surface. Soft studio lighting, sharp focus, 8k resolution. Pristine minimalist product photography. Clean background, no text, no watermarks, no logos, no branding, no letters, no signatures.','[1,6,12,3,23]',0.00,'2026-06-20 13:04:05','2026-06-20 13:04:05'),
('f47f280b-ee34-4a03-b1a7-1cbe831834e0',NULL,'/uploads/ai_generated/ai_1776703735802.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, with a single teardrop pearl focal point, classic princess length resting on the collarbone, 18-inch length, 18 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,14,4,23]',0.00,'2026-04-20 16:48:55','2026-04-20 16:48:55'),
('f5b171bf-2bcd-4cc0-9d63-a5eba3228014',NULL,'/uploads/ai_generated/ai_1776777411332.png','Professional luxury jewelry photography, A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout, simple minimalist style without pendant, short choker style sitting high on the neck, 14-inch length, 15 inch length. \n    Single item, centered composition, macro shot, white marble background, soft studio lighting, \n    8k resolution, photorealistic, no extra layers, simple elegant design.','[1,5,15,21,22]',0.00,'2026-04-21 13:16:51','2026-04-21 13:16:51'),
('fcb58f1d-5c15-4ac8-a538-78a848b2f453',NULL,'/uploads/ai_generated/ai_1776505251951.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, with shimmering crystals, transparent clear crystal, with a single teardrop pearl focal point, classic princess length resting on the collarbone, 18-inch length, 19 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,6,11,4,23]',0.00,'2026-04-18 09:40:51','2026-04-18 09:40:51'),
('fdef42d3-2395-4508-8c81-ca07cf51ade2',NULL,'/uploads/ai_generated/ai_1776447892404_0.png','Professional jewelry photography, a high-quality a high-end jewelry necklace, made of high-luster pearls, in a dramatic metallic black, with a single teardrop pearl focal point, longer matinee style falling towards the chest, 22-inch length, 23 inch length, \n    macro shot, white marble background, soft studio lighting, elegant 8k resolution, highly detailed, \n    photorealistic, luxury aesthetic.','[1,5,15,4,24]',0.00,'2026-04-17 17:44:52','2026-04-17 17:44:52'),
('fec27b7e-1828-4d66-9320-081d878e03ab',NULL,'/uploads/ai_generated/ai_1777914719048.png','A professional high-end jewelry photograph of a single, continuous A realistic luxury single-strand Necklace made entirely of matching Pearls, continuous connected structure, every bead physically linked, pendant securely attached and centered, no floating parts, no broken gaps, natural drape, consistent Pearl texture throughout. \nThe jewelry is a complete, unbroken piece with all components physically connected in a realistic, \nflowing arrangement. with a single teardrop pearl focal point, short choker style sitting high on the neck, 14-inch length. 14 inch length. \nThe item is perfectly centered on a clean, empty white marble surface with no markings or text. \nCaptured with a macro lens, the shot features sharp focus on the textures, \nshimmering highlights, and ray-traced reflections on the metal. \nThe lighting is soft studio quality, creating elegant caustics and a gentle \ndepth of field. The composition is minimalist and sophisticated, \nstyled as a pristine gallery-quality product shot. \nThe background is completely clear and unmarked.','[1,5,14,4,22]',0.00,'2026-05-04 17:11:59','2026-05-04 17:11:59');
/*!40000 ALTER TABLE `ai_generated_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_jewelry_components`
--

DROP TABLE IF EXISTS `ai_jewelry_components`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_jewelry_components` (
  `component_id` int(11) NOT NULL AUTO_INCREMENT,
  `step` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `requirement` varchar(100) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `prompt_fragment` text NOT NULL,
  `image_preview` varchar(255) DEFAULT NULL,
  `price_impact` decimal(10,2) DEFAULT 0.00,
  PRIMARY KEY (`component_id`),
  KEY `fk_component_parent` (`parent_id`),
  CONSTRAINT `fk_component_parent` FOREIGN KEY (`parent_id`) REFERENCES `ai_jewelry_components` (`component_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_jewelry_components`
--

LOCK TABLES `ai_jewelry_components` WRITE;
/*!40000 ALTER TABLE `ai_jewelry_components` DISABLE KEYS */;
INSERT INTO `ai_jewelry_components` VALUES
(1,1,'Necklace','base_type',NULL,NULL,'a high-end necklace','/uploads/ai-option-necklace.jpg',0.00),
(2,1,'Bracelet','base_type',NULL,NULL,'a luxury beaded bracelet','/uploads/ai-option-bracelet.jpg',0.00),
(4,4,'Baroque Pearl Pendant','pendant','Necklace',1,'baroque pearl pendant irregular organic pearl shape, natural luster and iridescence','/uploads/image_file-1782931723429-1934520.png',0.00),
(5,2,'Pearl','material',NULL,1,'made of high-luster pearls','/uploads/ai-option-pearl.jpg',0.00),
(6,2,'Crystal','material',NULL,1,'with shimmering crystals','/uploads/ai-option-crystal.jpg',0.00),
(7,2,'Stone','material',NULL,1,'featuring natural semi-precious stones ','/uploads/ai-option-stones.jpg',0.00),
(11,3,'Clear Crystal','variant','Crystal',6,'transparent clear crystal','/uploads/ai-option-crystal-clear.jpg',0.00),
(12,3,'Amethyst Purple','variant','Crystal',6,'deep purple crystal','/uploads/ai-option-crystal-purple.jpg',0.00),
(13,3,'White','variant','Pearl',5,'in classic iridescent white','/uploads/ai-option-pearl-white.jpg',0.00),
(14,3,'Rose Gold','variant','Pearl',5,'with a soft pink hue','/uploads/ai-option-pearl-rosegold.jpg',0.00),
(15,3,'Tahitian Black','variant','Pearl',5,'in a dramatic metallic black','/uploads/ai-option-pearl-black.jpg',0.00),
(16,3,'Turquoise','variant','Stone',7,'vibrant sky-blue turquoise stone with natural dark veins','/uploads/ai-option-stones-turquoise.jpg',0.00),
(17,3,'Tiger Eye','variant','Stone',7,'golden-brown chatoyant tiger eye stone','/uploads/ai-option-stones-tigereye.jpg',0.00),
(18,3,'Jade','variant','Stone',7,'smooth imperial green jade with a soft waxy sheen','/uploads/ai-option-stones-jade.jpg',0.00),
(19,3,'Black Agate','variant','Stone',7,'polished deep black glossy agate stone ','/uploads/ai-option-stones-agate.jpg',0.00),
(20,3,'Ruby Red','variant','Crystal',6,'blood red crystal','/uploads/ai-option-crystal-red.jpg',0.00),
(21,4,'No Pendant','pendant','Necklace',NULL,'No pendant','/uploads/image_file-1783230097863-402673395.png',0.00),
(22,6,'Choker','style','Necklace',NULL,'short choker style ','/uploads/image_file-1783245184738-310685136.jpg',0.00),
(23,6,'Princess','style','Necklace',NULL,'classic princess length ','/uploads/image_file-1783245359497-659156035.jpg',0.00),
(24,6,'Matinee','style','Necklace',NULL,'longer matinee style','/uploads/image_file-1783245214561-438725429.jpg',0.00),
(30,4,'Jade egg','pendant','Necklace',NULL,'green jade egg pendant, polished translucent jade, oval gemstone, sterling silver setting with crystal accents','/uploads/image_file-1782930229142-524700068.jpg',0.00),
(31,4,'Black agate oval','pendant','Necklace',NULL,'black agate teardrop pendant, ornate antique silver filigree','/uploads/image_file-1782931014993-267415531.png',0.00),
(32,2,'Silver Chain','material',NULL,NULL,'thin silver chain','/uploads/image_file-1782931359374-291220133.png',0.00),
(33,4,'seashell ','pendant','Necklace',NULL,'large oval white mother of pearl shell pendant, natural iridescent nacre surface, polished smooth finish','/uploads/image_file-1782931506684-642124732.png',0.00),
(35,3,'Baroque Pearl','variant','Pearl',NULL,'baroque pearl , irregular organic pearl shape','/uploads/image_file-1782933139653-917133970.png',0.00),
(36,5,'Round silver spacer','pattern',NULL,NULL,'big silver round jewelry spacer beads','/uploads/image_file-1783229911487-893271294.png',0.00),
(37,5,'No Spacer','pattern',NULL,NULL,'no jewelry spacer','/uploads/image_file-1783230130060-483499404.png',0.00),
(38,5,'Flat flower spacer','pattern',NULL,NULL,'silver flat daisy flower jewelry spacer\r\n','/uploads/image_file-1783230369211-116868854.png',0.00);
/*!40000 ALTER TABLE `ai_jewelry_components` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `banners` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `image_url` varchar(500) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `display_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
INSERT INTO `banners` VALUES
(1,'Handcrafted Elegnace, Designed by You','/uploads/banner1.jpg',1,1,'2026-03-21 06:03:33','2026-03-21 16:12:42'),
(2,'Create Your Own Unique Piece','/uploads/banner2.jpg',1,2,'2026-03-21 06:03:33','2026-03-21 16:12:42'),
(3,'Crafted with Precision and Care','/uploads/banner3.jpg',1,3,'2026-03-21 06:03:33','2026-03-21 16:16:10');
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `cart_item_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `size` varchar(255) DEFAULT NULL,
  `customization` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`customization`)),
  `price_at_addition` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`cart_item_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=126 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES
(12,7,3,1,NULL,NULL,0.00),
(59,8,2,1,NULL,'{\"size\":\"19\",\"color\":\"#F6E7B2\"}',184.99),
(124,4,3,1,NULL,'{}',34.99),
(125,4,26,1,NULL,'{\"size\":\"18.00\"}',133.00);
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customization_options`
--

DROP TABLE IF EXISTS `customization_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `customization_options` (
  `option_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `option_name` varchar(255) NOT NULL,
  `option_type` enum('list','range') DEFAULT 'list',
  `is_active` tinyint(1) DEFAULT 1,
  `range_min` decimal(10,2) DEFAULT NULL,
  `range_max` decimal(10,2) DEFAULT NULL,
  `range_step` decimal(10,2) DEFAULT 1.00,
  `default_value` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`option_id`),
  KEY `fk_product_customization` (`product_id`),
  CONSTRAINT `fk_product_customization` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customization_options`
--

LOCK TABLES `customization_options` WRITE;
/*!40000 ALTER TABLE `customization_options` DISABLE KEYS */;
INSERT INTO `customization_options` VALUES
(1,1,'Size','list',1,NULL,NULL,1.00,0.00),
(4,2,'Color','list',1,NULL,NULL,1.00,NULL),
(8,2,'Size','range',1,14.00,30.00,1.00,16.00),
(9,9,'Size','range',1,10.50,30.50,1.00,18.50),
(19,4,'Size','range',1,5.00,9.00,1.00,5.00),
(59,25,'Size','range',1,15.00,28.00,1.00,18.00),
(60,26,'Size','range',1,15.00,30.00,1.00,18.00),
(63,7,'Size','range',1,8.00,12.00,1.00,10.00),
(66,8,'Size','range',1,15.00,50.00,1.00,17.00),
(68,22,'Size','range',1,14.00,30.00,1.00,18.00);
/*!40000 ALTER TABLE `customization_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `option_values`
--

DROP TABLE IF EXISTS `option_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `option_values` (
  `value_id` int(11) NOT NULL AUTO_INCREMENT,
  `option_id` int(11) NOT NULL,
  `value_label` varchar(255) NOT NULL,
  `visual_value` varchar(255) DEFAULT NULL,
  `price_modifier` decimal(10,2) DEFAULT 0.00,
  `is_active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`value_id`),
  KEY `fk_option_parent` (`option_id`),
  CONSTRAINT `fk_option_parent` FOREIGN KEY (`option_id`) REFERENCES `customization_options` (`option_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `option_values`
--

LOCK TABLES `option_values` WRITE;
/*!40000 ALTER TABLE `option_values` DISABLE KEYS */;
INSERT INTO `option_values` VALUES
(6,4,'White ','#E5E4E2',0.00,1),
(7,4,'Gold','#F6E7B2',0.00,1),
(8,4,'Rose Gold','#D4A5A5',0.00,1),
(9,8,'14','14',0.00,1),
(10,8,'30','30',0.00,1),
(11,8,'16','16',0.00,1),
(22,1,'6','6',0.00,1),
(23,1,'7','7',0.00,1),
(24,1,'8','8',0.00,1),
(25,1,'9','9',0.00,1);
/*!40000 ALTER TABLE `option_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `size` varchar(50) DEFAULT NULL,
  `customization` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`customization`)),
  `price_at_purchase` decimal(10,2) NOT NULL,
  `createdAt` datetime DEFAULT current_timestamp(),
  `updatedAt` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_items_product` (`product_id`),
  KEY `fk_items_order` (`order_id`),
  CONSTRAINT `fk_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES
(1,5,2,1,NULL,NULL,149.50,'2026-03-26 19:29:07','2026-03-26 19:29:07'),
(2,5,3,1,NULL,NULL,29.00,'2026-03-26 19:29:07','2026-03-26 19:29:07'),
(3,6,2,1,NULL,NULL,149.50,'2026-03-26 19:29:31','2026-03-26 19:29:31'),
(4,6,3,1,NULL,NULL,29.00,'2026-03-26 19:29:31','2026-03-26 19:29:31'),
(5,7,1,2,NULL,NULL,199.99,'2026-03-27 15:13:52','2026-03-27 15:13:52'),
(6,8,3,1,NULL,NULL,29.00,'2026-03-27 18:12:07','2026-03-27 18:12:07'),
(7,8,2,1,NULL,NULL,149.50,'2026-03-27 18:12:07','2026-03-27 18:12:07'),
(8,9,2,2,NULL,NULL,149.50,'2026-04-02 15:36:52','2026-04-02 15:36:52'),
(9,9,1,1,NULL,NULL,199.99,'2026-04-02 15:36:52','2026-04-02 15:36:52'),
(10,10,2,1,NULL,NULL,149.50,'2026-04-04 10:52:41','2026-04-04 10:52:41'),
(11,10,2,1,NULL,NULL,149.50,'2026-04-04 10:52:41','2026-04-04 10:52:41'),
(12,11,2,1,NULL,NULL,149.50,'2026-04-04 10:57:38','2026-04-04 10:57:38'),
(13,11,2,1,NULL,NULL,149.50,'2026-04-04 10:57:38','2026-04-04 10:57:38'),
(14,15,2,1,NULL,NULL,149.50,'2026-04-04 11:03:48','2026-04-04 11:03:48'),
(15,15,2,1,NULL,NULL,179.50,'2026-04-04 11:03:48','2026-04-04 11:03:48'),
(16,16,1,1,NULL,NULL,199.99,'2026-04-04 12:40:13','2026-04-04 12:40:13'),
(17,17,1,1,NULL,NULL,199.99,'2026-04-04 12:40:57','2026-04-04 12:40:57'),
(18,18,1,1,'6',NULL,199.99,'2026-04-04 14:38:42','2026-04-04 14:38:42'),
(19,18,2,1,'18',NULL,159.50,'2026-04-04 14:38:42','2026-04-04 14:38:42'),
(20,19,2,1,'16',NULL,149.50,'2026-04-04 14:40:28','2026-04-04 14:40:28'),
(21,20,2,1,'28',NULL,209.50,'2026-04-05 10:03:19','2026-04-05 10:03:19'),
(22,20,2,1,'25',NULL,194.50,'2026-04-05 10:03:19','2026-04-05 10:03:19'),
(23,20,1,1,'Size 6',NULL,199.99,'2026-04-05 10:03:19','2026-04-05 10:03:19'),
(24,21,2,1,'28',NULL,209.50,'2026-04-05 15:49:47','2026-04-05 15:49:47'),
(25,21,2,1,'25',NULL,194.50,'2026-04-05 15:49:47','2026-04-05 15:49:47'),
(26,21,1,1,'Size 6',NULL,199.99,'2026-04-05 15:49:47','2026-04-05 15:49:47'),
(27,22,1,1,'7',NULL,199.99,'2026-04-05 15:59:14','2026-04-05 15:59:14'),
(28,23,2,1,NULL,NULL,179.50,'2026-04-07 15:15:32','2026-04-07 15:15:32'),
(29,24,2,1,NULL,'\"{\\\"size\\\":\\\"20\\\",\\\"color\\\":\\\"Gold\\\"}\"',169.50,'2026-04-07 15:46:00','2026-04-07 15:46:00'),
(30,25,2,1,NULL,'\"{\\\"size\\\":\\\"19\\\",\\\"color\\\":\\\"Gold\\\"}\"',164.50,'2026-04-07 16:03:23','2026-04-07 16:03:23'),
(31,26,2,1,NULL,'\"{\\\"size\\\":\\\"29\\\",\\\"color\\\":\\\"Rose Gold\\\"}\"',214.50,'2026-04-07 16:38:25','2026-04-07 16:38:25'),
(32,27,1,1,NULL,'\"{\\\"size\\\":\\\"5\\\",\\\"color\\\":\\\"\\\"}\"',199.99,'2026-04-07 16:42:04','2026-04-07 16:42:04'),
(33,28,2,1,NULL,'\"{\\\"size\\\":\\\"23\\\",\\\"color\\\":\\\"#D4A5A5\\\"}\"',184.50,'2026-04-08 06:20:45','2026-04-08 06:20:45'),
(34,29,2,1,NULL,'\"{\\\"size\\\":\\\"16\\\"}\"',149.50,'2026-04-08 06:28:38','2026-04-08 06:28:38'),
(35,29,2,1,NULL,'\"{\\\"size\\\":\\\"18\\\"}\"',159.50,'2026-04-08 06:28:38','2026-04-08 06:28:38'),
(36,29,2,1,NULL,'\"{\\\"size\\\":\\\"16\\\",\\\"color\\\":\\\"#F6E7B2\\\"}\"',149.50,'2026-04-08 06:28:38','2026-04-08 06:28:38'),
(37,30,2,1,NULL,'\"{\\\"size\\\":\\\"16\\\"}\"',149.50,'2026-04-08 06:29:20','2026-04-08 06:29:20'),
(38,30,2,1,NULL,'\"{\\\"size\\\":\\\"18\\\"}\"',159.50,'2026-04-08 06:29:20','2026-04-08 06:29:20'),
(39,30,2,1,NULL,'\"{\\\"size\\\":\\\"16\\\",\\\"color\\\":\\\"#F6E7B2\\\"}\"',149.50,'2026-04-08 06:29:20','2026-04-08 06:29:20'),
(40,31,2,1,NULL,'\"{\\\"size\\\":\\\"19\\\",\\\"color\\\":\\\"#F6E7B2\\\"}\"',184.99,'2026-04-13 06:55:35','2026-04-13 06:55:35'),
(41,32,1,1,NULL,'\"{\\\"size\\\":\\\"5\\\"}\"',59.99,'2026-04-13 07:17:12','2026-04-13 07:17:12'),
(42,32,1,1,NULL,'\"{\\\"size\\\":\\\"6\\\"}\"',59.99,'2026-04-13 07:17:12','2026-04-13 07:17:12'),
(43,32,2,1,NULL,'\"{\\\"size\\\":\\\"20\\\",\\\"color\\\":\\\"#F6E7B2\\\"}\"',189.99,'2026-04-13 07:17:12','2026-04-13 07:17:12'),
(44,32,2,1,NULL,'\"{\\\"size\\\":\\\"16\\\"}\"',169.99,'2026-04-13 07:17:12','2026-04-13 07:17:12'),
(45,33,1,2,NULL,'\"{\\\"size\\\":\\\"6\\\"}\"',59.99,'2026-04-24 09:02:30','2026-04-24 09:02:30'),
(46,34,1,2,NULL,'\"{\\\"size\\\":\\\"6\\\"}\"',59.99,'2026-04-24 14:14:38','2026-04-24 14:14:38'),
(47,35,1,2,NULL,'\"{\\\"size\\\":\\\"6\\\"}\"',59.99,'2026-04-24 14:17:43','2026-04-24 14:17:43'),
(48,36,2,1,NULL,'\"{\\\"size\\\":\\\"21\\\",\\\"color\\\":\\\"#D4A5A5\\\"}\"',194.99,'2026-05-16 16:10:20','2026-05-16 16:10:20'),
(49,36,5,1,NULL,'\"{}\"',45.00,'2026-05-16 16:10:20','2026-05-16 16:10:20'),
(50,36,4,1,NULL,'\"{}\"',89.99,'2026-05-16 16:10:20','2026-05-16 16:10:20'),
(51,37,6,2,NULL,'\"{}\"',67.00,'2026-06-26 11:56:14','2026-06-26 11:56:14'),
(52,37,2,1,NULL,'\"{\\\"size\\\":\\\"24\\\"}\"',169.99,'2026-06-26 11:56:14','2026-06-26 11:56:14'),
(53,38,8,1,NULL,'\"{\\\"size\\\":\\\"17.00\\\"}\"',88.00,'2026-06-26 12:04:52','2026-06-26 12:04:52'),
(54,38,9,1,NULL,'\"{\\\"size\\\":\\\"18.50\\\"}\"',45.00,'2026-06-26 12:04:52','2026-06-26 12:04:52'),
(55,39,26,1,NULL,'\"{\\\"size\\\":\\\"18.00\\\"}\"',133.00,'2026-06-26 13:33:49','2026-06-26 13:33:49'),
(56,40,22,1,NULL,'\"{\\\"size\\\":\\\"21\\\"}\"',273.00,'2026-06-26 13:36:21','2026-06-26 13:36:21'),
(57,41,2,1,NULL,'\"{\\\"size\\\":\\\"16.00\\\"}\"',169.99,'2026-06-27 16:52:21','2026-06-27 16:52:21'),
(58,42,25,1,NULL,'\"{\\\"size\\\":\\\"18.00\\\"}\"',179.00,'2026-06-30 03:44:15','2026-06-30 03:44:15'),
(59,43,25,2,NULL,'\"{\\\"size\\\":\\\"18.00\\\"}\"',179.00,'2026-06-30 05:41:26','2026-06-30 05:41:26'),
(60,44,22,2,NULL,'\"{\\\"size\\\":\\\"18.00\\\"}\"',234.00,'2026-06-30 05:42:36','2026-06-30 05:42:36'),
(61,45,9,1,NULL,'\"{\\\"size\\\":\\\"18.50\\\"}\"',45.00,'2026-06-30 05:55:27','2026-06-30 05:55:27'),
(62,46,8,1,NULL,'\"{\\\"size\\\":\\\"17.00\\\"}\"',88.00,'2026-06-30 06:03:22','2026-06-30 06:03:22'),
(63,47,22,1,NULL,'\"{\\\"size\\\":\\\"18.00\\\"}\"',234.00,'2026-06-30 07:29:38','2026-06-30 07:29:38'),
(64,47,9,1,NULL,'\"{\\\"size\\\":\\\"18.50\\\"}\"',45.00,'2026-06-30 07:29:38','2026-06-30 07:29:38'),
(65,48,6,1,NULL,'\"{}\"',47.99,'2026-06-30 07:55:11','2026-06-30 07:55:11'),
(66,49,8,1,NULL,'\"{\\\"size\\\":\\\"17.00\\\"}\"',88.00,'2026-06-30 08:02:22','2026-06-30 08:02:22'),
(67,50,3,2,NULL,'\"{}\"',34.99,'2026-06-30 08:32:07','2026-06-30 08:32:07'),
(68,51,2,1,NULL,'\"{\\\"size\\\":\\\"25\\\",\\\"color\\\":\\\"#F6E7B2\\\"}\"',265.61,'2026-07-06 01:57:18','2026-07-06 01:57:18'),
(69,51,1,1,NULL,'\"{\\\"size\\\":\\\"7\\\"}\"',59.99,'2026-07-06 01:57:18','2026-07-06 01:57:18');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `order_status` enum('pending','paid','in-progress','cancelled','completed') DEFAULT 'pending',
  `stripe_session_id` varchar(255) DEFAULT NULL,
  `createdAt` datetime DEFAULT current_timestamp(),
  `updatedAt` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`order_id`),
  KEY `fk_order_user` (`user_id`),
  CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES
(5,4,178.50,'pending','cs_test_b1FjXKcg0lP8HizUqzeruMJS9iO7a5nQUVVWtpb1nyS5hgVIXHLqPDn64E','2026-03-26 19:29:07','2026-03-26 19:29:07'),
(6,4,178.50,'pending','cs_test_b15ecwTUcZh0owCMbst2x9H89BpEpuTyIoiJinNeN3mhqX8xvp5F4OKAKP','2026-03-26 19:29:31','2026-03-26 19:29:31'),
(7,4,399.98,'paid','cs_test_a1vxsU8X6Z0YKdxlwxA5a3ticKhHXmDTwMFEOEBd3TXZmIY4Z4yQ99Abxy','2026-03-27 15:13:52','2026-03-27 16:55:11'),
(8,4,178.50,'paid','cs_test_b1g3M4vdVWZtQWDIvNnXQUDMZLSjnXHLMn4Pj8lASIoOUOqhHov3qqnIW1','2026-03-27 18:12:07','2026-03-27 18:13:09'),
(9,4,498.99,'paid','cs_test_b1u9UDrQ3QJGWnOMWTruNiZy2iMcLpMmiJHtn5Y9CWmQtNN1xGBso7WbrC','2026-04-02 15:36:52','2026-04-02 15:38:34'),
(10,4,299.00,'pending','cs_test_b19JSBQwA2DYM1prDQHKe62NzQ6qpcARPgJyI6HJpAjTYKkAv56sAbwkvL','2026-04-04 10:52:41','2026-04-04 10:52:41'),
(11,4,314.00,'paid','cs_test_b1bh5yyKkmyHjlELCqUqKTelasJqWK06R68PxuEzk0YQPzdvxLMwHNH43U','2026-04-04 10:57:38','2026-04-04 10:57:52'),
(15,4,329.00,'paid','cs_test_b1EqlIpYlyNvcRdeT5dAEVWXWbv7BgNWHMFiP9AdjetkTc7Waco4HqpP39','2026-04-04 11:03:48','2026-04-04 11:03:59'),
(16,4,199.99,'pending','cs_test_a1yAJlLbNplhgfV7mc9vRApG9slqLkFs7rsvdtOxtKNctgj6ySZT16b2K1','2026-04-04 12:40:13','2026-04-04 12:40:13'),
(17,4,199.99,'paid','cs_test_a1hgshMp3iac37PrcNGYJI7dvjVIj1ytjKOOd96JIizvGuKMQfH9FldKbm','2026-04-04 12:40:57','2026-04-04 12:42:00'),
(18,4,359.49,'paid','cs_test_b16KdBkJvH8GteNlekfMbd5dPYa3yUB1Xqn7cSJo50zpbrPdOzXzKRxs67','2026-04-04 14:38:42','2026-04-04 14:38:54'),
(19,4,149.50,'pending','cs_test_a1k3WOJks2UN8SDjyIhjlgVXLcHAFJnVuqj5tSiWTp4NL11T8YpEisnHpK','2026-04-04 14:40:28','2026-04-04 14:40:28'),
(20,4,603.99,'paid','cs_test_b1qrfOMbL1wuKedhJ1wl4sZVPFYTz5ePCBHwWEQDyD0MNlHzhv3FXXvIzS','2026-04-05 10:03:19','2026-06-29 18:37:34'),
(21,4,603.99,'paid','cs_test_b1iPIAnsC7wvDB9dANnpnjkpPblXQkA0nPiUVa2oERTzopGFhNPqzbwOoK','2026-04-05 15:49:47','2026-04-05 15:50:00'),
(22,4,199.99,'paid','cs_test_a1AvKGtNCGmJj0JicnFdXhEAc4MJabi168idn6fAd2goIrYW1aB7wMW9d3','2026-04-05 15:59:14','2026-04-05 15:59:25'),
(23,4,179.50,'paid','cs_test_a1FtpdAtuwlloADhnjRSWFDGO8tQmiYYIj9L7bXtVzHcLRnmBbr2uSSwqe','2026-04-07 15:15:32','2026-04-07 15:15:48'),
(24,4,169.50,'paid','cs_test_a1tbw1JMVijNRtHiWyy0bpQGCN9gc1GiCb9SYoL9c06z4uykm5wk075dM0','2026-04-07 15:46:00','2026-04-07 15:46:13'),
(25,4,164.50,'paid','cs_test_a1ANUXf0lWwJuH9PaQUk9vfXqTxOIzew2fH53b3Jm2LnavAa50yIZN7Ldq','2026-04-07 16:03:23','2026-04-07 16:03:37'),
(26,4,214.50,'paid','cs_test_a1evp46z5J4IIGp5R9LYkSQUwbQx6gKKp2YLeO8k6Mlj39pIcESOGy8WY2','2026-04-07 16:38:25','2026-04-07 16:38:38'),
(27,4,199.99,'paid','cs_test_a1DPfwbTJkLkvqoRxQd2kuXCZeicOmuTvv2dOOMae86V75KBq2xX2Oyvfj','2026-04-07 16:42:04','2026-04-07 16:42:16'),
(28,4,184.50,'paid','cs_test_a1OTr794mFJT41fNgXjkvi1Xjitnv3IBl4II1pUxdmBufgBPKkk0vQzUDD','2026-04-08 06:20:45','2026-04-08 06:20:58'),
(29,4,458.50,'cancelled','cs_test_b1eMHay9z64zIWUdfIKycTuRwPjRBEQXYrNfgnuksBZcZQChBZmUCxBwO8','2026-04-08 06:28:38','2026-06-01 15:09:47'),
(30,4,458.50,'paid','cs_test_b1XjN9J6GnRp40ONHPkYIzKAIBdHtunL9EPqEQ1hxITPP5003Cjiv32whu','2026-04-08 06:29:20','2026-04-08 06:29:55'),
(31,8,184.99,'pending','cs_test_a1zbt5lkMrSMJQeFAM02qgUW9YBBkq9oLrQVQR3Uaj3Gon2EbT5VsE1u8o','2026-04-13 06:55:35','2026-04-13 06:55:35'),
(32,9,479.96,'in-progress','cs_test_b1ZfflrEvSuFC6FOm33PuWcZmlu7Jb4CBoAw9RGVo9xd7K0s2QttFBRFhv','2026-04-13 07:17:12','2026-06-02 08:02:53'),
(33,4,119.98,'cancelled','cs_test_a1KDy3gD1Fr1HncSZLUOpoBcyIkeEoPQKGTzbKjzYMThAktEvsTfPSD33r','2026-04-24 09:02:30','2026-06-01 15:17:09'),
(34,4,119.98,'cancelled','cs_test_a1ygkDIFMZaj3A4I4FUIYyYzoy0hAOVizuWphvmlk41WYgI9zg8Q97JtuQ','2026-04-24 14:14:38','2026-06-02 08:02:44'),
(35,4,119.98,'cancelled','cs_test_a10mzcOSLyB6J6xnY9txHb3TbtpHtAjPVK5JbVbqy1J85lHlGPW6cw8tZM','2026-04-24 14:17:43','2026-06-02 08:02:37'),
(36,4,329.98,'paid','cs_test_b1chJEVBMnD6EA8vCpImlsnutKsf6RJYTMxkkOVU9MjoVKsFibYc5t1EnH','2026-05-16 16:10:20','2026-06-02 08:15:38'),
(37,4,303.99,'paid','cs_test_b1t8CKNfpN81tVoWm5woxna7SRcAr8HhyBrJfzw9YtQtBEs8hugWluohhZ','2026-06-26 11:56:14','2026-06-26 11:56:28'),
(38,4,133.00,'paid','cs_test_b1nxQ7YeWJdg94pTjbo0Cz2ggUut6IMLrHwDEvHK7zxVkSFtOBdX7eUjDm','2026-06-26 12:04:52','2026-06-26 12:05:02'),
(39,4,133.00,'in-progress','cs_test_a1oTbKYWnogvwKdmmpXRvJCZ0mzmZCxTMqtVvaOJVWAkCb56t5E8wpBvJQ','2026-06-26 13:33:49','2026-06-27 09:49:49'),
(40,4,273.00,'paid','cs_test_a1ikz848mwNSjbRxBwRFvF6XO45CBKMirrtsNSsoF9pWBf7xwsQCYWnAig','2026-06-26 13:36:21','2026-06-26 13:36:30'),
(41,4,169.99,'paid','cs_test_a1K2rLCpsyzVEV89xAY3VQl61WQQJEafMH9Q893atiC3Y2mbNSX5dszfwU','2026-06-27 16:52:21','2026-06-27 16:52:41'),
(42,4,179.00,'pending','cs_test_a1zPnmUwrKLs6YQLQ1fMTOYlB7UIa15RFO7Bf1wdCCIqhq0CFohAw9eiwj','2026-06-30 03:44:15','2026-06-30 03:44:15'),
(43,4,358.00,'pending','cs_test_a1Rxv2V783jWjCi9nY1biBqnvkN6IpZq6L34JwxurC0L0gb0sPLwyaR7qI','2026-06-30 05:41:26','2026-06-30 05:41:26'),
(44,4,468.00,'pending','cs_test_a1iebSF2WRC0sQUAnVBxETbN0kLerj3nEnkQHHhG4XRusktgEXmtdwp6dA','2026-06-30 05:42:36','2026-06-30 05:42:36'),
(45,4,45.00,'pending','cs_test_a14HnjoKNzedVvWAuv3IpeIYANAzqSvSWRc35PbPlJivgmwCVcUNA8WegE','2026-06-30 05:55:27','2026-06-30 05:55:27'),
(46,4,88.00,'pending','cs_test_a1RbPaWsepukVooC0n5eMsKX2m2HBjYGHmYYNLHnDUweMj0ImqKrZ4Nfng','2026-06-30 06:03:22','2026-06-30 06:03:22'),
(47,4,279.00,'paid','cs_test_b1iCg3TJ0uHTHTP2c4sauSMWRMv5QWf40VWUqnk3HnD2lP6Om3uFuJyTPf','2026-06-30 07:29:38','2026-06-30 07:29:42'),
(48,4,47.99,'in-progress','cs_test_a1CtBrCZPGegLyHKNMZkPaA7H9nZxFSHlqmpShmCsexiQIUeKbmbb26L5n','2026-06-30 07:55:11','2026-07-01 18:58:22'),
(49,4,88.00,'paid','cs_test_a1Q4gvEasbSuye56h9KG7o0lqxlEJMWEgjI228BMazwz6cCFpPPZCHYkuW','2026-06-30 08:02:22','2026-06-30 08:02:22'),
(50,4,69.98,'paid','cs_test_a1N8wDKNfoYReP49rrrtl3aYXcOQaLkNLwsNMbRs7BEuSf8p7zJKV0vGy7','2026-06-30 08:32:07','2026-06-30 08:32:07'),
(51,4,325.60,'completed','cs_test_b1amxgory3rOgB01aMYvv9Ua0VaOLdi3etACjW4ICMp7dBboZ0MCjapQdT','2026-07-06 01:57:18','2026-07-06 02:07:31');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `product_desc` text DEFAULT NULL,
  `product_image` varchar(255) DEFAULT NULL,
  `product_availability` tinyint(1) DEFAULT 1,
  `product_type` varchar(100) DEFAULT NULL,
  `product_material` varchar(100) DEFAULT NULL,
  `is_customisable` tinyint(1) DEFAULT 0,
  `product_size` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`product_size`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES
(1,'Pearl Silver Plated Ring',59.99,'A timeless ring featuring a lustrous pearl set on a sleek silver-plated band. Perfect for adding a touch of elegance to any outfit.','/uploads/pearl_ring.jpg',1,'ring','pearl',1,'[\"5\", \"6\", \"7\", \"8\"]','2026-03-22 04:12:37','2026-05-21 17:44:56'),
(2,'Fresh Water Pearl Necklace',169.99,'A classic necklace crafted with genuine freshwater pearls, offering natural beauty and a graceful shine for everyday wear or special occasions.','/uploads/necklace.jpg',1,'necklace','pearl',1,'[\"14\",\"30\",\"16\"]','2026-03-22 04:12:37','2026-05-19 17:53:07'),
(3,'Pearl Earrings',34.99,'Elegant pearl earrings designed to complement any style, delivering a refined and sophisticated look with their soft, radiant glow.','/uploads/earrings.jpg',1,'Earrings',NULL,0,NULL,'2026-03-22 04:12:37','2026-07-05 18:44:43'),
(4,'Fresh Water Pearl Bracelet',89.99,'A delicate bracelet made with genuine freshwater pearls, combining simplicity and charm for a subtle yet stylish accessory.','/uploads/bracelet.jpg',1,'bracelet',NULL,1,NULL,'2026-03-22 04:12:37','2026-04-08 07:37:36'),
(5,'Pearl Pendant',45.00,'A minimalist pearl pendant that highlights the beauty of a single lustrous pearl, perfect for layering or wearing on its own.','/uploads/pendant.jpg',1,'pendant',NULL,0,NULL,'2026-03-22 04:12:37','2026-04-08 07:37:36'),
(6,'Shell Bracelet',47.99,'Bring a touch of coastal charm to your style with our Shell Bracelet, crafted with natural shell elements that reflect the beauty of the sea. Each piece features smooth, lightweight shells arranged in a delicate design, offering a relaxed yet elegant look. Perfect for everyday wear or beach-inspired outfits, this bracelet adds a fresh, tropical vibe to your accessory collection. A timeless piece that captures the essence of ocean-inspired beauty.','/uploads/product_image-1780134039194-905861084.png',1,'Bracelet','Shell',0,NULL,'2026-05-17 17:50:09','2026-05-30 09:40:39'),
(7,'Test product edit',68.99,'product 2 desc edit','/uploads/product_image-1780134575155-961356015.png',0,'Bracelet','pearl',1,'[\"22\"]','2026-05-18 13:41:46','2026-05-31 08:18:24'),
(8,'Tiger Eye necklaces',88.00,'A naturally striking gemstone known for its rich golden-brown tones and captivating light-reflecting bands. Each stone showcases a unique chatoyancy effect, creating a subtle shimmer that shifts with movement. Set in a refined pendant or beaded design, this piece blends earthy elegance with modern sophistication, making it perfect for everyday wear or special occasions. A timeless accessory that adds warmth, depth, and character to any outfit.','/uploads/product_image-1779211757595-142373234.jpg',1,'Necklace','Stone',1,NULL,'2026-05-18 14:31:12','2026-05-31 08:37:58'),
(9,'Turqoise bracelet',45.00,'This captivating bracelet features polished, robin\'s-egg blue turquoise stones set in gleaming sterling silver. Showcasing a unique natural matrix, each bead offers a soothing vibe. Perfect for stacking or wearing solo, it brings an elegant, earthy pop of color to any outfit.','/uploads/product_image-1779183101375-794903819.jpg',1,'Bracelet','stone',1,NULL,'2026-05-19 09:31:41','2026-05-21 17:46:53'),
(22,'test add 67',234.00,'test','/uploads/product_image-1780134101876-420914623.png',1,'Necklace','stone',1,NULL,'2026-05-29 04:31:54','2026-07-05 17:33:59'),
(25,'Flat Fresh Water Pearl Necklace',179.00,'Flat Fresh Water Pearl Necklace','/uploads/product_image-1780134154921-990353995.png',1,'Necklace','pearl',1,NULL,'2026-05-29 04:43:15','2026-05-30 09:42:34'),
(26,'Turquoise Fresh Water Pearl Necklace ',133.00,'Featuring lustrous freshwater pearls paired with vibrant turquoise accents for a timeless yet refreshing look. The delicate combination of natural pearls and calming turquoise tones creates a graceful accessory that complements both casual and formal outfits. Carefully crafted for comfort and sophistication, this necklace adds a touch of charm, serenity, and modern luxury to any jewelry collection.','/uploads/product_image-1780134227739-802948756.png',1,'Necklace','stone',1,NULL,'2026-05-29 04:46:18','2026-05-30 09:43:47');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rotating_images`
--

DROP TABLE IF EXISTS `rotating_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rotating_images` (
  `image_id` int(11) NOT NULL AUTO_INCREMENT,
  `image_path` varchar(500) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`image_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rotating_images`
--

LOCK TABLES `rotating_images` WRITE;
/*!40000 ALTER TABLE `rotating_images` DISABLE KEYS */;
INSERT INTO `rotating_images` VALUES
(1,'/uploads/aiimg01.jpg','AI-Rotate-Pearl necklace',1,1,'2026-04-12 17:26:10'),
(2,'/uploads/aiimg02.jpg','AI-Rotate-Tiger eye necklace',2,1,'2026-04-12 17:26:10'),
(3,'/uploads/aiimg03.jpg','AI-Rotate-Crystal bracelet',3,1,'2026-04-12 17:26:10'),
(4,'/uploads/aiimg04.jpg','AI-Rotate-Turquoise bracelet',4,1,'2026-04-12 17:26:10'),
(5,'/uploads/aiimg05.jpg','AI-Rotate-Jade pendant',5,1,'2026-04-12 17:26:10');
/*!40000 ALTER TABLE `rotating_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone_no` varchar(20) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'JC','kwekjiacong@gmail.com','','0105032950','customer'),
(2,'Quan',NULL,NULL,NULL,NULL),
(3,'Stella','pearlcryst@yahoo.com',NULL,'0173339280','admin'),
(4,'JC','jc@gmail.com','$2b$10$HvOovFrzoMW0lYjVrYZpz.qnSUW0HxNY.VXav0w47mMr3a.tWSCCS','0102345678','customer'),
(5,'pat','xin@gmail.com','$2b$10$gNMk5lEflBaJxBEQLiDPYu/tCG1QBdr37w8HA89fuXZecq/pb.eEG','0162163003','customer'),
(6,'pat','yx@gmail.com','$2b$10$799eZTpUBP/bLvs7OFQqGOOHzFaOjpeCUpInyKSMVqj4peNxbnpoS','0162163003','customer'),
(7,'Yoon Xin','pat@gmail.com','$2b$10$evhZDoM/NmsDHVy97/QccOxFJokkFwVuuM0M7DgvakTyqqpUhh/YW','0162163003','customer'),
(8,'quan','quan@gmail.com','$2b$10$TVCbRXUFYtbPnYpaqriaiehsHIn16Lh7MdrIEptHV.WTR1inR5gxG','0123456789','customer'),
(9,'kew','kew@gmail.com','$2b$10$P6fuTROQJnyDLKUPxArGBe3GlVwvYFhVKlF0pfUbKGIp9vhuxNhWu','0123456789','customer'),
(10,'kai','kai@gmail.com','$2b$10$TTtsGH33TBi98qPHMGqmxex5oGEp1U33y6FdHzm8idb2kRgNJTer6','0123456789','customer'),
(11,'JC Admin','jcAdmin@gmail.com','$2b$10$FQwxh62Ayucd7TWatn2cbetvx5tkzyaXqn7xohNJsRXxRmOh0aB8G','01050329509','admin'),
(12,'Tester','tester@gmail.com','$2b$10$DROURDcuILeFw3b141/1V.l.7kOwOrMjXcrO9c0MQM6F8kBdzEgbu','010 234 5678','customer');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-05 21:31:05
