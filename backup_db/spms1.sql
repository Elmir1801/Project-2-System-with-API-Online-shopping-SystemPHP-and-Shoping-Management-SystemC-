-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 22, 2026 at 03:16 AM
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
-- Database: `spms1`
--

-- --------------------------------------------------------

--
-- Stand-in structure for view `currently_available_stock`
-- (See below for the actual view)
--
CREATE TABLE `currently_available_stock` (
`PID` int(11)
,`PNAME` varchar(50)
,`AMOUNT` decimal(12,2)
,`QUANTITY` int(11)
);

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `C_ID` int(11) NOT NULL,
  `CNAME` varchar(50) DEFAULT NULL,
  `ADDRESS` varchar(75) DEFAULT NULL,
  `PHONE_NUMBER` bigint(20) DEFAULT NULL,
  `EMAIL` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `UserName` varchar(25) NOT NULL,
  `Password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`UserName`, `Password`) VALUES
('admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `myorder`
--

CREATE TABLE `myorder` (
  `ORD_ID` int(11) NOT NULL,
  `PID` int(11) DEFAULT NULL,
  `CID` int(11) DEFAULT NULL,
  `DATE` date DEFAULT NULL,
  `AMOUNT` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `ORD_ID` int(11) NOT NULL,
  `PID` int(11) NOT NULL,
  `QUANTITY` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `order_view`
-- (See below for the actual view)
--
CREATE TABLE `order_view` (
`ORD_ID` int(11)
,`C_ID` int(11)
,`CNAME` varchar(50)
,`ADDRESS` varchar(75)
,`PHONE_NUMBER` bigint(20)
,`EMAIL` varchar(25)
,`PID` int(11)
,`PNAME` varchar(50)
,`QUANTITY` int(11)
,`AMOUNT` decimal(12,2)
,`DATE` date
);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `PID` int(11) NOT NULL,
  `PNAME` varchar(50) DEFAULT NULL,
  `AMOUNT` decimal(12,2) DEFAULT NULL,
  `VID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`PID`, `PNAME`, `AMOUNT`, `VID`) VALUES
(1, 'Cellphone', 15000.00, 1);

-- --------------------------------------------------------

--
-- Stand-in structure for view `product_view`
-- (See below for the actual view)
--
CREATE TABLE `product_view` (
`PID` int(11)
,`PNAME` varchar(50)
,`AMOUNT` decimal(12,2)
,`VID` int(11)
,`VNAME` varchar(50)
);

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `PID` int(11) NOT NULL,
  `QUANTITY` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor`
--

CREATE TABLE `vendor` (
  `VID` int(11) NOT NULL,
  `VNAME` varchar(50) DEFAULT NULL,
  `ADDRESS` varchar(75) DEFAULT NULL,
  `PHONE_NUMBER` bigint(20) DEFAULT NULL,
  `EMAIL` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor`
--

INSERT INTO `vendor` (`VID`, `VNAME`, `ADDRESS`, `PHONE_NUMBER`, `EMAIL`) VALUES
(1, 'elmirph', 'sfddfd', 9563826764, 'elmir@gmsil.com');

-- --------------------------------------------------------

--
-- Structure for view `currently_available_stock`
--
DROP TABLE IF EXISTS `currently_available_stock`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `currently_available_stock`  AS SELECT `p`.`PID` AS `PID`, `p`.`PNAME` AS `PNAME`, `p`.`AMOUNT` AS `AMOUNT`, `s`.`QUANTITY` AS `QUANTITY` FROM (`product` `p` join `stock` `s` on(`p`.`PID` = `s`.`PID`)) ;

-- --------------------------------------------------------

--
-- Structure for view `order_view`
--
DROP TABLE IF EXISTS `order_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `order_view`  AS SELECT `m`.`ORD_ID` AS `ORD_ID`, `c`.`C_ID` AS `C_ID`, `c`.`CNAME` AS `CNAME`, `c`.`ADDRESS` AS `ADDRESS`, `c`.`PHONE_NUMBER` AS `PHONE_NUMBER`, `c`.`EMAIL` AS `EMAIL`, `d`.`PID` AS `PID`, `p`.`PNAME` AS `PNAME`, `d`.`QUANTITY` AS `QUANTITY`, `m`.`AMOUNT` AS `AMOUNT`, `m`.`DATE` AS `DATE` FROM (((`myorder` `m` join `order_details` `d` on(`m`.`ORD_ID` = `d`.`ORD_ID`)) join `customer` `c` on(`m`.`CID` = `c`.`C_ID`)) join `product` `p` on(`p`.`PID` = `d`.`PID`)) ;

-- --------------------------------------------------------

--
-- Structure for view `product_view`
--
DROP TABLE IF EXISTS `product_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `product_view`  AS SELECT `p`.`PID` AS `PID`, `p`.`PNAME` AS `PNAME`, `p`.`AMOUNT` AS `AMOUNT`, `p`.`VID` AS `VID`, `v`.`VNAME` AS `VNAME` FROM (`product` `p` join `vendor` `v` on(`p`.`VID` = `v`.`VID`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`C_ID`);

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`UserName`,`Password`);

--
-- Indexes for table `myorder`
--
ALTER TABLE `myorder`
  ADD PRIMARY KEY (`ORD_ID`),
  ADD KEY `PID` (`PID`),
  ADD KEY `CID` (`CID`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`PID`,`ORD_ID`),
  ADD KEY `ORD_ID` (`ORD_ID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`PID`),
  ADD KEY `VID` (`VID`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`PID`);

--
-- Indexes for table `vendor`
--
ALTER TABLE `vendor`
  ADD PRIMARY KEY (`VID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `myorder`
--
ALTER TABLE `myorder`
  ADD CONSTRAINT `myorder_ibfk_1` FOREIGN KEY (`PID`) REFERENCES `product` (`PID`),
  ADD CONSTRAINT `myorder_ibfk_2` FOREIGN KEY (`CID`) REFERENCES `customer` (`C_ID`) ON DELETE CASCADE;

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`ORD_ID`) REFERENCES `myorder` (`ORD_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`PID`) REFERENCES `product` (`PID`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`VID`) REFERENCES `vendor` (`VID`) ON DELETE CASCADE;

--
-- Constraints for table `stock`
--
ALTER TABLE `stock`
  ADD CONSTRAINT `stock_ibfk_1` FOREIGN KEY (`PID`) REFERENCES `product` (`PID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
