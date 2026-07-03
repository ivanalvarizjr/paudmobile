-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 08 Jan 2026 pada 08.31
-- Versi server: 8.0.30
-- Versi PHP: 8.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sisfo_paud`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_08_161556_create_personal_access_tokens_table', 1),
(5, '2025_11_09_092800_add_phone_to_users_table', 1),
(6, '2025_11_09_130740_create_pendaftarans_table', 1),
(7, '2025_11_10_125159_add_role_to_users_table', 1),
(8, '2025_12_15_071345_fix_pendaftarans_status_column', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pendaftarans`
--

CREATE TABLE `pendaftarans` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_ortu` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp_ortu` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pendaftarans`
--

INSERT INTO `pendaftarans` (`id`, `nama_lengkap`, `email_ortu`, `no_hp_ortu`, `password`, `user_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'pan', 'user@user.com', '123123123123', '$2y$12$ihaasDOpt4VEQ/EAPZ2v0.ZJ4kkfQ01.Dfi7quZr1tvDqqjyhPxze', NULL, 'pending', '2025-12-15 00:55:13', '2026-01-07 08:57:16'),
(2, 'reja', 'pakrejak@reja.com', '123123123123', '$2y$12$8qUzkim602oqJkybsKSKs.qHBhRgQbnTJQh.pdkIwRQtrVCLak6gK', NULL, 'pending', '2026-01-07 08:55:39', '2026-01-08 01:12:21'),
(3, 'Bgas', 'ayah@gmail.com', '0987756464', '$2y$12$SV/izin/UYFfqUd8/I2uZOw4OrZOYJZwJ8/M7q4m6w7c3JlBppTZ6', NULL, 'approved', '2026-01-08 01:09:10', '2026-01-08 01:11:53');

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 2, 'auth_token', 'b6ee7178b498dd4e67378ec08ba6fb0ef762a567a773b7fa6d031878f03f791d', '[\"*\"]', NULL, NULL, '2025-12-15 00:54:16', '2025-12-15 00:54:16'),
(2, 'App\\Models\\User', 2, 'auth_token', '4db2030dae5804087fc68fa85da6a02a0bcc34cf53427d9f1c147b754d864dfb', '[\"*\"]', '2025-12-15 00:55:26', NULL, '2025-12-15 00:54:44', '2025-12-15 00:55:26'),
(4, 'App\\Models\\User', 1, 'auth_token', 'dfe0fcdda559d8cf4d16923da87bf06bc433edcae2388e2336f5e6a603f72c14', '[\"*\"]', '2026-01-07 08:38:14', NULL, '2026-01-07 08:27:36', '2026-01-07 08:38:14'),
(5, 'App\\Models\\User', 1, 'auth_token', '39bcbad2a5fdcf0a53e1bfdd9a7341112e54f97db14dba153892889408a912bc', '[\"*\"]', '2026-01-07 08:43:06', NULL, '2026-01-07 08:42:26', '2026-01-07 08:43:06'),
(9, 'App\\Models\\User', 6, 'auth_token', 'fb716765d4ddcad5b08bc7c8a8584643ba75f90dcdc0386f6fe005750f725f3b', '[\"*\"]', NULL, NULL, '2026-01-08 00:30:30', '2026-01-08 00:30:30'),
(10, 'App\\Models\\User', 6, 'auth_token', '9b99e72a980c9f4e88ac14f4beafe0391d44f45ac30162dabd211a33082950c0', '[\"*\"]', '2026-01-08 00:38:15', NULL, '2026-01-08 00:31:37', '2026-01-08 00:38:15'),
(12, 'App\\Models\\User', 7, 'auth_token', '5c359eff87e3fe676d0320a19efa7c473c2213590f6ee37d409254062a34e0a0', '[\"*\"]', NULL, NULL, '2026-01-08 00:41:08', '2026-01-08 00:41:08'),
(13, 'App\\Models\\User', 7, 'auth_token', 'a9539b46c2687b93ae028315689c2ee2f37cd954bd1f573e85f4343eff408c35', '[\"*\"]', '2026-01-08 00:42:04', NULL, '2026-01-08 00:42:03', '2026-01-08 00:42:04'),
(15, 'App\\Models\\User', 8, 'auth_token', 'f1385d58dbf79e30d671ba111e4b190a504b5a8ebee5dccb48a0012b6976a431', '[\"*\"]', NULL, NULL, '2026-01-08 01:07:12', '2026-01-08 01:07:12'),
(16, 'App\\Models\\User', 8, 'auth_token', '1b727259e2624f4a314e6e7cb1b937055df8fd718978e1dc53764cf670eaf22a', '[\"*\"]', '2026-01-08 01:09:13', NULL, '2026-01-08 01:07:37', '2026-01-08 01:09:13'),
(18, 'App\\Models\\User', 2, 'auth_token', '1ff4d9d79fd5d2f0b8618a74435b1acfb946e80d192fa0789ef664371f0ac1a9', '[\"*\"]', '2026-01-08 01:16:22', NULL, '2026-01-08 01:15:17', '2026-01-08 01:16:22');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('A4vRR9es2Z05I54c2jyfp2fxTr9LD95OP3VlxkYq', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2h1ZUQ1R2JYTlRUWXpPbWVaSkdQNDVVZE9Jajc2V0tFcXc0RmRTSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly8xMC4wLjIuMjo4MDAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1765784971),
('OaNMLU6kE8wU7M5KtGP8oQsn8QIGHrxpp5D67Les', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkRVS3pBM2dFaUJMdkxxaG5sMENLT0pCWUo1eUU5YUY2N3JnbHlLSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly8xMC4wLjIuMjo4MDAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1767857136),
('xTjVCiPr6iSsnWdfCiiP2FJLWNk4Uenj2tyK534I', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1NUTWlZcWR4RHJHVmU5VXBLbE00dTY2NXlUMXc1eTR4RXNxTEdpbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjA6Imh0dHA6Ly8xMC4wLjIuMjo4MDAwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1767799616);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin@example.com', NULL, '2025-12-15 00:43:09', '$2y$12$kcfvYMzMFT93kvDDBeSoFOV/h9W1bj.uUnhZTIEWKr4Xs.Db6Uix2', 'admin', NULL, '2025-12-15 00:43:09', '2025-12-15 00:43:09'),
(2, 'user', 'user@user.com', '123123123123', NULL, '$2y$12$ZH1KfZiu.H5umoRpAx1N/OskBsAnjVEU5Df1rkobeABDuL87QkCQe', 'user', NULL, '2025-12-15 00:54:16', '2025-12-15 00:54:16'),
(5, 'bagas', 'bagas@bagas.com', '123123123123', NULL, '$2y$12$gvW.8yOtjMmPXlpIbCewheV3tlHEV5/PsxqAupzdks1Tw5bAodKv2', 'user', NULL, '2026-01-07 08:49:48', '2026-01-07 08:49:48'),
(7, 'gas@gas.com', 'bagas@gmail.com', '123123123', NULL, '$2y$12$awuAtouPJZkgMeECqzDYne513mNrfCGAtR9AUGUXEDlSKthrmHhTG', 'user', NULL, '2026-01-08 00:41:08', '2026-01-08 00:41:08'),
(8, 'Bagas', 'gazz@gmail.com', '0897725223', NULL, '$2y$12$S5Z7S3b.J0rjGcYo3IgI3uOoV6WWWVz1XkjWa0e49Zc0.HtrKai2q', 'user', NULL, '2026-01-08 01:07:11', '2026-01-08 01:07:11'),
(9, 'danur', 'danur@gmail.com', '123123123123', NULL, '$2y$12$RybmCgyRWbO4YnQyVSodw.U9b3PE.GTJ0r.UE5p2W5Cnc3BlU61wO', 'user', NULL, '2026-01-08 01:11:27', '2026-01-08 01:11:27');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `pendaftarans`
--
ALTER TABLE `pendaftarans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pendaftarans_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `pendaftarans`
--
ALTER TABLE `pendaftarans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `pendaftarans`
--
ALTER TABLE `pendaftarans`
  ADD CONSTRAINT `pendaftarans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
