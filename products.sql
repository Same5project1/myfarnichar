-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 14, 2026 at 01:49 PM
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
-- Database: `javaproject1`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `p_id` int(11) NOT NULL,
  `p_name` varchar(255) NOT NULL,
  `p_category` varchar(100) DEFAULT NULL,
  `p_price` double DEFAULT NULL,
  `p_description` text DEFAULT NULL,
  `p_image_url` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`p_id`, `p_name`, `p_category`, `p_price`, `p_description`, `p_image_url`) VALUES
(2, 'Luxury Sofa Set', 'Living Room', 85000, '7 Seater premium sofa', 'images/products/fcfde77f-8f47-46ea-a49e-84b23acd148c_download.jpg'),
(3, 'Dining Table', 'Living Room', 5600, '6 Seater marble dining table', 'images/products/cb7198f8-232b-4272-b7f8-65cc095f2e83_download (1).jpg'),
(8, 'dubal bed', 'Bedroom', 65999, 'Searching for \"furniture bed\" (farnichar bed) brings up a wide range of designs, from sleek modern platform beds and elegant upholstered frames to classic solid wood cots with ample storage space.', 'images/products/20664557-9530-410f-a059-8c1a0016d427_download (3).jpg'),
(10, 'Fabric Sofa Sets', 'Office', 80000, 'Dimensions: The 3-seater measures \r\n\r\n\r\n inches (\r\n\r\n\r\n) with a comfortable 18-inch seating height.', 'images/products/b7e88699-4910-431b-a62f-750971a4818d_download (2).jpg'),
(11, 'Rajwada Bed', 'Bedroom', 100000, 'Sankheda Rajwadi Style: Originating from Gujarat, these sets are famous for their ornate lacquerwork and hand-painted floral or geometric motifs.\r\nMaterial: Primarily crafted from seasoned Teak wood.\r\nFinish: Features a high-gloss lacquered surface, typically in vibrant combinations of gold, maroon, and brown.', 'images/products/f177555f-129c-4ab2-9d33-d134b75247be_download (4).jpg'),
(12, 'Green Soul Vienna High Back Ergonomic|home & Office Use|premium Finish|ultra Comfort Leatherette Office Executive Chair', 'Office', 15000, 'Features a solid wood frame for durability, upholstered with premium leatherette and memory foam cushions. It includes a butterfly mechanism for tilting (90-135 degrees) and fixed padded armrests for long-hour support.', 'images/products/2809f5c6-e2eb-4db6-81d9-82a892a58f83_download (5).jpg'),
(13, 'Hawley Solid Wood Study Chair', 'Living Room', 6999, 'Made of high-grade Sheesham wood with a slatted back and upholstered seat. Available at Urban Ladder in Mahogany or Teak finishes for â¹6,999.', 'images/products/f88fea49-6532-40e0-a5ff-d3155685d2d6_images.jpg'),
(14, 'Comfort Rocking Chair.', 'Bedroom', 2990, 'The size of the rocking chair is 125 (L) x 67 (W) x 89 (H) cm, the maximum load is 200 kg, the material is wood + breathable fabric / artificial leather, the seat cushion uses a high-density sponge, a pillow. The chair is suitable for lunch break in the office, and the elderly relax, etc.\r\nTHICK PADDED SEAT CUSHION - Designed with thick cushion and high density sponge inside, the whole recreational rocker is soft enough for you to enjoy and relax your body after tired work. Its fabric cover is wear-resistant and skin-friendly', 'images/products/0601841c-34ab-4d16-bf1e-693daa475169_images (1).jpg'),
(15, 'Modular Kitchen Furniture', 'Kitchen', 299999, 'Modular Kitchen Furniture at â¹ 1800/sq ft in Bengaluru | ID: 2854417521355', 'images/products/6ba7602c-3245-40c5-b895-a55a2c5ad1a2_kitchen-furniture.jpg'),
(16, 'Wooden Modular Kitchen ', 'Kitchen', 310000, 'Wooden Modular Kitchen Designing Services at â¹ 1600/sq ft in Noida | ID: 2853676527573', 'images/products/de94ad5a-6108-4648-9c26-1f5a5f7edebc_download (6).jpg'),
(17, 'Wall Mounted Modern Wooden TV Unit', 'Living Room', 1100, 'Wall Mounted Modern Wooden TV Unit, For Home at â¹ 1100/square feet in Palghar | ID: 23146567155', 'images/products/3e829aee-2547-4f74-a4ba-31ea9a436650_wooden-tv-unit.jpg'),
(18, 'cupboards', 'Bedroom', 150000, 'Wakefit Wyoming Maple Sliding Wardrobe with 3 Doors Mirror Locking Feature & 1 Drawer', 'images/products/70dce77b-ddae-4d7c-a187-9671d733541a_download (7).jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`p_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `p_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
