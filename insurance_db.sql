-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- 主機： 127.0.0.1:3309
-- 產生時間： 2026-12-18 09:21:54
-- 伺服器版本： 10.4.32-MariaDB
-- PHP 版本： 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 資料庫： `insurance_db`
--

-- --------------------------------------------------------

--
-- 資料表結構 `claims`
--

CREATE TABLE `claims` (
  `claim_id` int(11) NOT NULL,
  `claim_no` varchar(20) NOT NULL,
  `policy_id` int(11) NOT NULL,
  `claim_date` date NOT NULL,
  `claim_type` varchar(50) NOT NULL,
  `claim_amount` decimal(12,2) NOT NULL,
  `approved_amount` decimal(12,2) DEFAULT NULL,
  `claim_status` tinyint(4) NOT NULL DEFAULT 0,
  `remark` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT current_timestamp(),
  `update_time` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `claims`
--

INSERT INTO `claims` (`claim_id`, `claim_no`, `policy_id`, `claim_date`, `claim_type`, `claim_amount`, `approved_amount`, `claim_status`, `remark`, `create_time`, `update_time`) VALUES
(1, 'CLM001', 2, '2026-03-15', '住院醫療', 30000.00, 25000.00, 4, '已完成理賠', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(2, 'CLM002', 3, '2026-04-20', '手術醫療', 80000.00, 80000.00, 2, '審核通過', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(3, 'CLM003', 4, '2026-06-10', '意外受傷', 50000.00, NULL, 1, '審核中', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(4, 'CLM004', 5, '2026-05-10', '旅遊事故', 15000.00, 10000.00, 4, '已完成理賠', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(5, 'CLM005', 2, '2026-07-05', '門診醫療', 5000.00, 0.00, 3, '不符理賠條件', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(6, 'CLM006', 3, '2026-08-12', '住院醫療', 45000.00, NULL, 0, '等待受理', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(7, 'CLM007', 4, '2026-09-01', '意外受傷', 20000.00, 20000.00, 2, '審核通過', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(8, 'CLM008', 2, '2026-10-18', '手術醫療', 60000.00, NULL, 1, '等待補件', '2026-12-18 15:00:17', '2026-12-18 15:00:17');

-- --------------------------------------------------------

--
-- 資料表結構 `claims_new`
--

CREATE TABLE `claims_new` (
  `claim_id` int(11) NOT NULL,
  `claim_no` varchar(20) NOT NULL,
  `policy_id` int(11) NOT NULL,
  `claim_date` date NOT NULL,
  `claim_type` varchar(50) NOT NULL,
  `claim_amount` decimal(12,2) NOT NULL,
  `approved_amount` decimal(12,2) DEFAULT NULL,
  `claim_status` tinyint(4) NOT NULL DEFAULT 0,
  `remark` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT current_timestamp(),
  `update_time` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `claims_new`
--

INSERT INTO `claims_new` (`claim_id`, `claim_no`, `policy_id`, `claim_date`, `claim_type`, `claim_amount`, `approved_amount`, `claim_status`, `remark`, `create_time`, `update_time`) VALUES
(1, 'CLM001', 2, '2026-03-15', '住院醫療', 30000.00, 25000.00, 4, '已完成理賠', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(2, 'CLM002', 3, '2026-04-20', '手術醫療', 80000.00, 80000.00, 2, '審核通過', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(3, 'CLM003', 4, '2026-06-10', '意外受傷', 50000.00, NULL, 1, '審核中', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(4, 'CLM004', 5, '2026-05-10', '旅遊事故', 15000.00, 10000.00, 4, '已完成理賠', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(5, 'CLM005', 2, '2026-07-05', '門診醫療', 5000.00, 0.00, 3, '不符理賠條件', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(6, 'CLM006', 3, '2026-08-12', '住院醫療', 45000.00, NULL, 0, '等待受理', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(7, 'CLM007', 4, '2026-09-01', '意外受傷', 20000.00, 20000.00, 2, '審核通過', '2026-12-18 15:00:17', '2026-12-18 15:00:17'),
(8, 'CLM008', 2, '2026-10-18', '手術醫療', 60000.00, NULL, 1, '等待補件', '2026-12-18 15:00:17', '2026-12-18 15:00:17');

-- --------------------------------------------------------

--
-- 資料表結構 `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `gender` char(1) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `create_time` datetime DEFAULT current_timestamp(),
  `update_time` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `customers`
--

INSERT INTO `customers` (`customer_id`, `name`, `gender`, `birth_date`, `phone`, `email`, `address`, `create_time`, `update_time`) VALUES
(1, '王小明', 'M', '1990-05-12', '0900000001', 'ming@example.com', '台北市', '2026-12-17 21:21:10', '2026-12-17 21:21:10'),
(2, '陳小美', 'F', '1995-08-20', '0900000002', 'mei@example.com', '新北市', '2026-12-17 21:21:10', '2026-12-17 21:21:10'),
(3, '林志傑', 'M', '1988-03-15', '0900000003', 'jack@example.com', '桃園市', '2026-12-17 21:21:10', '2026-12-17 21:21:10'),
(4, '黃雅婷', 'F', '1998-11-25', '0900000004', 'ting@example.com', '台中市', '2026-12-17 21:21:10', '2026-12-17 21:21:10'),
(5, '張家豪', 'M', '1985-07-08', '0900000005', 'hao@example.com', '高雄市', '2026-12-17 21:21:10', '2026-12-17 21:21:10');

-- --------------------------------------------------------

--
-- 資料表結構 `policies`
--

CREATE TABLE `policies` (
  `policy_id` int(11) NOT NULL,
  `policy_no` varchar(20) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `premium` decimal(12,2) NOT NULL,
  `policy_status` tinyint(4) NOT NULL DEFAULT 1,
  `create_time` datetime DEFAULT current_timestamp(),
  `update_time` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `policies`
--

INSERT INTO `policies` (`policy_id`, `policy_no`, `customer_id`, `product_id`, `start_date`, `end_date`, `premium`, `policy_status`, `create_time`, `update_time`) VALUES
(1, 'POL001', 1, 1, '2026-01-01', NULL, 24000.00, 1, '2026-12-17 21:47:58', '2026-12-17 21:47:58'),
(2, 'POL002', 1, 2, '2026-02-01', '2027-01-31', 12000.00, 1, '2026-12-17 21:47:58', '2026-12-17 21:47:58'),
(3, 'POL003', 2, 2, '2026-03-01', '2027-02-28', 12000.00, 1, '2026-12-17 21:47:58', '2026-12-17 21:47:58'),
(4, 'POL004', 3, 3, '2026-04-01', '2027-03-31', 3600.00, 1, '2026-12-17 21:47:58', '2026-12-17 21:47:58'),
(5, 'POL005', 4, 4, '2026-05-01', '2026-05-15', 2000.00, 2, '2026-12-17 21:47:58', '2026-12-17 21:47:58'),
(6, 'POL006', 2, 5, '2025-01-01', '2025-12-31', 9600.00, 3, '2026-12-17 21:47:58', '2026-12-17 21:47:58');

-- --------------------------------------------------------

--
-- 資料表結構 `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_code` varchar(20) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category` varchar(30) NOT NULL,
  `premium` decimal(12,2) NOT NULL,
  `coverage_amount` decimal(12,2) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `create_time` datetime DEFAULT current_timestamp(),
  `update_time` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `products`
--

INSERT INTO `products` (`product_id`, `product_code`, `product_name`, `category`, `premium`, `coverage_amount`, `status`, `create_time`, `update_time`) VALUES
(1, 'INS001', '安心終身壽險', '壽險', 24000.00, 1000000.00, 1, '2026-12-17 21:31:22', '2026-12-17 21:31:22'),
(2, 'INS002', '健康醫療保險', '醫療險', 12000.00, 500000.00, 1, '2026-12-17 21:31:22', '2026-12-17 21:31:22'),
(3, 'INS003', '樂活意外保險', '意外險', 3600.00, 2000000.00, 1, '2026-12-17 21:31:22', '2026-12-17 21:31:22'),
(4, 'INS004', '安心旅遊保險', '旅遊險', 2000.00, 1000000.00, 1, '2026-12-17 21:31:22', '2026-12-17 21:31:22'),
(5, 'INS005', '幸福癌症保險', '癌症險', 9600.00, 1500000.00, 0, '2026-12-17 21:31:22', '2026-12-17 21:31:22');

--
-- 已傾印資料表的索引
--

--
-- 資料表索引 `claims`
--
ALTER TABLE `claims`
  ADD PRIMARY KEY (`claim_id`),
  ADD UNIQUE KEY `claim_no` (`claim_no`),
  ADD KEY `policy_id` (`policy_id`);

--
-- 資料表索引 `claims_new`
--
ALTER TABLE `claims_new`
  ADD PRIMARY KEY (`claim_id`),
  ADD UNIQUE KEY `claim_no` (`claim_no`),
  ADD KEY `policy_id` (`policy_id`);

--
-- 資料表索引 `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- 資料表索引 `policies`
--
ALTER TABLE `policies`
  ADD PRIMARY KEY (`policy_id`),
  ADD UNIQUE KEY `policy_no` (`policy_no`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `product_id` (`product_id`);

--
-- 資料表索引 `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `product_code` (`product_code`);

--
-- 在傾印的資料表使用自動遞增(AUTO_INCREMENT)
--

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `claims`
--
ALTER TABLE `claims`
  MODIFY `claim_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `claims_new`
--
ALTER TABLE `claims_new`
  MODIFY `claim_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `policies`
--
ALTER TABLE `policies`
  MODIFY `policy_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- 已傾印資料表的限制式
--

--
-- 資料表的限制式 `claims`
--
ALTER TABLE `claims`
  ADD CONSTRAINT `claims_ibfk_1` FOREIGN KEY (`policy_id`) REFERENCES `policies` (`policy_id`);

--
-- 資料表的限制式 `policies`
--
ALTER TABLE `policies`
  ADD CONSTRAINT `policies_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `policies_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
