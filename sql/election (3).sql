-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 06, 2025 at 12:34 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `election`
--

-- --------------------------------------------------------

--
-- Table structure for table `ac_master`
--

CREATE TABLE `ac_master` (
  `id` int(11) NOT NULL,
  `ac_name` varchar(100) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_master`
--

INSERT INTO `ac_master` (`id`, `ac_name`, `district`) VALUES
(1, '1. Valmiki Nagar', 'PASCHIM CHAMPARAN'),
(2, '2. Ramnagar (SC)', 'PASCHIM CHAMPARAN'),
(3, '3. Narkatiaganj', 'PASCHIM CHAMPARAN'),
(4, '4. Bagaha', 'PASCHIM CHAMPARAN'),
(5, '5. Lauriya', 'PASCHIM CHAMPARAN'),
(6, '6. Nautan', 'PURVI CHAMPARAN'),
(7, '7. Chanpatia', 'PURVI CHAMPARAN'),
(8, '8. Bettiah', 'PURVI CHAMPARAN'),
(9, '9. Sikta', 'PURVI CHAMPARAN'),
(10, '10. Raxaul', 'PURVI CHAMPARAN'),
(11, '11. Sugauli', 'PURVI CHAMPARAN'),
(12, '13. Harsidhi (SC)', 'PURVI CHAMPARAN'),
(13, '14. Govindganj', 'PURVI CHAMPARAN'),
(14, '15. Kesaria', 'PURVI CHAMPARAN'),
(15, '16. Kalyanpur', 'PURVI CHAMPARAN'),
(16, '17. Pipra', 'PURVI CHAMPARAN'),
(17, '19. Motihari', 'PURVI CHAMPARAN'),
(18, '20. Chiraia', 'PURVI CHAMPARAN'),
(19, '21. Dhaka', 'PURVI CHAMPARAN'),
(20, '22. Sheohar', 'SHEOHAR'),
(21, '23. Riga', 'SITAMARHI'),
(22, '24. Bathnaha (SC)', 'SITAMARHI'),
(23, '25. Parihar', 'SITAMARHI'),
(24, '27. Bajpatti', 'SITAMARHI'),
(25, '28. Sitamarhi', 'SITAMARHI'),
(26, '29. Runnisaidpur', 'SITAMARHI'),
(27, '30. Belsand', 'SITAMARHI'),
(28, '31. Harlakhi', 'MADHUBANI'),
(29, '32. Benipatti', 'MADHUBANI'),
(30, '33. Khajauli', 'MADHUBANI'),
(31, '34. Babubarhi', 'MADHUBANI'),
(32, '35. Bisfi', 'MADHUBANI'),
(33, '36. Madhubani', 'MADHUBANI'),
(34, '37. Rajnagar (SC)', 'MADHUBANI'),
(35, '38. Jhanjharpur', 'MADHUBANI'),
(36, '39. Phulparas', 'MADHUBANI'),
(37, '40. Laukaha', 'MADHUBANI'),
(38, '41. Nirmali', 'SUPAUL'),
(39, '42. Pipra', 'SUPAUL'),
(40, '43. Supaul', 'SUPAUL'),
(41, '44. Triveniganj (SC)', 'SUPAUL'),
(42, '45. Chhatapur', 'SUPAUL'),
(43, '46. Narpatganj', 'ARARIA'),
(44, '47. Raniganj (SC)', 'ARARIA'),
(45, '48. Forbesganj', 'ARARIA'),
(46, '49. Araria', 'ARARIA'),
(47, '50. Jokihat', 'ARARIA'),
(48, '51. Sikti', 'ARARIA'),
(49, '52. Bahadurganj', 'KISHANGANJ'),
(50, '53. Thakurganj', 'KISHANGANJ'),
(51, '54. Kishanganj', 'KISHANGANJ'),
(52, '55. Kochadhaman', 'KISHANGANJ'),
(53, '56. Amour', 'PURNIA'),
(54, '57. Baisi', 'PURNIA'),
(55, '58. Kasba', 'PURNIA'),
(56, '59. Banmankhi (SC)', 'PURNIA'),
(57, '60. Rupauli', 'PURNIA'),
(58, '61. Dhamdaha', 'PURNIA'),
(59, '62. Purnia', 'PURNIA'),
(60, '70. Alamnagar', 'MADHEPURA'),
(61, '71. Bihariganj', 'MADHEPURA'),
(62, '72. Singheshwar (SC)', 'MADHEPURA'),
(63, '73. Madhepura', 'MADHEPURA'),
(64, '74. Sonbarsha (SC)', 'SAHARSA'),
(65, '75. Saharsa', 'SAHARSA'),
(66, '76. Simri Bakhtiarpur', 'SAHARSA'),
(67, '77. Mahishi', 'SAHARSA'),
(68, '78. Kusheshwar Asthan (SC)', 'DARBHANGA'),
(69, '79. Gaura Bauram', 'DARBHANGA'),
(70, '80. Benipur', 'DARBHANGA'),
(71, '81. Alinagar', 'DARBHANGA'),
(72, '82. Darbhanga Rural', 'DARBHANGA'),
(73, '83. Darbhanga', 'DARBHANGA'),
(74, '84. Hayaghat', 'DARBHANGA'),
(75, '85. Bahadurpur', 'DARBHANGA'),
(76, '86. Keoti', 'DARBHANGA'),
(77, '87. Jale', 'DARBHANGA'),
(78, '88. Gaighat', 'MUZAFFARPUR'),
(79, '89. Aurai', 'MUZAFFARPUR'),
(80, '90. Minapur', 'MUZAFFARPUR'),
(81, '91. Bochahan (SC)', 'MUZAFFARPUR'),
(82, '92. Sakra (SC)', 'MUZAFFARPUR'),
(83, '93. Kurhani', 'MUZAFFARPUR'),
(84, '94. Muzaffarpur', 'MUZAFFARPUR'),
(85, '95. Kanti', 'MUZAFFARPUR'),
(86, '96. Baruraj', 'MUZAFFARPUR'),
(87, '97. Paroo', 'MUZAFFARPUR'),
(88, '98. Sahebganj', 'MUZAFFARPUR'),
(89, '100. Barauli', 'GOPALGANJ'),
(90, '101. Gopalganj', 'GOPALGANJ'),
(91, '102. Kuchaikote', 'GOPALGANJ'),
(92, '104. Hathua', 'GOPALGANJ'),
(93, '105. Siwan', 'SIWAN'),
(94, '106. Ziradei', 'SIWAN'),
(95, '107. Darauli (SC)', 'SIWAN'),
(96, '108. Raghunathpur', 'SIWAN'),
(97, '109. Daraunda', 'SIWAN'),
(98, '110. Barharia', 'SIWAN'),
(99, '112. Maharajganj', 'SIWAN'),
(100, '113. Ekma', 'SARAN'),
(101, '114. Manjhi', 'SARAN'),
(102, '123. Hajipur', 'VAISHALI'),
(103, '124. Lalganj', 'VAISHALI'),
(104, '125. Vaishali', 'VAISHALI'),
(105, '126. Mahua', 'VAISHALI'),
(106, '127. Raja Pakar (SC)', 'VAISHALI'),
(107, '128. Raghopur', 'VAISHALI'),
(108, '129. Mahnar', 'VAISHALI'),
(109, '130. Patepur (SC)', 'VAISHALI'),
(110, '131. Kalyanpur (SC)', 'SAMASTIPUR'),
(111, '132. Warisnagar', 'SAMASTIPUR'),
(112, '133. Samastipur', 'SAMASTIPUR'),
(113, '134. Ujiarpur', 'SAMASTIPUR'),
(114, '135. Morwa', 'SAMASTIPUR'),
(115, '136. Sarairanjan', 'SAMASTIPUR'),
(116, '137. Mohiuddinnagar', 'SAMASTIPUR'),
(117, '138. Bibhutipur', 'SAMASTIPUR'),
(118, '139. Rosera (SC)', 'SAMASTIPUR'),
(119, '140. Hasanpur', 'SAMASTIPUR'),
(120, '178. Mokama', 'PATNA'),
(121, '179. Barh', 'PATNA'),
(122, '180. Bakhtiarpur', 'PATNA'),
(123, '181. Digha', 'PATNA'),
(124, '182. Bankipur', 'PATNA'),
(125, '183. Kumhrar', 'PATNA'),
(126, '184. Patna Sahib', 'PATNA'),
(127, '185. Fatuha', 'PATNA'),
(128, '186. Danapur', 'PATNA'),
(129, '187. Maner', 'PATNA'),
(130, '188. Phulwari (SC)', 'PATNA'),
(131, '189. Masaurhi (SC)', 'PATNA'),
(132, '190. Paliganj', 'PATNA'),
(133, '191. Bikram', 'PATNA');

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `designation_master`
--

CREATE TABLE `designation_master` (
  `id` int(11) NOT NULL,
  `designation` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `designation_master`
--

INSERT INTO `designation_master` (`id`, `designation`) VALUES
(1, '1. Assistant District Supply Officer'),
(2, '1. Block Co-operative Officer'),
(3, '1. Deputy Collector Land Reform'),
(4, '1. Deputy Rationing Officer'),
(5, '1. Executive Magistrate'),
(6, '1. Executive Magistrate-1'),
(7, '1. Executive Magistrate-cum-Officer Incharge'),
(8, '1. Land Reforms Deputy Collector'),
(9, '1. Revenue Officer'),
(10, '1. Senior Deputy Collector-cum-Officer Incharge'),
(11, '1. Sub Divisional Agriculture Officer'),
(12, '1. Sub Divisional Welfare Officer-cum-Executive Magistrate'),
(13, '2. Block Program Officer'),
(14, '2. Block Supply Inspector'),
(15, '2. Executive Magistrate'),
(16, '2. Executive Magistrate-2'),
(17, '2. Executive Magistrate-cum-Officer Incharge'),
(18, '2. Executive Magistrate-cum-Officer Incharge Establishment Section'),
(19, '2. Executive Officer'),
(20, '2. Senior Deputy Collector-cum-Officer Incharge'),
(21, '3. Block Co-operative Extension Officer'),
(22, '3. Child Development Project Officer'),
(23, '3. District Land Acquisition Officer'),
(24, '3. Executive Magistrate-cum-Officer Incharge Certificate Section'),
(25, '3. Executive Officer'),
(26, '4. Additional District Land Acquisition Officer'),
(27, '4. Assistant District Supply Officer'),
(28, '4. Block Agriculture Officer'),
(29, '4. Block Co-operative Extension Officer'),
(30, '4. Block Panchayat Raj Officer'),
(31, '4. Block Statistical Officer'),
(32, '4. Block Supply Officer'),
(33, '4. Child Development Project Officer'),
(34, '4. Deputy Municipal Commissioner'),
(35, '4. Director'),
(36, '4. Executive Magistrate'),
(37, '4. Executive Magistrate-cum-Officer Incharge'),
(38, '4. Executive Magistrate-cum-Officer Incharge General Section Subdivision'),
(39, '4. Executive Officer'),
(40, '4. Revenue Archives Officer'),
(41, '4. Senior Deputy Collector-cum-Officer Incharge'),
(42, '4. Sub Divisional Agriculture Officer'),
(43, '4. Subdivision Welfare Officer'),
(44, '5. Additional Subdivision Officer'),
(45, '5. Additional Sub-Divisional Officer'),
(46, '5. Assistant Director'),
(47, '5. Block Agricultural Officer'),
(48, '5. Block Agriculture Officer'),
(49, '5. Block Co-operative Extension Officer'),
(50, '5. Block Co-operative Officer'),
(51, '5. Block Co-operative Officer-1'),
(52, '5. Block Co-oprative Officer'),
(53, '5. Block Education Officer'),
(54, '5. Block Panchayat Raj Officer'),
(55, '5. Block Statistical Officer'),
(56, '5. Block Supply Officer'),
(57, '5. Block Welfare Officer'),
(58, '5. Child Development Project Officer'),
(59, '5. Circle Officer'),
(60, '5. Co-operative Extension Officer'),
(61, '5. Deputy Collector Land Reform'),
(62, '5. Director'),
(63, '5. Director Accounts Administration and Self Employment'),
(64, '5. District Programme Officer'),
(65, '5. District Welfare Officer'),
(66, '5. Executive Magistrate'),
(67, '5. Executive Magistrate-cum-Officer Incharge'),
(68, '5. Executive Officer'),
(69, '5. Labour Enforcement Officer'),
(70, '5. Project Officer-cum-Director'),
(71, '5. Revenue Officer'),
(72, '5. Senior Deputy Collector'),
(73, '5. Senior Deputy Collector-cum-District Establishment Deputy Collector'),
(74, '5. Sub Divisional Agriculture Officer'),
(75, '5. Sub Divisional Public Grievance Redressal Officer'),
(76, '5. Sub Divisional Welfare Officer'),
(77, '5. Sub Divisional Welfare Officer (BC & EBC)'),
(78, '5. Sub Election Officer'),
(79, '5. Sub Registrar'),
(80, '5. Sub-Divisional Agriculture Officer'),
(81, '5. Sub-Divisional Public Grievance Redressal Officer'),
(82, '5. Supply Inspector'),
(83, '6. Additional Municipal Commissioner'),
(84, '6. Additional Subdivision Officer'),
(85, '6. Block Agricultural Officer'),
(86, '6. Block Agriculture Officer'),
(87, '6. Block Co-operative Extension Officer'),
(88, '6. Block Co-operative Officer'),
(89, '6. Block Development Officer'),
(90, '6. Block Education Officer'),
(91, '6. Block Marketing Officer'),
(92, '6. Block Panchayat Raj Officer'),
(93, '6. Block Panchayti Raj Officer'),
(94, '6. Block Statistical Officer'),
(95, '6. Block Statistics Officer'),
(96, '6. Block Supply Officer'),
(97, '6. Block Welfare Officer'),
(98, '6. Child Development Project Officer'),
(99, '6. City Executive Officer'),
(100, '6. City Magistrate Patna West'),
(101, '6. Co-operative Extension Officer'),
(102, '6. Co-operative Extension Officer-1'),
(103, '6. District Land-Acquistion Officer'),
(104, '6. District Program Officer'),
(105, '6. Executive Magistrate'),
(106, '6. Executive Magistrate-1'),
(107, '6. Executive Officer'),
(108, '6. Executive Officer Nagar Parishad'),
(109, '6. Labour Enforcement Officer'),
(110, '6. Project Officer-cum-Director'),
(111, '6. Revenue Officer'),
(112, '6. Rural Development Officer'),
(113, '6. School Sub-Inspector'),
(114, '6. Senior Accounts Officer'),
(115, '6. Senior Deputy Collector-cum-Incharge Officer'),
(116, '6. Senior Deputy Collector-cum-Najarat Deputy Collector'),
(117, '6. Senior Deputy Collector-cum-Officer Incharge'),
(118, '6. Sub Divisional Agriculture Officer'),
(119, '6. Sub Divisional Public Grievance Redressal Officer'),
(120, '7. Assistant Godown Manager'),
(121, '7. Assistant Rationing Officer'),
(122, '7. Block Agricultural Officer'),
(123, '7. Block Agriculture Officer'),
(124, '7. Block Co-operative Extension Officer'),
(125, '7. Block Co-operative Officer'),
(126, '7. Block Co-operative Officer-2'),
(127, '7. Block Education Officer'),
(128, '7. Block Panchayat Raj Officer'),
(129, '7. Block Panchayati Raj Officer'),
(130, '7. Block Statistical Officer'),
(131, '7. Block Statistical Supervisor'),
(132, '7. Block Supply Officer'),
(133, '7. Block Welfare Officer'),
(134, '7. Child Development Project Officer'),
(135, '7. Co-operative Extension Officer'),
(136, '7. Co-operative Extension Officer-2'),
(137, '7. Deputy Collector Land Reforms'),
(138, '7. Deputy Municipal Commissioner'),
(139, '7. Executive Magistrate'),
(140, '7. Executive Magistrate-2'),
(141, '7. Executive Officer'),
(142, '7. Labour Enforcement Officer'),
(143, '7. Municipal Executive Officer'),
(144, '7. Revenue Officer'),
(145, '7. Senior Deputy Collector-cum-Incharge Officer'),
(146, '7. Senior Deputy Collector-cum-Officer Incharge'),
(147, '7. Sub Registrar'),
(148, '7. Sub-divisional Public Grievance Redressal Officer'),
(149, '7. Sub-divisional Public Grivance Redressal Officer'),
(150, '8. Assistant Director'),
(151, '8. Block Agricultural Officer'),
(152, '8. Block Agriculture Officer'),
(153, '8. Block Animal Husbandry Officer'),
(154, '8. Block Co-Operative Officer'),
(155, '8. Block Education Officer'),
(156, '8. Block Panchayat Raj Officer'),
(157, '8. Block Panchayti Raj Officer'),
(158, '8. Block Statistical Officer'),
(159, '8. Block Supply Officer'),
(160, '8. Block Welfare Officer'),
(161, '8. Child Development Project Officer'),
(162, '8. Co-operative Extension Officer'),
(163, '8. District Panchayat Raj Officer'),
(164, '8. Executive Officer'),
(165, '8. Fisheries Extension Officer'),
(166, '8. Junior Statistical Supervisor'),
(167, '8. Labour Enforcement Officer'),
(168, '8. Marketing Officer'),
(169, '8. Municipal Executive Officer'),
(170, '8. Revenue Officer'),
(171, '8. Senior Deputy Collector-cum-Incharge Officer'),
(172, '8. Sub Divisional Public Grievance Redressal Officer'),
(173, '8. Sub Divisional SC/ST Welfare Officer'),
(174, '8. Sub Registrar'),
(175, '8. Sub-Divisional Public Grievance Redressal Officer'),
(176, '8. Supply Inspector'),
(177, '9. Additional Sub-Divisional Officer'),
(178, '9. Additional Sub-divisiqnal Officer'),
(179, '9. Block Agriculture Officer'),
(180, '9. Block Animal Husbandry Officer'),
(181, '9. Block Co-operative Extension Officer'),
(182, '9. Block Co-operative Officer'),
(183, '9. Block Education Officer'),
(184, '9. Block Minority Welfare Officer'),
(185, '9. Block Panchayat Raj Officer'),
(186, '9. Block Statistical Officer'),
(187, '9. Block Statistics Officer'),
(188, '9. Block Supply Officer'),
(189, '9. Child Development Project Officer'),
(190, '9. Deputy Municipal Commissioner'),
(191, '9. Executive Magistrate'),
(192, '9. Executive Officer'),
(193, '9. Labour Enforcement Officer'),
(194, '9. Revenue Officer'),
(195, '9. Sub Divisional Public Grievance Redressal Officer'),
(196, '9. Sub Divisional Welfare Officer'),
(197, '9. Sub Divisional Welfare Officer (BC/EBC)'),
(198, '9. Sub-Divisional Public Grievance Redressal Officer'),
(199, '10. Block Agriculture Officer'),
(200, '10. Block Co-operative Officer'),
(201, '10. Block Minority Welfare Officer'),
(202, '10. Block Panchayat Raj Officer'),
(203, '10. Block Panchayati Raj Officer'),
(204, '10. Block Statistical Officer'),
(205, '10. Block Statistics Officer'),
(206, '10. Block Supply Officer'),
(207, '10. Block Welfare Officer'),
(208, '10. Child Development Project Officer'),
(209, '10. District Programme Officer (Planning & Account)'),
(210, '10. District Programme Officer Establishment'),
(211, '10. Excutive Officer'),
(212, '10. Executive Officer'),
(213, '10. Revenue Officer'),
(214, '11. Block Co-operative Officer'),
(215, '11. Block Education Officer'),
(216, '11. Block Minority Welfare Officer'),
(217, '11. Block Panchayat Raj Officer'),
(218, '11. Block Statistical Officer'),
(219, '11. Child Development Project Officer'),
(220, '11. Circle Officer'),
(221, '11. Deputy Municipal Commissioner'),
(222, '11. Director'),
(223, '11. District Programme Officer (MDM)'),
(224, '11. Revenue Officer'),
(225, '11. School Sub-Inspector'),
(226, '11. Sub Divisional Welfare Officer (BC/EBC)'),
(227, '11. Sub Registrar'),
(228, '12. Blcok Agriculture Officer'),
(229, '12. Block Education Officer'),
(230, '12. Block Panchayat Raj Officer'),
(231, '12. Block Supply Officer'),
(232, '12. Block Welfare Officer'),
(233, '12. Child Development Project Officer'),
(234, '12. District Planning Officer'),
(235, '12. Executive Officer'),
(236, '13. Block Co-operative Extension Officer'),
(237, '13. Block Education Officer'),
(238, '13. Block Minority Welfare Officer'),
(239, '13. Block Supply Officer'),
(240, '13. Child Development Project Officer'),
(241, '13. District Program Officer'),
(242, '13. Revenue Officer'),
(243, '13. School Sub-Inspector Chowk Circle'),
(244, '13. School Sub-Inspector Mehendru Circle'),
(245, '14. Block Co-operative Extension Officer'),
(246, '14. Block Panchayat Raj Officer'),
(247, '14. Block Supply Officer'),
(248, '14. Executive Officer'),
(249, '14. School Sub-Inspector Golghar Circle'),
(250, '14. Sub Registrar'),
(251, '15. Block Co-operative Extension Officer'),
(252, '15. District Fisheries Officer'),
(253, '15. State Tax Assistant Commissioner'),
(254, '15. Sub Divisional BC/EBC Welfare Officer'),
(255, '16. Block Panchayat Raj Officer'),
(256, '16. School Sub Inspector'),
(257, '17. Co-operative Extension Officer'),
(258, '18. Executive Officer'),
(259, '18. Labour Enforcement Officer'),
(260, '19. Block Panchayat Raj Officer'),
(261, '19. District Minority Welfare Officer');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `ac_name` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `batch` varchar(100) DEFAULT NULL,
  `signature` varchar(255) NOT NULL,
  `photo` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `ac_name`, `district`, `designation`, `name`, `email`, `phone`, `batch`, `signature`, `photo`, `created_at`) VALUES
(2, '75. Saharsa', 'SAHARSA', '1. Block Co-operative Officer', 'vivek2', 'teacher@demo.com', '9661659151', '2', '1757065873_empty-straight-road-with-marking-horizontal-highway-overhead-view-seamless-roadway-template-carriageway-element-of-city-map-vector.jpg', '1757065873_photo.png', '2025-09-05 09:51:13'),
(4, '53. Thakurganj', 'KISHANGANJ', '2. Executive Magistrate-2', 'vivek2', 'admin@stmarys.com', '9661333333', '4', '1757151533_607651-3840x2160-desktop-4k-sports-car-background-image.jpg', '1757151533_photo.png', '2025-09-06 09:38:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ac_master`
--
ALTER TABLE `ac_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `designation_master`
--
ALTER TABLE `designation_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ac_master`
--
ALTER TABLE `ac_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `designation_master`
--
ALTER TABLE `designation_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=262;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
