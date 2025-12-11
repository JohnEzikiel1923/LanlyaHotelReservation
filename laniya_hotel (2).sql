-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2025 at 04:42 PM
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
-- Database: `laniya_hotel`
--

-- --------------------------------------------------------

--
-- Table structure for table `addons`
--

CREATE TABLE `addons` (
  `addon_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `extra_bed` int(11) DEFAULT 0,
  `blanket` int(11) DEFAULT 0,
  `pillow` int(11) DEFAULT 0,
  `toiletries` int(11) DEFAULT 0,
  `addon_type` varchar(50) DEFAULT NULL,
  `rate_per_night` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `guest_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `num_adults` int(11) NOT NULL,
  `num_children` int(11) NOT NULL,
  `num_rooms` int(11) NOT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking_addons`
--

CREATE TABLE `booking_addons` (
  `booking_addon_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `addon_type_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `nights` int(11) DEFAULT 1,
  `subtotal` decimal(10,2) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `booking_rooms`
--

CREATE TABLE `booking_rooms` (
  `booking_room_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `guests_in_room` int(11) NOT NULL,
  `rate_per_night` decimal(10,2) NOT NULL,
  `nights` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `booking_services`
--

CREATE TABLE `booking_services` (
  `booking_service_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `service_type_id` int(11) NOT NULL,
  `number_of_persons` int(11) NOT NULL,
  `pwd_senior_count` int(11) DEFAULT 0,
  `days` int(11) NOT NULL,
  `discount_amount` decimal(10,2) DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `destination_id` int(11) NOT NULL,
  `destination_name` varchar(100) NOT NULL,
  `destination_type` enum('Local','International') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`destination_id`, `destination_name`, `destination_type`) VALUES
(1, 'Baguio', 'Local'),
(2, 'Boracay', 'Local'),
(3, 'El Nido', 'Local'),
(4, 'Siargao', 'Local'),
(5, 'Hong Kong', 'International'),
(6, 'Japan', 'International'),
(7, 'Singapore', 'International'),
(8, 'South Korea', 'International');

-- --------------------------------------------------------

--
-- Table structure for table `guests`
--

CREATE TABLE `guests` (
  `guest_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guests`
--

INSERT INTO `guests` (`guest_id`, `full_name`, `age`, `email`) VALUES
(1, 'Berto', 20, '');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `payment_method` enum('Cash','Card') NOT NULL,
  `amount_paid` decimal(12,2) NOT NULL,
  `card_number` varchar(16) DEFAULT NULL,
  `cvv` varchar(3) DEFAULT NULL,
  `transaction_id` varchar(50) DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `room_id` int(11) NOT NULL,
  `room_type` varchar(50) NOT NULL,
  `capacity` int(11) NOT NULL,
  `destination` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`room_id`, `room_type`, `capacity`, `destination`, `description`) VALUES
(1, 'Standard', 2, 'Local', 'Standard room for local destinations'),
(2, 'Deluxe', 3, 'Local', 'Deluxe room for local destinations'),
(3, 'Quadruple', 5, 'Local', 'Quadruple room for local destinations'),
(4, 'Family', 7, 'Local', 'Family room for local destinations'),
(5, 'Suite', 4, 'Local', 'Suite room for local destinations'),
(6, 'Standard', 2, 'International', 'Standard room for international destinations'),
(7, 'Deluxe', 3, 'International', 'Deluxe room for international destinations'),
(8, 'Quadruple', 5, 'International', 'Quadruple room for international destinations'),
(9, 'Family', 7, 'International', 'Family room for international destinations'),
(10, 'Suite', 4, 'International', 'Suite room for international destinations');

-- --------------------------------------------------------

--
-- Table structure for table `room_rates`
--

CREATE TABLE `room_rates` (
  `rate_id` int(11) NOT NULL,
  `room_type_id` int(11) NOT NULL,
  `destination_type` enum('Local','International') NOT NULL,
  `season_id` int(11) NOT NULL,
  `rate_per_night` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `room_rates`
--

INSERT INTO `room_rates` (`rate_id`, `room_type_id`, `destination_type`, `season_id`, `rate_per_night`) VALUES
(1, 2, 'Local', 1, 3000.00),
(2, 4, 'Local', 1, 5000.00),
(3, 3, 'Local', 1, 4000.00),
(4, 1, 'Local', 1, 2000.00),
(5, 5, 'Local', 1, 6000.00),
(6, 2, 'Local', 2, 5000.00),
(7, 4, 'Local', 2, 9000.00),
(8, 3, 'Local', 2, 7000.00),
(9, 1, 'Local', 2, 4000.00),
(10, 5, 'Local', 2, 11000.00),
(11, 2, 'Local', 3, 8000.00),
(12, 4, 'Local', 3, 12000.00),
(13, 3, 'Local', 3, 10000.00),
(14, 1, 'Local', 3, 6000.00),
(15, 5, 'Local', 3, 14000.00),
(16, 2, 'Local', 4, 12000.00),
(17, 4, 'Local', 4, 18000.00),
(18, 3, 'Local', 4, 15000.00),
(19, 1, 'Local', 4, 9000.00),
(20, 5, 'Local', 4, 21000.00),
(21, 2, 'Local', 5, 12000.00),
(22, 4, 'Local', 5, 18000.00),
(23, 3, 'Local', 5, 15000.00),
(24, 1, 'Local', 5, 9000.00),
(25, 5, 'Local', 5, 21000.00),
(26, 2, 'Local', 6, 12000.00),
(27, 4, 'Local', 6, 18000.00),
(28, 3, 'Local', 6, 15000.00),
(29, 1, 'Local', 6, 9000.00),
(30, 5, 'Local', 6, 21000.00),
(31, 2, 'Local', 7, 5000.00),
(32, 4, 'Local', 7, 9000.00),
(33, 3, 'Local', 7, 7000.00),
(34, 1, 'Local', 7, 4000.00),
(35, 5, 'Local', 7, 11000.00),
(36, 2, 'Local', 8, 12000.00),
(37, 4, 'Local', 8, 18000.00),
(38, 3, 'Local', 8, 15000.00),
(39, 1, 'Local', 8, 9000.00),
(40, 5, 'Local', 8, 21000.00),
(41, 2, 'Local', 9, 8000.00),
(42, 4, 'Local', 9, 12000.00),
(43, 3, 'Local', 9, 10000.00),
(44, 1, 'Local', 9, 6000.00),
(45, 5, 'Local', 9, 14000.00),
(46, 2, 'Local', 10, 3000.00),
(47, 4, 'Local', 10, 5000.00),
(48, 3, 'Local', 10, 4000.00),
(49, 1, 'Local', 10, 2000.00),
(50, 5, 'Local', 10, 6000.00),
(51, 2, 'Local', 11, 5000.00),
(52, 4, 'Local', 11, 9000.00),
(53, 3, 'Local', 11, 7000.00),
(54, 1, 'Local', 11, 4000.00),
(55, 5, 'Local', 11, 11000.00),
(56, 2, 'Local', 12, 12000.00),
(57, 4, 'Local', 12, 18000.00),
(58, 3, 'Local', 12, 15000.00),
(59, 1, 'Local', 12, 9000.00),
(60, 5, 'Local', 12, 21000.00),
(64, 2, 'International', 1, 5000.00),
(65, 4, 'International', 1, 10000.00),
(66, 3, 'International', 1, 7500.00),
(67, 1, 'International', 1, 2500.00),
(68, 5, 'International', 1, 12500.00),
(69, 2, 'International', 2, 7000.00),
(70, 4, 'International', 2, 12000.00),
(71, 3, 'International', 2, 9500.00),
(72, 1, 'International', 2, 4500.00),
(73, 5, 'International', 2, 14500.00),
(74, 2, 'International', 3, 9000.00),
(75, 4, 'International', 3, 14000.00),
(76, 3, 'International', 3, 11500.00),
(77, 1, 'International', 3, 6500.00),
(78, 5, 'International', 3, 16500.00),
(79, 2, 'International', 4, 13000.00),
(80, 4, 'International', 4, 19000.00),
(81, 3, 'International', 4, 16000.00),
(82, 1, 'International', 4, 10000.00),
(83, 5, 'International', 4, 22000.00),
(84, 2, 'International', 5, 13000.00),
(85, 4, 'International', 5, 19000.00),
(86, 3, 'International', 5, 16000.00),
(87, 1, 'International', 5, 10000.00),
(88, 5, 'International', 5, 22000.00),
(89, 2, 'International', 6, 13000.00),
(90, 4, 'International', 6, 19000.00),
(91, 3, 'International', 6, 16000.00),
(92, 1, 'International', 6, 10000.00),
(93, 5, 'International', 6, 22000.00),
(94, 2, 'International', 7, 7000.00),
(95, 4, 'International', 7, 12000.00),
(96, 3, 'International', 7, 9500.00),
(97, 1, 'International', 7, 4500.00),
(98, 5, 'International', 7, 14500.00),
(99, 2, 'International', 8, 13000.00),
(100, 4, 'International', 8, 19000.00),
(101, 3, 'International', 8, 16000.00),
(102, 1, 'International', 8, 10000.00),
(103, 5, 'International', 8, 22000.00),
(104, 2, 'International', 9, 9000.00),
(105, 4, 'International', 9, 14000.00),
(106, 3, 'International', 9, 11500.00),
(107, 1, 'International', 9, 6500.00),
(108, 5, 'International', 9, 16500.00),
(109, 2, 'International', 10, 5000.00),
(110, 4, 'International', 10, 10000.00),
(111, 3, 'International', 10, 7500.00),
(112, 1, 'International', 10, 2500.00),
(113, 5, 'International', 10, 12500.00),
(114, 2, 'International', 11, 7000.00),
(115, 4, 'International', 11, 12000.00),
(116, 3, 'International', 11, 9500.00),
(117, 1, 'International', 11, 4500.00),
(118, 5, 'International', 11, 14500.00),
(119, 2, 'International', 12, 13000.00),
(120, 4, 'International', 12, 19000.00),
(121, 3, 'International', 12, 16000.00),
(122, 1, 'International', 12, 10000.00),
(123, 5, 'International', 12, 22000.00);

-- --------------------------------------------------------

--
-- Table structure for table `seasons`
--

CREATE TABLE `seasons` (
  `season_id` int(11) NOT NULL,
  `season_name` enum('Lean','High','Peak','Super Peak') NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `year` int(11) NOT NULL,
  `description` varchar(200) DEFAULT NULL
) ;

--
-- Dumping data for table `seasons`
--

INSERT INTO `seasons` (`season_id`, `season_name`, `start_date`, `end_date`, `year`, `description`) VALUES
(1, 'Lean', '2025-06-01', '2025-10-31', 2025, 'Lean Season'),
(2, 'High', '2025-11-01', '2025-12-19', 2025, 'High Season - November to December 19'),
(3, 'Peak', '2025-03-01', '2025-05-31', 2025, 'Peak Season - March to May'),
(4, 'Super Peak', '2025-12-20', '2025-12-31', 2025, 'Super Peak - Christmas to New Year'),
(5, 'Super Peak', '2025-04-13', '2025-04-19', 2025, 'Holy Week 2025'),
(6, 'Super Peak', '2026-01-01', '2026-01-05', 2026, 'Super Peak - New Year Extension'),
(7, 'High', '2026-01-06', '2026-02-28', 2026, 'High Season - January 6 to February'),
(8, 'Super Peak', '2026-01-29', '2026-01-29', 2026, 'Chinese New Year 2026'),
(9, 'Peak', '2026-03-01', '2026-05-31', 2026, 'Peak Season 2026'),
(10, 'Lean', '2026-06-01', '2026-10-31', 2026, 'Lean Season 2026'),
(11, 'High', '2026-11-01', '2026-12-19', 2026, 'High Season 2026'),
(12, 'Super Peak', '2026-12-20', '2026-12-31', 2026, 'Super Peak Christmas 2026');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `pool` int(11) DEFAULT 0,
  `gym` int(11) DEFAULT 0,
  `spa` int(11) DEFAULT 0,
  `massage` int(11) DEFAULT 0,
  `pwd_senior_count` int(11) DEFAULT 0,
  `days` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` varchar(20) DEFAULT 'staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `role`) VALUES
(1, 'Test123', 'test123', 'customer'),
(2, 'Test12', 'test123', 'customer'),
(3, 'Airry', '123', 'customer'),
(4, 'admin', 'admin123', 'admin'),
(5, 'staff', 'staff123', 'staff'),
(6, 'Ezikiel', '1234', 'customer'),
(7, 'Test', 'test123', 'customer'),
(8, 'Ezikiel Leabres', '1234', 'customer'),
(10, 'West', '123', 'customer'),
(11, 'emily netbeans', '12345', 'customer'),
(13, 'Berto', '123', 'customer');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_addon_types`
-- (See below for the actual view)
--
CREATE TABLE `vw_addon_types` (
`addon_type_id` int(1)
,`addon_name` varchar(10)
,`rate` decimal(5,2)
,`per_night` int(1)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_room_types`
-- (See below for the actual view)
--
CREATE TABLE `vw_room_types` (
`room_type_id` int(1)
,`room_type_name` varchar(9)
,`description` varchar(27)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_service_types`
-- (See below for the actual view)
--
CREATE TABLE `vw_service_types` (
`service_type_id` int(1)
,`service_name` varchar(20)
,`rate` decimal(6,2)
,`duration_minutes` int(2)
,`per_day` int(1)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_addon_types`
--
DROP TABLE IF EXISTS `vw_addon_types`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_addon_types`  AS SELECT 1 AS `addon_type_id`, 'Bed' AS `addon_name`, 650.00 AS `rate`, 1 AS `per_night`union all select 2 AS `2`,'Blanket' AS `Blanket`,250.00 AS `250.00`,0 AS `FALSE` union all select 3 AS `3`,'Pillow' AS `Pillow`,100.00 AS `100.00`,0 AS `FALSE` union all select 4 AS `4`,'Toiletries' AS `Toiletries`,200.00 AS `200.00`,0 AS `FALSE`  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_room_types`
--
DROP TABLE IF EXISTS `vw_room_types`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_room_types`  AS SELECT 1 AS `room_type_id`, 'Standard' AS `room_type_name`, 'Standard room for 2 guests' AS `description`union all select 2 AS `2`,'Deluxe' AS `Deluxe`,'Deluxe room for 3 guests' AS `Deluxe room for 3 guests` union all select 3 AS `3`,'Quadruple' AS `Quadruple`,'Quadruple room for 5 guests' AS `Quadruple room for 5 guests` union all select 4 AS `4`,'Family' AS `Family`,'Family room for 7 guests' AS `Family room for 7 guests` union all select 5 AS `5`,'Suite' AS `Suite`,'Suite room for 4 guests' AS `Suite room for 4 guests`  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_service_types`
--
DROP TABLE IF EXISTS `vw_service_types`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_service_types`  AS SELECT 1 AS `service_type_id`, 'Swimming Pool' AS `service_name`, 300.00 AS `rate`, NULL AS `duration_minutes`, 1 AS `per_day`union all select 2 AS `2`,'Gym' AS `Gym`,500.00 AS `500.00`,NULL AS `NULL`,1 AS `TRUE` union all select 3 AS `3`,'Foot Spa' AS `Foot Spa`,825.00 AS `825.00`,45 AS `45`,0 AS `FALSE` union all select 4 AS `4`,'Aroma Facial Massage' AS `Aroma Facial Massage`,1045.00 AS `1045.00`,45 AS `45`,0 AS `FALSE` union all select 5 AS `5`,'Thai Massage' AS `Thai Massage`,1540.00 AS `1540.00`,75 AS `75`,0 AS `FALSE`  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addons`
--
ALTER TABLE `addons`
  ADD PRIMARY KEY (`addon_id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `guest_id` (`guest_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Indexes for table `booking_addons`
--
ALTER TABLE `booking_addons`
  ADD PRIMARY KEY (`booking_addon_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `addon_type_id` (`addon_type_id`);

--
-- Indexes for table `booking_rooms`
--
ALTER TABLE `booking_rooms`
  ADD PRIMARY KEY (`booking_room_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Indexes for table `booking_services`
--
ALTER TABLE `booking_services`
  ADD PRIMARY KEY (`booking_service_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `service_type_id` (`service_type_id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`destination_id`),
  ADD UNIQUE KEY `uq_destination_name` (`destination_name`);

--
-- Indexes for table `guests`
--
ALTER TABLE `guests`
  ADD PRIMARY KEY (`guest_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `fk_payment_booking` (`booking_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`room_id`);

--
-- Indexes for table `room_rates`
--
ALTER TABLE `room_rates`
  ADD PRIMARY KEY (`rate_id`),
  ADD UNIQUE KEY `uq_rate_combination` (`room_type_id`,`destination_type`,`season_id`),
  ADD KEY `season_id` (`season_id`);

--
-- Indexes for table `seasons`
--
ALTER TABLE `seasons`
  ADD PRIMARY KEY (`season_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addons`
--
ALTER TABLE `addons`
  MODIFY `addon_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `booking_addons`
--
ALTER TABLE `booking_addons`
  MODIFY `booking_addon_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking_rooms`
--
ALTER TABLE `booking_rooms`
  MODIFY `booking_room_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking_services`
--
ALTER TABLE `booking_services`
  MODIFY `booking_service_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `destination_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `guests`
--
ALTER TABLE `guests`
  MODIFY `guest_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `room_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `room_rates`
--
ALTER TABLE `room_rates`
  MODIFY `rate_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seasons`
--
ALTER TABLE `seasons`
  MODIFY `season_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `guests` (`guest_id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`);

--
-- Constraints for table `booking_addons`
--
ALTER TABLE `booking_addons`
  ADD CONSTRAINT `booking_addons_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE;

--
-- Constraints for table `booking_rooms`
--
ALTER TABLE `booking_rooms`
  ADD CONSTRAINT `booking_rooms_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_rooms_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`);

--
-- Constraints for table `booking_services`
--
ALTER TABLE `booking_services`
  ADD CONSTRAINT `booking_services_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE;

--
-- Constraints for table `room_rates`
--
ALTER TABLE `room_rates`
  ADD CONSTRAINT `room_rates_ibfk_2` FOREIGN KEY (`season_id`) REFERENCES `seasons` (`season_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
