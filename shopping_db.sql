-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 22, 2026 at 03:17 AM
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
-- Database: `shopping_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `contact_no` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `order_detail_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `image` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `php_product_id` int(11) DEFAULT NULL,
  `product_code` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `description`, `price`, `image`, `category`, `brand`, `php_product_id`, `product_code`) VALUES
(2, 'iPhone 5s', 'iphone 5s', 25000.00, 'http___pluspng.com_img-png_iphone-hd-png-iphone-apple-png-file-550.png', 'Electronics', 'Apple', NULL, NULL),
(3, 'iPad air 2', 'ipad apple brand', 30000.00, 'da4371ffa192a115f922b1c0dff88193.png', 'Electronics', 'Apple', NULL, NULL),
(4, 'iPhone 6s', 'Apple iPhone ', 32000.00, 'http___pluspng.com_img-png_iphone-6s-png-iphone-6s-gold-64gb-1000.png', 'Electronics', 'Apple', NULL, NULL),
(5, 'iPad 2', 'samsung ipad', 10000.00, 'iPad-air.png', 'Electronics', 'Samsung', NULL, NULL),
(6, 'samsung Laptop r series', 'samsung Black combination Laptop', 35000.00, 'laptop_PNG5939.png', 'Electronics', 'HP', NULL, NULL),
(7, 'Laptop Pavillion', 'Laptop Hp Pavillion', 50000.00, 'laptop_PNG5930.png', 'Electronics', 'HP', NULL, NULL),
(8, 'Sony', 'Sony Mobile', 40000.00, '530201353846AM_635_sony_xperia_z.png', 'Electronics', 'motorolla', NULL, NULL),
(9, 'iPhone New', 'iphone', 12000.00, 'iphone-hd-png-iphone-apple-png-file-550.png', 'Electronics', 'Apple', NULL, NULL),
(10, 'Red Ladies dress', 'red dress for girls', 1000.00, 'red dress.jpg', 'Ladies Wears', 'Cloth Brand', NULL, NULL),
(11, 'Blue Heave dress', 'Blue dress', 1200.00, 'images.jpg', 'Ladies Wears', 'Cloth Brand', NULL, NULL),
(12, 'Ladies Casual Cloths', 'ladies casual summer two colors pleted', 1500.00, '7475-ladies-casual-dresses-summer-two-colors-pleated.jpg', 'Ladies Wears', 'Cloth Brand', NULL, NULL),
(13, 'SpringAutumnDress', 'girls dress', 1200.00, 'Spring-Autumn-Winter-Young-Ladies-Casual-Wool-Dress-Women-s-One-Piece-Dresse-Dating-Clothes-Medium.jpg_640x640.jpg', 'Ladies Wears', 'Cloth Brand', NULL, NULL),
(14, 'Casual Dress', 'girl dress', 1400.00, 'download.jpg', 'Ladies Wears', 'Cloth Brand', NULL, NULL),
(15, 'Formal Look', 'girl dress', 1500.00, 'shutterstock_203611819.jpg', 'Ladies Wears', 'Cloth Brand', NULL, NULL),
(16, 'Sweter for men', '2012-Winter-Sweater-for-Men-for-better-outlook', 600.00, '2012-Winter-Sweater-for-Men-for-better-outlook.jpg', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(17, 'Gents formal', 'gents formal look', 1000.00, 'gents-formal-250x250.jpg', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(18, 'Formal Coat', 'ad', 3000.00, 'images (1).jpg', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(19, 'Mens Sweeter', 'jg', 1600.00, 'Winter-fashion-men-burst-sweater.png', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(20, 'T shirt', 'ssds', 800.00, 'IN-Mens-Apparel-Voodoo-Tiles-09._V333872612_.jpg', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(21, 'Yellow T shirt ', 'yello t shirt with pant', 1300.00, '1.0x0.jpg', 'Kids Wear', 'Cloth Brand', NULL, NULL),
(22, 'Girls cloths', 'sadsf', 1900.00, 'GirlsClothing_Widgets.jpg', 'Kids Wear', 'Cloth Brand', NULL, NULL),
(23, 'Blue T shirt', 'g', 700.00, 'images.jpg', 'Kids Wear', 'Cloth Brand', NULL, NULL),
(24, 'Yellow girls dress', 'as', 750.00, 'images (3).jpg', 'Kids Wear', 'Cloth Brand', NULL, NULL),
(25, 'Formal look', 'sd', 690.00, 'image28.jpg', 'Kids Wear', 'Cloth Brand', NULL, NULL),
(26, 'Book Shelf', 'book shelf', 2500.00, 'furniture-book-shelf-250x250.jpg', 'Furnitures', '0', NULL, NULL),
(27, 'Refrigerator', 'Refrigerator', 35000.00, 'CT_WM_BTS-BTC-AppliancesHome_20150723.jpg', 'Home Appliances', 'Samsung', NULL, NULL),
(28, 'Emergency Light', 'Emergency Light', 1000.00, 'emergency light.JPG', 'Home Appliances', 'motorolla', NULL, NULL),
(29, 'Vaccum Cleaner', 'Vaccum Cleaner', 6000.00, 'images (2).jpg', 'Home Appliances', '0', NULL, NULL),
(30, 'Iron', 'gj', 1500.00, 'iron.JPG', 'Home Appliances', 'LG', NULL, NULL),
(31, 'LED TV', 'LED TV', 20000.00, 'images (4).jpg', 'Home Appliances', 'LG', NULL, NULL),
(32, 'Microwave Oven', 'Microwave Oven', 3500.00, 'images.jpg', 'Home Appliances', 'motorolla', NULL, NULL),
(33, 'Mixer Grinder', 'Mixer Grinder', 2500.00, 'singer-mixer-grinder-mg-46-medium_4bfa018096c25dec7ba0af40662856ef.jpg', 'Home Appliances', 'LG', NULL, NULL),
(34, 'Formal girls dress', 'Formal girls dress', 3000.00, 'girl-walking.jpg', 'Ladies Wears', 'Cloth Brand', NULL, NULL),
(35, 'Samsung Galaxy Note 3', '0', 10000.00, 'samsung_galaxy_note3_note3neo.JPG', 'Electronics', 'Samsung', NULL, NULL),
(36, 'Samsung Galaxy Note 3', '', 10000.00, 'samsung_galaxy_note3_note3neo.JPG', 'Electronics', 'Samsung', NULL, NULL),
(37, 'Laptop', 'nbk', 650.00, 'product01.png', 'Kids Wear', 'Cloth Brand', NULL, NULL),
(38, 'Headphones', 'Headphones', 250.00, 'product05.png', 'Electronics', '7', NULL, NULL),
(39, 'Headphones', 'Headphones', 250.00, 'product05.png', 'Electronics', '7', NULL, NULL),
(40, 'boys shirts', 'shirts', 350.00, 'pm1.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(41, 'boys shirts', 'shirts', 270.00, 'pm2.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(42, 'boys shirts', 'shirts', 453.00, 'pm3.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(43, 'boys shirts', 'shirts', 220.00, 'ms1.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(44, 'boys shirts', 'shirts', 290.00, 'ms2.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(45, 'boys shirts', 'shirts', 259.00, 'ms3.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(46, 'boys shirts', 'shirts', 299.00, 'pm7.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(47, 'boys shirts', 'shirts', 260.00, 'i3.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(48, 'boys shirts', 'shirts', 350.00, 'pm9.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(49, 'boys shirts', 'shirts', 855.00, 'a2.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(50, 'boys shirts', 'shirts', 150.00, 'pm11.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(51, 'boys shirts', 'shirts', 215.00, 'pm12.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(52, 'boys shirts', 'shirts', 299.00, 'pm13.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(53, 'boys Jeans Pant', 'Pants', 550.00, 'pt1.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(54, 'boys Jeans Pant', 'pants', 460.00, 'pt2.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(55, 'boys Jeans Pant', 'pants', 470.00, 'pt3.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(56, 'boys Jeans Pant', 'pants', 480.00, 'pt4.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(57, 'boys Jeans Pant', 'pants', 360.00, 'pt5.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(58, 'boys Jeans Pant', 'pants', 550.00, 'pt6.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(59, 'boys Jeans Pant', 'pants', 390.00, 'pt7.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(60, 'boys Jeans Pant', 'pants', 399.00, 'pt8.JPG', 'Mens Wear', 'Cloth Brand', NULL, NULL),
(61, 'Samsung galaxy s7', 'Samsung galaxy s7', 5000.00, 'product07.png', 'Electronics', 'Samsung', NULL, NULL),
(62, 'sony Headphones', 'sony Headphones', 3500.00, 'product02.png', 'Electronics Gadgets', 'Samsung', NULL, NULL),
(63, 'samsung Headphones', 'samsung Headphones', 3500.00, 'product05.png', 'Electronics Gadgets', 'Samsung', NULL, NULL),
(64, 'HP i5 laptop', 'HP i5 laptop', 5500.00, 'product01.png', 'Electronics', 'HP', NULL, NULL),
(65, 'HP i7 laptop 8gb ram', 'HP i7 laptop 8gb ram', 5500.00, 'product03.png', 'Electronics', 'HP', NULL, NULL),
(66, 'sony note 6gb ram', 'sony note 6gb ram', 4500.00, 'product04.png', 'Electronics', 'LG', NULL, NULL),
(67, 'MSV laptop 16gb ram NVIDEA Graphics', 'MSV laptop 16gb ram', 5499.00, 'product06.png', 'Electronics', 'motorolla', NULL, NULL),
(68, 'dell laptop 8gb ram intel integerated Graphics', 'dell laptop 8gb ram intel integerated Graphics', 4579.00, 'product08.png', 'Electronics', 'LG', NULL, NULL),
(69, 'camera with 3D pixels', 'camera with 3D pixels', 2569.00, 'product09.png', 'Electronics Gadgets', 'Samsung', NULL, NULL),
(70, 'ytrfdkjsd', 'sdfhgh', 12343.00, '1542455446_thythtf .jpeg', 'Electronics', 'HP', NULL, NULL),
(71, 'Kids blue dress', 'blue dress', 300.00, '1543993724_pg4.jpg', 'Kids Wear', 'Cloth Brand', NULL, NULL),
(128, 'Selfie Stick', 'Selfie Stick', 1000.00, 'OIP (2).jpg', 'Electronics', 'Samsung', NULL, NULL),
(130, 'Smart Watch', 'Smart Watch', 50.00, 'Screenshot 2026-05-02 194904.png', 'Electronics', 'Samsung', NULL, NULL),
(131, 'Laptop acer', 'Laptop acer', 10000.00, 'wp2603432.jpg', '1', 'C# Product', NULL, NULL),
(132, 'acer laptp', 'acer laptp', 15000.00, 'afp_2020-11-19_19-15-37.jpg', '1', '1', NULL, NULL),
(133, 'Infinix note 30', 'Cellphone', 150000.00, 'Screenshot 2026-05-02 194956.png', 'Electronics', 'Other Brand', NULL, NULL),
(134, 'Air Things', 'Example1', 120000.00, 'Screenshot 2026-05-02 195128.png', 'Electronics', 'HP', NULL, NULL),
(135, 'Washing Machine', 'sample', 122222.00, 'Screenshot 2026-05-02 195042.png', 'Electronics', 'Samsung', NULL, NULL),
(138, 'Done.', 'Done.', 100.00, 'Screenshot 2026-04-26 201836.png', 'Home Appliances', 'LG', NULL, NULL),
(139, 'done11', 'Humana ni uy haha nice', 1200.00, 'Acer_Wallpaper_03_5000x2814.jpg', 'Electronics', 'LG', NULL, NULL),
(140, 'Ebike', 'Ebike speed', 10000.00, 'Screenshot 2026-05-14 114600.png', 'Electronics', 'Other Brand', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_id_map`
--

CREATE TABLE `product_id_map` (
  `map_id` int(11) NOT NULL,
  `php_product_id` int(11) NOT NULL,
  `main_product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `stock_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `last_updated` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`stock_id`, `product_id`, `quantity`, `last_updated`) VALUES
(4, 130, 0, '2026-04-24 18:23:50'),
(5, 131, 0, '2026-04-24 18:37:04'),
(6, 132, 0, '2026-04-24 18:46:28'),
(7, 133, 2, '2026-04-24 20:40:31'),
(8, 134, 0, '2026-04-24 19:29:42'),
(9, 135, 12, '2026-04-24 20:38:46'),
(13, 63, 10, '2026-04-28 09:56:05'),
(14, 12, 10, '2026-04-26 20:33:46'),
(15, 128, 5, '2026-04-26 20:36:09'),
(16, 138, 3, '2026-05-02 18:10:02'),
(17, 139, 5, '2026-04-26 21:07:02'),
(18, 39, 4, '2026-04-29 11:24:37'),
(19, 4, 4, '2026-04-30 19:25:00'),
(20, 140, 0, '2026-05-14 11:46:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`order_detail_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `php_product_id` (`php_product_id`),
  ADD UNIQUE KEY `product_code` (`product_code`);

--
-- Indexes for table `product_id_map`
--
ALTER TABLE `product_id_map`
  ADD PRIMARY KEY (`map_id`),
  ADD UNIQUE KEY `unique_php_product` (`php_product_id`),
  ADD UNIQUE KEY `unique_main_product` (`main_product_id`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`stock_id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `order_detail_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT for table `product_id_map`
--
ALTER TABLE `product_id_map`
  MODIFY `map_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `stock`
--
ALTER TABLE `stock`
  ADD CONSTRAINT `stock_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
