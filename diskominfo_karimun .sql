-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Feb 25, 2026 at 01:58 AM
-- Server version: 9.1.0
-- PHP Version: 8.1.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `diskominfo_karimun`
--

-- --------------------------------------------------------

--
-- Table structure for table `carousel_banners`
--

DROP TABLE IF EXISTS `carousel_banners`;
CREATE TABLE IF NOT EXISTS `carousel_banners` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `sort_order` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `is_active` (`is_active`),
  KEY `sort_order` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carousel_banners`
--

INSERT INTO `carousel_banners` (`id`, `title`, `filename`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 'bacground', '1770782622_carousel_bacground.png', '', 2, 1, '2026-02-10 21:03:42', '2026-02-10 21:03:42'),
(3, 'Karimun', '1770820206_carousel_karimun.jpg', '', 3, 1, '2026-02-11 07:30:06', '2026-02-11 07:30:06'),
(4, 'Pantai Ketam', '1770820233_carousel_pantai_ketam.jpeg', '', 4, 1, '2026-02-11 07:30:34', '2026-02-11 07:30:34');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
CREATE TABLE IF NOT EXISTS `contacts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `subject` varchar(180) NOT NULL,
  `message` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(1, 'ade maryani', 'adeemaryani908@gmail.com', 'Lapor Cepat', 'jaringan lelet\r\n', '2026-01-21 08:02:27'),
(2, 'slwaa', 'awaaacahyadi@gmail.com', 'hahukjdh', 'nasgdjjdhnmNAaaaj', '2026-01-27 03:18:20'),
(3, 'awaa', 'shajahsvav@gmail.com', 'Lapor Cepat', 'wjbwjdjwdbjwq', '2026-01-30 06:44:52'),
(4, 'haiii', 'sbambjh@gmail.com', 'sgghdswhdv', 'vashvbsdvdfasfahhgwg', '2026-01-30 06:47:33');

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

DROP TABLE IF EXISTS `images`;
CREATE TABLE IF NOT EXISTS `images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Nama identifier gambar (misal: logo, pimpinan, banner)',
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Judul/deskripsi gambar',
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Nama file gambar',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT 'Deskripsi detail',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `images`
--

INSERT INTO `images` (`id`, `name`, `title`, `filename`, `description`, `created_at`, `updated_at`) VALUES
(1, 'logo', 'Logo Diskominfo Karimun', 'logoo.png', 'Logo utama website', '2026-01-29 14:03:20', '2026-01-29 14:03:20');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
CREATE TABLE IF NOT EXISTS `news` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `slug` varchar(240) NOT NULL,
  `type` enum('berita','pengumuman','foto','video') NOT NULL DEFAULT 'berita',
  `excerpt` varchar(300) DEFAULT NULL,
  `content` mediumtext NOT NULL,
  `cover` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `kategori` varchar(30) NOT NULL DEFAULT 'artikel',
  `author_id` int DEFAULT NULL,
  `author_name` varchar(255) DEFAULT NULL,
  `views` int DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `slug`, `type`, `excerpt`, `content`, `cover`, `created_at`, `kategori`, `author_id`, `author_name`, `views`) VALUES
(1, 'Peluncuran Layanan Pengaduan Digital', 'peluncuran-layanan-pengaduan-digital', 'berita', 'Kanal pengaduan digital terintegrasi untuk masyarakat.', '<p>Diskominfo menghadirkan kanal pengaduan digital untuk meningkatkan layanan publik...</p>', NULL, '2026-01-21 10:08:39', 'artikel', 1, NULL, 0),
(2, 'isra miraj', 'isra-miraj-1769356531', 'berita', 'jahwwfqsbagj', 'hhasabdvagsansam', 'ebe949c1fc420a0d7e153d095fbf6759.png', '2026-01-25 22:55:31', 'artikel', 1, NULL, 0),
(3, 'jhsjgagdadghh', 'jhsjgagdadghh-1769357601', 'berita', 'bsgag', '<p>sghddshsbsvsdbsdhsdjdnnshsh</p>', '174fdede446943e811cf4e5970507f21.png', '2026-01-25 16:13:21', 'artikel', 1, NULL, 0),
(4, 'Selamat Datang di Diskominfo Karimun', 'selamat-datang-di-diskominfo-karimun', 'berita', 'Website resmi Dinas Komunikasi Informatika Statistik dan Persandian Kabupaten Karimun.', '<p>Selamat datang di website resmi Dinas Komunikasi Informatika Statistik dan Persandian Kabupaten Karimun.</p><p>Kami berkomitmen untuk memberikan informasi yang akurat dan terkini tentang layanan kami.</p>', NULL, '2026-01-26 15:32:15', 'artikel', 1, NULL, 0),
(5, 'Pengumuman Libur Lebaran', 'pengumuman-libur-lebaran', 'berita', 'Informasi jadwal libur Lebaran 2026.', '<p>Diberitahukan kepada seluruh pegawai dan masyarakat bahwa kantor akan libur mulai tanggal 1 hingga 5 Mei 2026.</p>', NULL, '2026-01-26 15:32:15', 'pengumuman', 1, NULL, 0),
(6, 'bsahhhhngfdwesdhmka', 'bsahhhhngfdwesdhmka-1769425760', 'berita', 'ahashsdgsdh', '<p>ahdgshdsdusjahj</p>', '8f8b5b1650ffd4393998a22395b31951.png', '2026-01-26 11:09:20', 'pengumuman', 1, NULL, 0),
(7, 'bnashajand', 'bnashajand-1769757628', 'berita', 'sfsavsbahgqvqqnjq', '<p>wjhguhhbbsndsn<strong>ananan<em>annanm</em></strong><em>sdnnd<span style=\"text-decoration: underline;\">sndjdnsj</span></em><span style=\"text-decoration: underline;\">sbdsnd</span><br><br><br></p>', '517f044b3a2923d60f4cf7f0142f4b46.jpg', '2026-01-30 07:20:28', 'artikel', 1, NULL, 1),
(8, 'havsnahsjajs', 'havsnahsjajs-1770344524', 'berita', 'abgshggagsabsv', '<p>assbashkqhksjkajkan</p>', NULL, '2026-02-06 02:22:04', 'pengumuman', 1, NULL, 1),
(9, 'ahahahahsbabs', 'ahahahahsbabs-1770609898', 'berita', 'sahabbshsh', '<p>jhshabbvddrayaiak</p>', 'f0632b1b6e4996d68b285e31e0e0e623.jpg', '2026-02-09 04:04:58', 'artikel', 1, NULL, 0),
(10, 'ajajaiysyjahanbxnab', 'ajajaiysyjahanbxnab-1770738312', 'berita', 'ajsahsajsb', '<p>sbhasasgajsa&nbsp; dstashkas&nbsp; jashajsa ashahhsa&nbsp;<strong>asnnsas&nbsp;<em>asnajsk&nbsp;<span style=\"text-decoration: underline;\">nsajajsnajs<br></span></em></strong></p>', '93c2abc50f1963b72788d0712269794e.jpg', '2026-02-10 15:45:12', 'artikel', 1, NULL, 1),
(11, 'dhshdsjd', 'dhshdsjd-1770775537', 'berita', 'ajjsdkskd', '<p>sjnjandmadhkd</p>', '7f2dea88c790a7ddaf8e2e5b6346b709.jpg', '2026-02-11 02:05:37', 'artikel', 1, NULL, 1),
(12, 'snbasans,dmandba', 'snbasansdmandba-1770823876', 'berita', 'asjsabssabhausjnasna', '<p>jasadjajbasgvasasn</p>', '48ad22c7c1b38a258e58d954e9bb33f1.jpg', '2026-02-11 15:31:16', 'artikel', 1, NULL, 6),
(13, 'absahajbabsna', 'absahajbabsna-1770824445', 'berita', 'asnbasbansnansa s', '<p>asnaannabdjqikjnqkjbqsvsasna</p>', 'f76ffd5ab1a789d6e1c95f9e16271ab1.jpeg', '2026-02-11 15:40:45', 'artikel', NULL, 'salwa', 10),
(14, 'hsajasjvsvafahaukakskasn', 'hsajasjvsvafahaukakskasn-1771403527', 'berita', 'jsaiioansansab', '<p>jahajdadandajdjadnj</p>', NULL, '2026-02-18 08:32:07', 'pengumuman', 1, 'salwa', 1);

-- --------------------------------------------------------

--
-- Table structure for table `profile_sections`
--

DROP TABLE IF EXISTS `profile_sections`;
CREATE TABLE IF NOT EXISTS `profile_sections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `section_key` varchar(60) NOT NULL,
  `title` varchar(150) NOT NULL,
  `content` mediumtext NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `section_key` (`section_key`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `profile_sections`
--

INSERT INTO `profile_sections` (`id`, `section_key`, `title`, `content`, `image_path`, `updated_at`) VALUES
(1, 'sejarah', 'Sejarah Singkat', '<p>Dinas Komunikasi, Informatika, Statistik dan Persandian Kabupaten Karimun mempunyai tugas membantu Bupati melaksanakan urusan pemerintahan di Bidang Komunikasi, Informatika, Statistik dan Persandian yang menjadi kewenangan daerah dan tugas pembantuan yang ditugaskan kepada daerah Kabupaten. Pembentukan Dinas Kominfo Pemerintah Daerah Kabupaten Karimun merupakan implementasi dari Undang-Undang Nomor 23 Tahun 2014 tentang Pemerintahan Daerah dan Perangkat Daerah yang mengamanatkan kepada setiap pemerintah daerah untuk menyelenggarakan urusan pemerintahan wajib yang tidak berkaitan dengan pelayanan dasar, antara lain mencakup komunikasi dan informatika, statistik dan persandiian.</p>\r\n<p>Pada awal terbentuknya, Dinas Komunikasi Informatika, Statistik dan Persandian Kabupaten Karimun, merupakan Pemekaran dari Bagian Hubungan Masyarakat (Humas) setda Karimun berdasarkan Peraturan Daerah Kabupaten Karimun Nomor 7 tahun 2016 tentang Pembentukan dan Susunan Perangkat Daerah (Lembaran Daerah Kabupaten Karimun Tahun 2016 Nomor 7, Tambahan Lembaran Daerah Kabupaten Karimun Nomor 3) sebagaimana telah dirubah dengan Peraturan Daerah Kabupaten Karimun Nomor 6 Tahun 2021 tentang Pembentukan dan Susunan Perangkat Daerah ( Lembaran Daerah Kabupaten Karimun Tahun 2021 Nomor 6, Tambahan Lembaran Daerah Kabupaten Karimun Nomor 2), serta Peraturan Bupati Karimun Nomor 36 Tahun 2016 tentang Susunan Organisasi dan Uraian Tugas Dinas Daerah (Berita Daerah Kabupaten Karimun Tahun 2016 Nomor 37) sebagaimana telah dirubah beberapa kali dengan Peraturan Bupati Karimun Nomor 63 Tahun 2021 tentang Perubahan keempat Atas Peraturan Bupati Karimun Nomor 36 Tahun 2016 tentang Susunan Organisasi dan Uraian Tugas Dinas Daerah (Berita Daerah Kabupaten Karimun Tahun 2021 Nomor 64). dan Peraturan Bupati Nomor 15 2022 tentang Susunann Organisasi dan Uraian Tugas Dinas Daerah sehingga pada tanggal 23 Desember 2021 telah dilantik pejabat Struktural pada Dinas Komunikasi Informatika,Statsitik dan Persandian Kabupaten Karimun.</p>', NULL, '2026-01-24 19:42:39'),
(2, 'visi', 'Visi', '<p>\"Terwujudnya Keterbukaan Informasi Publik yang didukung Sarana, Akses dan Kualitas Layanan Komunikasi dan Informatika\".<br><br></p>', NULL, '2026-01-24 19:42:39'),
(3, 'misi', 'Misi', '<p>a. Meningkatkan kualitas layanan informasi public melalui peningkatan kinerja dan pengembangan media elektronik dan non elektronik.<br>b. Mengembangkan sarana dan prasarana TIK serta profesionalisme sumberdaya aparatur.<br>c. Meningkatkan peran Dinas dalam Database dan Informasi Daerah.<br>d. Memfasilitasi dan meningkatkan dukungan keamanan informasi internal melalui pengelolaan dan layanan persandian.</p>', NULL, '2026-01-24 19:42:39'),
(4, 'tupoksi', 'Tugas & Fungsi', '<p>Dinas Komunikasi Informatika,Statistik dan Persandian Kabupaten Karimun dibentuk berdasarkan amanat Peraturan Daerah nomor 7 Tahun 2016 tentang Pembentukan dan Susunan Perangkat Daerah (Lembaran daerah Kabupaten Karimun Tahun 2016 Nomor 7, Tambahan Lembaran Daerah Kabupaten Karimun Nomor 3) sebagaimana telah dirubah dengan Peraturan Daerah Kabupaten Karimun Nomor 6 Tahun 2021 tentang Pembentukan dan Susunan Perangkat Daerah (Lembaran Daerah Kabupaten Karimun Tahun 2021 Nomor 6, Tambahan Lembaran Daerah Kabupaten Karimun Nomor 2), serta Peraturan Bupati Karimun Nomor 36 Tahun 2016 tentang Susunan Organisasi dan Uraian Tugas Dinas Daerah (Berita Daearah Kabupaten Karimun Tahun 2016 Nomor 37) sebagaimana telah diubah beberapa kali dengan Peraturan Bupati Karimun Nomor 63 Tahun 2021 tentang Perubahan keempat Atas Peraturan Bupati Karimun Nomor 36 Tahun 2016 tentang Susunan Organisasi dan Uraian Tugas Dinas Daerah (Berita Daerah Kabupaten Karimun Tahun 2021 Nomor 64). dan Peraturan Bupati Nomor 15 Tahun 2022 tentang Susunan Organisasi Dan Uraian Tugas Dinas Daerah. Pada Tahun 2023 terjadi perubahan struktur organisasi yang dituangkan ke dalam Peraturan Bupati Karimun Nomor 77 Tahun 2023 tentang Perubahan Atas Bupati Nomor 98 Tahun 2022 tentang Susunan Organisasi dan Uraian Tugas Dinas Daerah (Berita Daerah Kabupaten Karimun Tahun 2023 Nomor 77).</p>', NULL, '2026-01-24 19:42:39'),
(5, 'struktur', 'Struktur Organisasi', '', 'struktur_1770775585.png', '2026-02-11 09:06:25'),
(6, 'kepala_dinas', 'Kepala Dinas', 'akskajn', 'kepala_1769674757.jpg', '2026-01-29 15:19:17'),
(7, 'kata_sambutan', 'Kata Sambutan', 'nhsadggajhdajbdnab', NULL, '2026-01-29 14:59:15');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
CREATE TABLE IF NOT EXISTS `services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `icon` varchar(120) NOT NULL DEFAULT 'bi bi-app-indicator',
  `description` mediumtext,
  `url` varchar(255) DEFAULT '',
  `details` json DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `name`, `icon`, `description`, `url`, `details`, `created_at`) VALUES
(6, 'Pengaduan (SP4N LAPOR)', 'bi bi-exclamation-triangle', 'Layanan pengaduan masyarakat untuk melaporkan berbagai masalah dan keluhan melalui sistem SP4N LAPOR.', '/pengaduan', '[{\"title\": \"Pengaduan Online\", \"description\": \"Layanan pengaduan melalui portal online SP4N LAPOR.\"}, {\"title\": \"Pengaduan Tatap Muka\", \"description\": \"Konsultasi dan pengaduan langsung ke kantor Diskominfo.\"}, {\"title\": \"Pengaduan Telepon\", \"description\": \"Layanan pengaduan melalui telepon ke call center.\"}, {\"title\": \"Tracking Pengaduan\", \"description\": \"Pantau status dan progress pengaduan yang diajukan.\"}, {\"title\": \"Feedback Respons\", \"description\": \"Evaluasi kualitas respons dan penyelesaian pengaduan.\"}]', '2026-01-30 20:24:36'),
(11, 'PPID', 'bi bi-file-earmark-text', 'PPID (Pejabat Pengelola Informasi dan Dokumentasi) adalah petugas yang ditunjuk untuk mengelola dan melayani permintaan informasi publik sesuai dengan Undang-Undang Nomor 14 Tahun 2008.', 'https://ppid.karimunkab.go.id', '[{\"title\": \"Permintaan Informasi\", \"description\": \"Menerima dan memproses permintaan informasi publik dari masyarakat.\"}, {\"title\": \"Akses Dokumen\", \"description\": \"Memberikan akses ke dokumen dan arsip informasi publik yang telah ditetapkan.\"}, {\"title\": \"Konsultasi\", \"description\": \"Memberikan konsultasi mengenai hak akses informasi publik.\"}, {\"title\": \"Penyelesaian Sengketa\", \"description\": \"Menyelesaikan sengketa terkait permintaan informasi publik.\"}, {\"title\": \"Publikasi Berkala\", \"description\": \"Menyediakan informasi publik yang dipublikasikan secara berkala.\"}]', '2026-02-06 08:44:40'),
(8, 'Statistik', 'bi bi-bar-chart', 'Data dan informasi statistik terkait layanan Diskominfo untuk transparansi dan analisis kinerja.', 'https://satudata.karimunkab.go.id', '[{\"title\": \"Statistik Pengaduan\", \"description\": \"Data pengaduan per bulan dan status penyelesaiannya.\"}, {\"title\": \"Statistik Layanan TIK\", \"description\": \"Informasi penggunaan layanan Aptika dan infrastruktur.\"}, {\"title\": \"Statistik Kepuasan\", \"description\": \"Data kepuasan masyarakat terhadap layanan Diskominfo.\"}, {\"title\": \"Dashboard Real-time\", \"description\": \"Monitoring real-time kinerja layanan dan sistem.\"}, {\"title\": \"Laporan Berkala\", \"description\": \"Laporan statistik bulanan, triwulanan, dan tahunan.\"}]', '2026-01-30 20:24:36'),
(9, 'TIK', 'bi bi-cpu', 'Layanan Teknologi Informasi Komunikasi menyediakan dukungan infrastruktur IT, manajemen jaringan, dan solusi digital untuk instansi pemerintah.', '/tik', '[{\"title\": \"Pengembangan Aplikasi\", \"description\": \"Pembuatan dan pengembangan sistem informasi berbasis web dan mobile.\"}, {\"title\": \"Infrastruktur Jaringan\", \"description\": \"Setup dan maintenance jaringan komputer, internet, dan konektivitas.\"}, {\"title\": \"Konsultasi TIK\", \"description\": \"Bimbingan teknis untuk implementasi teknologi informasi di OPD.\"}, {\"title\": \"Support Teknis\", \"description\": \"Troubleshooting dan pemeliharaan sistem TIK.\"}, {\"title\": \"Digitalisasi Layanan\", \"description\": \"Transformasi layanan manual menjadi digital untuk efisiensi.\"}, {\"title\": \"Pelatihan Teknologi\", \"description\": \"Edukasi dan workshop penggunaan teknologi informasi.\"}]', '2026-01-30 20:28:29'),
(10, 'Persandian', 'bi bi-shield-lock', 'Layanan Persandian menyediakan solusi keamanan informasi dan enkripsi data untuk mendukung operasional pemerintah daerah.', 'https://bit.ly/m/persandiandiskominfo', '[{\"title\": \"Keamanan Dokumen\", \"description\": \"Enkripsi dan proteksi dokumen digital pemerintah.\"}, {\"title\": \"Manajemen Akses\", \"description\": \"Pengelolaan hak akses dan autentikasi pengguna sistem.\"}, {\"title\": \"Audit Keamanan\", \"description\": \"Evaluasi dan audit keamanan informasi sistem.\"}, {\"title\": \"Backup & Recovery\", \"description\": \"Backup data dan disaster recovery untuk kontinuitas bisnis.\"}, {\"title\": \"Konsultasi Keamanan\", \"description\": \"Bimbingan teknis implementasi keamanan informasi.\"}, {\"title\": \"Incident Response\", \"description\": \"Respons cepat terhadap insiden keamanan siber.\"}]', '2026-01-30 20:30:42');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `setting_key`, `setting_value`, `created_at`, `updated_at`) VALUES
(1, 'home_background', 'assets/img/home-bg.jpg', '2026-01-29 12:01:23', '2026-01-29 12:01:23'),
(2, 'admin_dashboard_image', 'assets/img/admin-dashboard.jpg', '2026-01-29 12:01:23', '2026-01-29 12:01:23'),
(3, 'navbar_logo', 'assets/img/logoo.png', '2026-01-29 13:38:29', '2026-01-29 13:38:29'),
(4, 'profile_image', 'assets/img/profile-img.jpg', '2026-01-29 13:38:29', '2026-01-29 13:38:29');

-- --------------------------------------------------------

--
-- Table structure for table `tickers`
--

DROP TABLE IF EXISTS `tickers`;
CREATE TABLE IF NOT EXISTS `tickers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `content` text NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tickers`
--

INSERT INTO `tickers` (`id`, `content`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Pelayanan konsultasi TIK dibuka setiap hari kerja', 1, '2026-01-30 08:32:52', '2026-01-30 08:32:52'),
(2, 'Edukasi keamanan informasi untuk OPD tersedia', 1, '2026-01-30 08:32:52', '2026-01-30 08:32:52'),
(3, 'Update statistik sektoral mingguan', 1, '2026-01-30 08:32:52', '2026-01-30 08:32:52'),
(4, '<p>qbwbqsbjsamsasnabs</p>', 1, '2026-02-24 10:02:32', '2026-02-24 10:02:32'),
(5, '<p>sagjakdjkadnabdadfcabdmadmadknandn</p>', 1, '2026-02-24 10:07:48', '2026-02-24 10:07:48'),
(6, '<p>ansabsadmmadandbsd sd sbdsdjmamdbasmad</p>', 1, '2026-02-24 13:51:12', '2026-02-24 13:51:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin') NOT NULL DEFAULT 'admin',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password_hash`, `role`, `created_at`) VALUES
(1, 'Administrator', 'admin', '$2y$10$Z3CNsnjK1D90GrD0AKYkG.OaYFJ2lBOfgIxx1cVej0HeBDd6hcFHC', 'admin', '2026-01-21 10:08:39');

-- --------------------------------------------------------

--
-- Table structure for table `views_log`
--

DROP TABLE IF EXISTS `views_log`;
CREATE TABLE IF NOT EXISTS `views_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `news_id` int NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `visited_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `news_id` (`news_id`),
  KEY `visited_at` (`visited_at`)
) ENGINE=MyISAM AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `views_log`
--

INSERT INTO `views_log` (`id`, `news_id`, `ip_address`, `user_agent`, `visited_at`) VALUES
(1, 8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-10 15:32:21'),
(2, 10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-10 15:45:18'),
(3, 10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-10 15:48:31'),
(4, 10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 01:14:26'),
(5, 10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 02:04:58'),
(6, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 02:05:46'),
(7, 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 02:08:53'),
(8, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 14:31:15'),
(9, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:05:57'),
(10, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:24:45'),
(11, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:25:06'),
(12, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:30:34'),
(13, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:30:46'),
(14, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:35:58'),
(15, 12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:36:06'),
(16, 12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:40:07'),
(17, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:40:55'),
(18, 12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:41:13'),
(19, 12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:42:32'),
(20, 12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:43:08'),
(21, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:45:45'),
(22, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-11 15:56:47'),
(23, 10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:19:24'),
(24, 12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:29:22'),
(25, 8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-12 02:29:29'),
(26, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-19 01:43:06'),
(27, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-19 01:44:27'),
(28, 7, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 02:36:28'),
(29, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 02:39:07'),
(30, 13, '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36 Edg/145.0.0.0', '2026-02-24 02:43:09'),
(31, 12, '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36 Edg/145.0.0.0', '2026-02-24 06:50:10'),
(32, 14, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 06:55:40'),
(33, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 07:23:58'),
(34, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 07:32:09'),
(35, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 07:32:16'),
(36, 13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 01:32:32');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
