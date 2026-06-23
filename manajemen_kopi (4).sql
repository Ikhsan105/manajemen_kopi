-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 13, 2026 at 10:39 AM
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
-- Database: `manajemen_kopi`
--

-- --------------------------------------------------------

--
-- Table structure for table `bahan_baku`
--

CREATE TABLE `bahan_baku` (
  `id_bahan` int(11) NOT NULL,
  `id_satuan` int(11) NOT NULL,
  `nama_bahan` varchar(100) NOT NULL,
  `stok` decimal(10,2) DEFAULT 0.00,
  `stok_minimum` decimal(10,2) DEFAULT 0.00,
  `harga_beli_default` decimal(12,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bahan_baku`
--

INSERT INTO `bahan_baku` (`id_bahan`, `id_satuan`, `nama_bahan`, `stok`, `stok_minimum`, `harga_beli_default`, `created_at`, `updated_at`) VALUES
(1, 1, 'Biji Kopi Arabika', 4982.00, 1000.00, 180.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(2, 1, 'Biji Kopi Robusta', 3000.00, 500.00, 100.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(3, 2, 'Air Mineral', 50000.00, 10000.00, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(4, 2, 'Fresh Milk', 29530.00, 5000.00, 18.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(5, 1, 'Gula Aren', 5000.00, 1000.00, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(6, 2, 'Simple Syrup', 5000.00, 1000.00, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(7, 2, 'Caramel Syrup', 3000.00, 500.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(8, 2, 'Hazelnut Syrup', 3000.00, 500.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(9, 2, 'Vanilla Syrup', 3000.00, 500.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(10, 2, 'Pandan Syrup', 3000.00, 500.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(11, 2, 'Rum Syrup', 3000.00, 500.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(12, 1, 'Matcha Powder', 3000.00, 500.00, 95.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(13, 1, 'Red Velvet Powder', 3000.00, 500.00, 75.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(14, 1, 'Chocolate Powder', 3000.00, 500.00, 80.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(15, 1, 'Green Tea Powder', 3000.00, 500.00, 80.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(16, 1, 'Thai Tea Powder', 2960.00, 500.00, 55.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(17, 1, 'Avocado Powder', 2980.00, 500.00, 80.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(18, 1, 'Boba', 3000.00, 500.00, 35.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(19, 1, 'Lychee', 3000.00, 500.00, 45.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(20, 3, 'Jeruk Nipis', 100.00, 20.00, 1000.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(21, 1, 'Daun Mint', 500.00, 100.00, 50.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(22, 2, 'Soda Water', 10000.00, 2000.00, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(23, 3, 'Regal Biscuit', 200.00, 30.00, 800.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(24, 3, 'Cup Plastik', 497.00, 100.00, 500.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(25, 1, 'Kentang Frozen', 5000.00, 1000.00, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(26, 1, 'Singkong', 5000.00, 1000.00, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(27, 1, 'Tempe', 3000.00, 500.00, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(28, 3, 'Tahu Bakso', 200.00, 30.00, 1500.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(29, 3, 'Pisang', 200.00, 30.00, 1000.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(30, 3, 'Timus Lumer', 200.00, 30.00, 1000.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(31, 3, 'Bakso Sapi', 300.00, 50.00, 1000.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(32, 3, 'Roti Tawar', 200.00, 30.00, 800.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(33, 1, 'Ayam', 4850.00, 1000.00, 45.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(34, 1, 'Beras', 9900.00, 2000.00, 15.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(35, 1, 'Sambal Geprek', 2970.00, 500.00, 35.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(36, 1, 'Rempah Wedang Uwuh', 1000.00, 200.00, 80.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(37, 1, 'Jahe', 3000.00, 500.00, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(38, 1, 'Serai', 1000.00, 200.00, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(39, 1, 'Teh', 1000.00, 200.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(40, 2, 'Susu Kental Manis', 5000.00, 1000.00, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(41, 1, 'Margarin', 2000.00, 300.00, 40.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(42, 2, 'Minyak Goreng', 9970.00, 2000.00, 17.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(43, 1, 'Tepung Bumbu', 4970.00, 1000.00, 12.00, '2026-05-04 14:36:41', '2026-05-04 21:33:06'),
(44, 2, 'Saus/Topping Rasa', 3000.00, 500.00, 50.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(45, 2, 'Caramel Sauce', 2000.00, 300.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(46, 2, 'Chocolate Sauce', 2000.00, 300.00, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(47, 2, 'Saus Bakar', 3000.00, 500.00, 35.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(48, 1, 'Gula Pasir', 5000.00, 1000.00, 16.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `detail_pembelian`
--

CREATE TABLE `detail_pembelian` (
  `id_detail_pembelian` int(11) NOT NULL,
  `id_pembelian` int(11) NOT NULL,
  `id_bahan` int(11) NOT NULL,
  `qty` decimal(10,2) NOT NULL,
  `harga_beli` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `detail_penjualan`
--

CREATE TABLE `detail_penjualan` (
  `id_detail_penjualan` int(11) NOT NULL,
  `id_penjualan` int(11) NOT NULL,
  `id_menu` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_penjualan`
--

INSERT INTO `detail_penjualan` (`id_detail_penjualan`, `id_penjualan`, `id_menu`, `qty`, `harga`, `subtotal`) VALUES
(1, 1, 12, 2, 22000.00, 44000.00),
(2, 1, 36, 1, 13000.00, 13000.00),
(3, 2, 6, 1, 23000.00, 23000.00),
(4, 2, 39, 2, 10000.00, 20000.00),
(5, 3, 25, 1, 24000.00, 24000.00),
(6, 3, 45, 1, 12000.00, 12000.00),
(7, 4, 9, 1, 30000.00, 30000.00),
(8, 4, 41, 1, 13000.00, 13000.00),
(9, 4, 37, 1, 10000.00, 10000.00),
(10, 5, 46, 2, 22000.00, 44000.00),
(11, 5, 27, 2, 13000.00, 26000.00),
(12, 6, 1, 1, 17000.00, 17000.00),
(13, 6, 2, 1, 17000.00, 17000.00),
(14, 6, 36, 2, 13000.00, 26000.00),
(15, 7, 10, 2, 30000.00, 60000.00),
(16, 7, 43, 1, 12000.00, 12000.00),
(17, 8, 47, 3, 13000.00, 39000.00),
(18, 8, 39, 1, 10000.00, 10000.00),
(19, 9, 13, 1, 27000.00, 27000.00),
(20, 9, 14, 1, 27000.00, 27000.00),
(21, 9, 45, 2, 12000.00, 24000.00),
(22, 10, 26, 2, 19000.00, 38000.00),
(23, 10, 42, 1, 13000.00, 13000.00),
(24, 11, 3, 1, 35000.00, 35000.00),
(25, 11, 44, 1, 12000.00, 12000.00),
(26, 12, 24, 1, 24000.00, 24000.00),
(27, 12, 28, 1, 17000.00, 17000.00),
(28, 12, 38, 2, 9000.00, 18000.00),
(29, 13, 17, 1, 30000.00, 30000.00),
(30, 13, 36, 1, 13000.00, 13000.00),
(31, 13, 41, 1, 13000.00, 13000.00),
(32, 14, 18, 1, 23000.00, 23000.00),
(33, 14, 19, 1, 23000.00, 23000.00),
(34, 14, 49, 1, 13000.00, 13000.00),
(35, 15, 20, 2, 13000.00, 26000.00),
(36, 15, 21, 1, 18000.00, 18000.00),
(37, 15, 40, 2, 9000.00, 18000.00),
(38, 16, 23, 1, 27000.00, 27000.00),
(39, 16, 27, 2, 13000.00, 26000.00),
(40, 16, 46, 1, 22000.00, 22000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kategori_menu`
--

CREATE TABLE `kategori_menu` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori_menu`
--

INSERT INTO `kategori_menu` (`id_kategori`, `nama_kategori`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Kopi', 'Minuman berbasis kopi/espresso, manual brew, dan kopi susu', '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(2, 'Non Kopi', 'Minuman tanpa kopi seperti milk based, tea, dan cokelat', '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(3, 'Camilan Tradisional', 'Snack/camilan pendamping minuman', '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(4, 'Makanan', 'Menu makanan utama', '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(5, 'Minuman Tradisional', 'Minuman rempah dan wedang tradisional', '2026-05-04 14:36:41', '2026-05-04 14:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id_menu` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `nama_menu` varchar(100) NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `deskripsi` varchar(200) DEFAULT NULL,
  `status_menu` enum('tersedia','habis') DEFAULT 'tersedia',
  `foto_menu` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id_menu`, `id_kategori`, `nama_menu`, `harga`, `deskripsi`, `status_menu`, `foto_menu`, `created_at`, `updated_at`) VALUES
(1, 1, 'Americano Hot/Ice', 17000.00, 'Espresso dengan air mineral', 'tersedia', 'kopi-hitam.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(2, 1, 'Long Black Hot/Ice', 17000.00, 'Air mineral dengan espresso', 'tersedia', 'kopi-hitam.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(3, 1, 'Tentrem Tropical Presso (Ice)', 35000.00, 'Espresso, lychee, lime, mint, soda water, dan flavour', 'tersedia', 'tropical-presso.jpg', '2026-05-04 14:36:41', '2026-05-04 16:41:09'),
(4, 1, 'Espresso Rum Ice', 25000.00, 'Espresso dengan rum syrup', 'tersedia', 'espresso-rum.jpg', '2026-05-04 14:36:41', '2026-05-04 16:41:09'),
(5, 1, 'Espresso Shake (Ice)', 18000.00, 'Espresso dengan flavour syrup', 'tersedia', 'kopi-susu.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(6, 1, 'Coffee Latte Ice/Hot', 23000.00, 'Single espresso dengan fresh milk', 'tersedia', 'kopi-susu.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(7, 1, 'Cappucino Ice/Hot', 23000.00, 'Espresso dengan fresh milk foam', 'tersedia', 'kopi-susu.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(8, 1, 'Cappucino Boba', 22000.00, 'Espresso, fresh milk, dan boba', 'tersedia', 'boba-brown-sugar.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(9, 1, 'Caramel Machiato Ice', 30000.00, 'Espresso, fresh milk, flavour, dan caramel sauce', 'tersedia', 'kopi-caramel.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(10, 1, 'Matcha Presso Ice/Hot', 30000.00, 'Matcha dengan espresso dan fresh milk', 'tersedia', 'matcha.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(11, 1, 'Redpresso Ice/Hot', 30000.00, 'Red velvet dengan espresso dan fresh milk', 'tersedia', 'red-velvet.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(12, 1, 'Es Kopi Susu Kekinian (Gula Aren)', 22000.00, 'Espresso, gula aren, flavour, dan fresh milk', 'tersedia', 'kopi-gula-aren.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(13, 1, 'Kopi Susu Caramel', 27000.00, 'Espresso, fresh milk, dan caramel flavour', 'tersedia', 'kopi-caramel.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(14, 1, 'Kopi Susu Hazelnut', 27000.00, 'Espresso, fresh milk, dan hazelnut flavour', 'tersedia', 'kopi-hazelnut.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(15, 1, 'Kopi Susu Pandan Jawa Ice', 27000.00, 'Espresso, fresh milk, dan pandan flavour', 'tersedia', 'kopi-pandan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(16, 1, 'Kopi Susu Vanilla', 27000.00, 'Espresso, fresh milk, dan vanilla flavour', 'tersedia', 'kopi-vanilla.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(17, 1, 'Kopi Susu Regal Rum', 30000.00, 'Espresso, fresh milk, rum syrup, dan topping regal', 'tersedia', 'kopi-regal-rum.jpg', '2026-05-04 14:36:41', '2026-05-04 16:41:09'),
(18, 1, 'V60', 23000.00, 'Manual brew V60', 'tersedia', 'kopi-hitam.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(19, 1, 'Japanesse Ice', 23000.00, 'Manual brew japanese ice', 'tersedia', 'kopi-hitam.jpg', '2026-05-04 14:36:41', '2026-05-04 16:41:09'),
(20, 1, 'Tubruk Robusta', 13000.00, 'Kopi tubruk robusta dengan ampas', 'tersedia', 'kopi-hitam.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(21, 1, 'Tubruk Arabika', 18000.00, 'Kopi tubruk arabika dengan ampas', 'tersedia', 'kopi-hitam.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(22, 1, 'Vietnam Drip', 20000.00, 'Kopi vietnam drip dengan susu kental manis', 'tersedia', 'kopi-hitam.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(23, 1, 'Kopi Susu Avocado', 27000.00, 'Avocado powder, espresso, dan fresh milk', 'tersedia', 'kopi-avocado.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(24, 2, 'Red Velvet', 24000.00, 'Red velvet dengan fresh milk', 'tersedia', 'red-velvet.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(25, 2, 'Matcha', 24000.00, 'Matcha dengan fresh milk', 'tersedia', 'matcha.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(26, 2, 'Boba Brown Sugar', 19000.00, 'Boba, palm sugar, dan fresh milk', 'tersedia', 'boba-brown-sugar.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(27, 2, 'Thai Tea', 13000.00, 'Thai tea dengan milk', 'tersedia', 'thai-tea.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(28, 2, 'Original Chocolate', 17000.00, 'Signature selected chocolate', 'tersedia', 'chocolate.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(29, 2, 'Milk Chocolate', 20000.00, 'Signature selected chocolate dengan fresh milk', 'tersedia', 'chocolate.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(30, 2, 'Milk Hazelnut', 20000.00, 'Hazelnut flavour dengan fresh milk', 'tersedia', 'susu-rasa.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(31, 2, 'Milk Vanilla', 20000.00, 'Vanilla flavour dengan fresh milk', 'tersedia', 'susu-rasa.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(32, 2, 'Milk Pandan', 21000.00, 'Pandan flavour dengan fresh milk', 'tersedia', 'susu-rasa.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(33, 2, 'Green Tea', 24000.00, 'Green tea ground dengan fresh milk', 'tersedia', 'matcha.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(34, 2, 'Milk Caramel', 20000.00, 'Caramel flavour dengan fresh milk', 'tersedia', 'susu-rasa.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(35, 2, 'Milk Avocado', 21000.00, 'Avocado powder dengan fresh milk', 'tersedia', 'susu-rasa.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(36, 3, 'French Fries', 13000.00, 'Kentang goreng', 'tersedia', 'french-fries.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(37, 3, 'Tela Tela', 10000.00, 'Camilan tela/singkong goreng', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(38, 3, 'Pohong Goreng', 9000.00, 'Pohong/singkong goreng', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(39, 3, 'Mendoan Tempe', 10000.00, 'Tempe mendoan', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(40, 3, 'Petot', 9000.00, 'Camilan tradisional petot', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(41, 3, 'Tahu Bakso Tentrem', 13000.00, 'Tahu bakso khas Tentrem', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(42, 3, 'Pisang Owol', 13000.00, 'Camilan pisang owol', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(43, 3, 'Timus Lumer Tentrem', 12000.00, 'Timus lumer khas Tentrem', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:38:58'),
(44, 3, 'Bakso Bakar', 12000.00, 'Bakso bakar dengan saus', 'tersedia', 'gorengan.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(45, 3, 'Roti Bakar', 12000.00, 'Roti bakar manis', 'tersedia', 'roti-bakar.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(46, 4, 'Ayam Geprek + Nasi', 22000.00, 'Ayam geprek dengan nasi', 'tersedia', 'ayam-geprek-nasi.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(47, 5, 'Wedang Uwuh', 13000.00, 'Minuman rempah tradisional', 'tersedia', 'wedang.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(48, 5, 'Wedang Seger', 13000.00, 'Jahe, serai, jeruk, dan rempah lain', 'tersedia', 'wedang.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(49, 5, 'Wedang Jahe', 13000.00, 'Jahe gepuk asli dengan bumbu rempah', 'tersedia', 'wedang.jpg', '2026-05-04 14:36:41', '2026-05-04 16:27:17'),
(51, 4, 'Sate Kambing', 30000.00, 'resep baru', 'habis', 'kambing-1777971237.jpg', '2026-05-04 21:30:13', '2026-05-05 01:53:57');

-- --------------------------------------------------------

--
-- Table structure for table `pemakaian_bahan_penjualan`
--

CREATE TABLE `pemakaian_bahan_penjualan` (
  `id_pemakaian` int(11) NOT NULL,
  `id_penjualan` int(11) NOT NULL,
  `id_detail_penjualan` int(11) NOT NULL,
  `id_bahan` int(11) NOT NULL,
  `qty_pakai` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pemakaian_bahan_penjualan`
--

INSERT INTO `pemakaian_bahan_penjualan` (`id_pemakaian`, `id_penjualan`, `id_detail_penjualan`, `id_bahan`, `qty_pakai`, `created_at`, `updated_at`) VALUES
(1, 16, 38, 1, 18.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(2, 16, 38, 4, 150.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(3, 16, 38, 17, 20.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(4, 16, 38, 24, 1.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(5, 16, 39, 4, 320.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(6, 16, 39, 16, 40.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(7, 16, 39, 24, 2.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(8, 16, 40, 33, 150.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(9, 16, 40, 34, 100.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(10, 16, 40, 35, 30.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(11, 16, 40, 42, 30.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06'),
(12, 16, 40, 43, 30.00, '2026-05-04 21:33:06', '2026-05-04 21:33:06');

-- --------------------------------------------------------

--
-- Table structure for table `pembelian`
--

CREATE TABLE `pembelian` (
  `id_pembelian` int(11) NOT NULL,
  `id_supplier` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tanggal_pembelian` datetime NOT NULL,
  `total_pembelian` decimal(12,2) NOT NULL,
  `catatan` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penjualan`
--

CREATE TABLE `penjualan` (
  `id_penjualan` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tanggal_penjualan` datetime NOT NULL,
  `total_penjualan` decimal(12,2) NOT NULL,
  `metode_bayar` enum('cash','qris','debit','transfer') DEFAULT 'cash',
  `catatan` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penjualan`
--

INSERT INTO `penjualan` (`id_penjualan`, `id_user`, `tanggal_penjualan`, `total_penjualan`, `metode_bayar`, `catatan`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-05-04 08:15:00', 57000.00, 'qris', 'Transaksi pagi - kopi susu dan snack', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(2, 1, '2026-05-04 08:45:00', 43000.00, 'cash', 'Transaksi pagi - latte dan mendoan', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(3, 1, '2026-05-04 09:20:00', 36000.00, 'debit', 'Transaksi minuman non kopi dan roti bakar', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(4, 1, '2026-05-04 10:05:00', 53000.00, 'qris', 'Transaksi caramel machiato dan camilan', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(5, 1, '2026-05-04 11:30:00', 70000.00, 'cash', 'Transaksi makan siang', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(6, 1, '2026-05-04 12:10:00', 60000.00, 'transfer', 'Transaksi kopi basic dan french fries', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(7, 1, '2026-05-04 13:00:00', 72000.00, 'qris', 'Transaksi matcha presso dan timus', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(8, 1, '2026-05-04 14:25:00', 49000.00, 'cash', 'Transaksi wedang dan mendoan', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(9, 1, '2026-05-04 15:00:00', 78000.00, 'qris', 'Transaksi kopi susu varian rasa', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(10, 1, '2026-05-04 16:40:00', 51000.00, 'debit', 'Transaksi boba dan pisang owol', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(11, 1, '2026-05-04 17:15:00', 47000.00, 'qris', 'Transaksi tropical presso dan bakso bakar', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(12, 1, '2026-05-04 18:05:00', 59000.00, 'cash', 'Transaksi sore non kopi dan pohong goreng', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(13, 1, '2026-05-04 19:20:00', 56000.00, 'qris', 'Transaksi malam kopi regal rum dan snack', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(14, 1, '2026-05-04 20:05:00', 59000.00, 'transfer', 'Transaksi manual brew dan wedang jahe', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(15, 1, '2026-05-04 21:00:00', 62000.00, 'cash', 'Transaksi penutup - tubruk dan petot', '2026-05-04 14:39:06', '2026-05-04 14:39:06'),
(16, 1, '2026-05-05 00:00:00', 75000.00, 'cash', NULL, '2026-05-04 21:33:06', '2026-05-04 21:33:06');

-- --------------------------------------------------------

--
-- Table structure for table `resep_menu`
--

CREATE TABLE `resep_menu` (
  `id_resep` int(11) NOT NULL,
  `id_menu` int(11) NOT NULL,
  `id_bahan` int(11) NOT NULL,
  `qty_pakai` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `resep_menu`
--

INSERT INTO `resep_menu` (`id_resep`, `id_menu`, `id_bahan`, `qty_pakai`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(2, 1, 3, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(3, 1, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(4, 2, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(5, 2, 3, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(6, 2, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(7, 3, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(8, 3, 19, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(9, 3, 20, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(10, 3, 21, 2.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(11, 3, 22, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(12, 3, 44, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(13, 3, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(14, 4, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(15, 4, 11, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(16, 4, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(17, 5, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(18, 5, 44, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(19, 5, 4, 60.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(20, 5, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(21, 6, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(22, 6, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(23, 6, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(24, 7, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(25, 7, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(26, 7, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(27, 8, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(28, 8, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(29, 8, 18, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(30, 8, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(31, 9, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(32, 9, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(33, 9, 7, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(34, 9, 45, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(35, 9, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(36, 10, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(37, 10, 12, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(38, 10, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(39, 10, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(40, 11, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(41, 11, 13, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(42, 11, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(43, 11, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(44, 12, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(45, 12, 5, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(46, 12, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(47, 12, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(48, 13, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(49, 13, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(50, 13, 7, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(51, 13, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(52, 14, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(53, 14, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(54, 14, 8, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(55, 14, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(56, 15, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(57, 15, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(58, 15, 10, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(59, 15, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(60, 16, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(61, 16, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(62, 16, 9, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(63, 16, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(64, 17, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(65, 17, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(66, 17, 11, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(67, 17, 23, 2.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(68, 17, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(69, 18, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(70, 18, 3, 250.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(71, 18, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(72, 19, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(73, 19, 3, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(74, 19, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(75, 20, 2, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(76, 20, 3, 200.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(77, 20, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(78, 21, 1, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(79, 21, 3, 200.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(80, 21, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(81, 22, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(82, 22, 3, 120.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(83, 22, 40, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(84, 22, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(85, 23, 1, 18.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(86, 23, 17, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(87, 23, 4, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(88, 23, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(89, 24, 13, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(90, 24, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(91, 24, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(92, 25, 12, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(93, 25, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(94, 25, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(95, 26, 18, 40.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(96, 26, 5, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(97, 26, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(98, 26, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(99, 27, 16, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(100, 27, 4, 160.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(101, 27, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(102, 28, 14, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(103, 28, 3, 120.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(104, 28, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(105, 29, 14, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(106, 29, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(107, 29, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(108, 30, 8, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(109, 30, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(110, 30, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(111, 31, 9, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(112, 31, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(113, 31, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(114, 32, 10, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(115, 32, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(116, 32, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(117, 33, 15, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(118, 33, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(119, 33, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(120, 34, 7, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(121, 34, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(122, 34, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(123, 35, 17, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(124, 35, 4, 180.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(125, 35, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(126, 36, 25, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(127, 36, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(128, 36, 43, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(129, 37, 26, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(130, 37, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(131, 37, 43, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(132, 38, 26, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(133, 38, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(134, 39, 27, 100.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(135, 39, 43, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(136, 39, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(137, 40, 26, 120.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(138, 40, 43, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(139, 40, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(140, 41, 28, 4.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(141, 41, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(142, 42, 29, 2.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(143, 42, 43, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(144, 42, 48, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(145, 42, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(146, 43, 30, 3.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(147, 43, 42, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(148, 44, 31, 5.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(149, 44, 47, 25.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(150, 45, 32, 2.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(151, 45, 41, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(152, 45, 46, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(153, 46, 33, 150.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(154, 46, 34, 100.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(155, 46, 35, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(156, 46, 43, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(157, 46, 42, 30.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(158, 47, 36, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(159, 47, 37, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(160, 47, 3, 200.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(161, 47, 48, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(162, 47, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(163, 48, 37, 15.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(164, 48, 38, 5.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(165, 48, 20, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(166, 48, 3, 200.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(167, 48, 48, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(168, 48, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(169, 49, 37, 20.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(170, 49, 3, 200.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(171, 49, 48, 10.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41'),
(172, 49, 24, 1.00, '2026-05-04 14:36:41', '2026-05-04 14:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id_role` int(11) NOT NULL,
  `nama_role` varchar(50) NOT NULL,
  `deskripsi` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id_role`, `nama_role`, `deskripsi`) VALUES
(1, 'staff', 'Bertugas melayani transaksi penjualan'),
(2, 'kepala', 'Mengelola operasional dan data master'),
(3, 'owner', 'Memantau usaha dan mengelola pengguna');

-- --------------------------------------------------------

--
-- Table structure for table `satuan`
--

CREATE TABLE `satuan` (
  `id_satuan` int(11) NOT NULL,
  `nama_satuan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `satuan`
--

INSERT INTO `satuan` (`id_satuan`, `nama_satuan`) VALUES
(5, 'bungkus'),
(1, 'gram'),
(2, 'ml'),
(3, 'pcs'),
(4, 'porsi');

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id_supplier` int(11) NOT NULL,
  `nama_supplier` varchar(100) NOT NULL,
  `alamat` varchar(200) DEFAULT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id_supplier`, `nama_supplier`, `alamat`, `keterangan`, `no_hp`, `email`, `updated_at`) VALUES
(1, 'Roastery Kopi Nusantara', 'Jebres, Jebres, Kota Surakarta', 'Supplier biji kopi arabika dan robusta', '081234560001', 'roastery@kopinusantara.com', '2026-05-04 14:54:42'),
(2, 'Dairy Fresh Sejahtera', 'Mojosongo, Jebres, Kota Surakarta', 'Supplier fresh milk dan susu kental manis', '081234560002', 'order@dairyfreshsejahtera.com', '2026-05-04 14:54:42'),
(3, 'Syrup & Sauce Makmur', 'Banjarsari, Banjarsari, Kota Surakarta', 'Supplier gula aren, simple syrup, syrup rasa, caramel sauce, dan chocolate sauce', '081234560003', 'sales@syrupmakmur.com', '2026-05-04 14:54:42'),
(4, 'Powder Drink Indonesia', 'Pucangsawit, Jebres, Kota Surakarta', 'Supplier matcha powder, red velvet powder, chocolate powder, green tea, thai tea, dan avocado powder', '081234560004', 'powder@drinkindonesia.com', '2026-05-04 14:54:42'),
(5, 'Frozen Food Camilan Jaya', 'Kartasura, Kartasura, Kabupaten Sukoharjo', 'Supplier kentang frozen, tahu bakso, bakso sapi, roti tawar, dan bahan camilan', '081234560005', 'frozen@camilanjaya.com', '2026-05-04 14:54:42'),
(6, 'Pasar Segar Karanganyar', 'Cangakan, Karanganyar, Kabupaten Karanganyar', 'Supplier jeruk nipis, daun mint, singkong, tempe, pisang, beras, jahe, serai, dan teh', '081234560006', 'pasarsegar@karanganyar.com', '2026-05-04 14:54:42'),
(7, 'Rempah Wedang Tradisi', 'Laweyan, Laweyan, Kota Surakarta', 'Supplier rempah wedang uwuh, jahe, serai, teh, dan bahan minuman tradisional', '081234560007', 'rempah@wedangtradisi.com', '2026-05-04 14:54:42'),
(8, 'Kemasan Kopi Prima', 'Grogol, Grogol, Kabupaten Sukoharjo', 'Supplier cup plastik dan kebutuhan kemasan minuman', '081234560008', 'kemasan@kopiprima.com', '2026-05-04 14:54:42'),
(9, 'Sembako Dapur Makmur', 'Colomadu, Colomadu, Kabupaten Karanganyar', 'Supplier minyak goreng, tepung bumbu, margarin, gula pasir, ayam, dan bahan dapur umum', '081234560009', 'sembako@dapurmakmur.com', '2026-05-04 14:54:42');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `id_role` int(11) NOT NULL,
  `nama_user` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `status_user` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `id_role`, `nama_user`, `username`, `email`, `password`, `no_hp`, `status_user`, `created_at`, `updated_at`) VALUES
(1, 1, 'Rina R', 'rina', 'rina@kopioemah.com', '$2y$12$sYl4vUm2h.x0nDs4qv..COhtRiUCyNwfUCsrRWnikTvDRYnJ823G6', '081234567801', 'aktif', '2026-04-16 07:12:12', '2026-04-17 08:44:07'),
(2, 2, 'Budi B', 'budi', 'budi@kopioemah.com', '$2y$12$sYl4vUm2h.x0nDs4qv..COhtRiUCyNwfUCsrRWnikTvDRYnJ823G6', '081234567802', 'aktif', '2026-04-16 07:12:12', '2026-04-17 08:44:19'),
(3, 3, 'Sari S', 'sari', 'owner@kopioemah.com', '$2y$12$sYl4vUm2h.x0nDs4qv..COhtRiUCyNwfUCsrRWnikTvDRYnJ823G6', '081234567803', 'aktif', '2026-04-16 07:12:12', '2026-04-17 08:44:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD PRIMARY KEY (`id_bahan`),
  ADD KEY `fk_bahan_satuan` (`id_satuan`);

--
-- Indexes for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD PRIMARY KEY (`id_detail_pembelian`),
  ADD KEY `fk_detail_pembelian_pembelian` (`id_pembelian`),
  ADD KEY `fk_detail_pembelian_bahan` (`id_bahan`);

--
-- Indexes for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD PRIMARY KEY (`id_detail_penjualan`),
  ADD KEY `fk_detail_penjualan_penjualan` (`id_penjualan`),
  ADD KEY `fk_detail_penjualan_menu` (`id_menu`);

--
-- Indexes for table `kategori_menu`
--
ALTER TABLE `kategori_menu`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id_menu`),
  ADD KEY `fk_menu_kategori` (`id_kategori`);

--
-- Indexes for table `pemakaian_bahan_penjualan`
--
ALTER TABLE `pemakaian_bahan_penjualan`
  ADD PRIMARY KEY (`id_pemakaian`),
  ADD KEY `fk_pemakaian_penjualan` (`id_penjualan`),
  ADD KEY `fk_pemakaian_detail_penjualan` (`id_detail_penjualan`),
  ADD KEY `fk_pemakaian_bahan` (`id_bahan`);

--
-- Indexes for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`id_pembelian`),
  ADD KEY `fk_pembelian_supplier` (`id_supplier`),
  ADD KEY `fk_pembelian_user` (`id_user`);

--
-- Indexes for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`id_penjualan`),
  ADD KEY `fk_penjualan_user` (`id_user`);

--
-- Indexes for table `resep_menu`
--
ALTER TABLE `resep_menu`
  ADD PRIMARY KEY (`id_resep`),
  ADD UNIQUE KEY `uq_resep_menu` (`id_menu`,`id_bahan`),
  ADD KEY `fk_resep_menu_bahan` (`id_bahan`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_role`),
  ADD UNIQUE KEY `nama_role` (`nama_role`);

--
-- Indexes for table `satuan`
--
ALTER TABLE `satuan`
  ADD PRIMARY KEY (`id_satuan`),
  ADD UNIQUE KEY `nama_satuan` (`nama_satuan`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id_supplier`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_role` (`id_role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  MODIFY `id_bahan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  MODIFY `id_detail_pembelian` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  MODIFY `id_detail_penjualan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `kategori_menu`
--
ALTER TABLE `kategori_menu`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id_menu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `pemakaian_bahan_penjualan`
--
ALTER TABLE `pemakaian_bahan_penjualan`
  MODIFY `id_pemakaian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pembelian`
--
ALTER TABLE `pembelian`
  MODIFY `id_pembelian` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `id_penjualan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `resep_menu`
--
ALTER TABLE `resep_menu`
  MODIFY `id_resep` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=173;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id_role` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `satuan`
--
ALTER TABLE `satuan`
  MODIFY `id_satuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id_supplier` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD CONSTRAINT `fk_bahan_satuan` FOREIGN KEY (`id_satuan`) REFERENCES `satuan` (`id_satuan`);

--
-- Constraints for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD CONSTRAINT `fk_detail_pembelian_bahan` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_baku` (`id_bahan`),
  ADD CONSTRAINT `fk_detail_pembelian_pembelian` FOREIGN KEY (`id_pembelian`) REFERENCES `pembelian` (`id_pembelian`) ON DELETE CASCADE;

--
-- Constraints for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD CONSTRAINT `fk_detail_penjualan_menu` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`),
  ADD CONSTRAINT `fk_detail_penjualan_penjualan` FOREIGN KEY (`id_penjualan`) REFERENCES `penjualan` (`id_penjualan`) ON DELETE CASCADE;

--
-- Constraints for table `menu`
--
ALTER TABLE `menu`
  ADD CONSTRAINT `fk_menu_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_menu` (`id_kategori`);

--
-- Constraints for table `pemakaian_bahan_penjualan`
--
ALTER TABLE `pemakaian_bahan_penjualan`
  ADD CONSTRAINT `fk_pemakaian_bahan` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_baku` (`id_bahan`),
  ADD CONSTRAINT `fk_pemakaian_detail_penjualan` FOREIGN KEY (`id_detail_penjualan`) REFERENCES `detail_penjualan` (`id_detail_penjualan`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pemakaian_penjualan` FOREIGN KEY (`id_penjualan`) REFERENCES `penjualan` (`id_penjualan`) ON DELETE CASCADE;

--
-- Constraints for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD CONSTRAINT `fk_pembelian_supplier` FOREIGN KEY (`id_supplier`) REFERENCES `supplier` (`id_supplier`),
  ADD CONSTRAINT `fk_pembelian_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD CONSTRAINT `fk_penjualan_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `resep_menu`
--
ALTER TABLE `resep_menu`
  ADD CONSTRAINT `fk_resep_menu_bahan` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_baku` (`id_bahan`),
  ADD CONSTRAINT `fk_resep_menu_menu` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`id_role`) REFERENCES `roles` (`id_role`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
