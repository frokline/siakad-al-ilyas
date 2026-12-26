-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: siakad_ilyas
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `audit_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pelaku_id` bigint(20) unsigned DEFAULT NULL,
  `entitas` varchar(60) NOT NULL,
  `entitas_id` bigint(20) unsigned NOT NULL,
  `versi_entitas` int(10) unsigned DEFAULT NULL,
  `aksi` varchar(40) NOT NULL,
  `sebelum` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`sebelum`)),
  `sesudah` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`sesudah`)),
  `alasan` text DEFAULT NULL,
  `waktu` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `audit_entitas_versi_unique` (`entitas`,`entitas_id`,`versi_entitas`),
  KEY `audit_log_pelaku_id_foreign` (`pelaku_id`),
  KEY `audit_entitas_waktu_index` (`entitas`,`entitas_id`,`waktu`),
  CONSTRAINT `audit_log_pelaku_id_foreign` FOREIGN KEY (`pelaku_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1506 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `berkas`
--

DROP TABLE IF EXISTS `berkas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `berkas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `diunggah_oleh` bigint(20) unsigned NOT NULL,
  `upload_token` char(36) NOT NULL,
  `storage_disk` varchar(40) NOT NULL,
  `object_key` varchar(500) NOT NULL,
  `nama_asli` varchar(255) NOT NULL,
  `label` varchar(200) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `mime_type` varchar(150) NOT NULL,
  `ekstensi` varchar(10) NOT NULL,
  `ukuran_byte` bigint(20) unsigned NOT NULL,
  `sha256` char(64) NOT NULL,
  `pemeriksaan` enum('format','clamav') NOT NULL,
  `diperiksa_at` datetime NOT NULL,
  `status` enum('menunggu','tersedia','ditolak','dihapus') NOT NULL DEFAULT 'menunggu',
  `pesan_status` varchar(255) DEFAULT NULL,
  `tersedia_at` datetime DEFAULT NULL,
  `dinonaktifkan_at` datetime DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `berkas_upload_unique` (`diunggah_oleh`,`upload_token`),
  UNIQUE KEY `berkas_object_unique` (`storage_disk`,`object_key`),
  KEY `berkas_pemilik_status_index` (`diunggah_oleh`,`status`,`id`),
  KEY `berkas_proses_index` (`status`,`created_at`),
  CONSTRAINT `berkas_diunggah_oleh_foreign` FOREIGN KEY (`diunggah_oleh`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `detail_krs`
--

DROP TABLE IF EXISTS `detail_krs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_krs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `krs_id` bigint(20) unsigned NOT NULL,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `status` enum('terdaftar','aktif','dibatalkan') NOT NULL DEFAULT 'terdaftar',
  `aktif_at` datetime DEFAULT NULL,
  `batal_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `detail_krs_kelas_unique` (`krs_id`,`kelas_kuliah_id`),
  UNIQUE KEY `detail_krs_identitas_kelas_unique` (`id`,`kelas_kuliah_id`),
  KEY `detail_krs_kelas_status_index` (`kelas_kuliah_id`,`status`),
  CONSTRAINT `detail_krs_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliah` (`id`),
  CONSTRAINT `detail_krs_krs_id_foreign` FOREIGN KEY (`krs_id`) REFERENCES `krs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `detail_paket`
--

DROP TABLE IF EXISTS `detail_paket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_paket` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `paket_semester_id` bigint(20) unsigned NOT NULL,
  `kurikulum_mata_kuliah_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `detail_paket_mata_kuliah_unique` (`paket_semester_id`,`kurikulum_mata_kuliah_id`),
  KEY `detail_paket_kurikulum_mata_kuliah_id_foreign` (`kurikulum_mata_kuliah_id`),
  CONSTRAINT `detail_paket_kurikulum_mata_kuliah_id_foreign` FOREIGN KEY (`kurikulum_mata_kuliah_id`) REFERENCES `kurikulum_mata_kuliah` (`id`),
  CONSTRAINT `detail_paket_paket_semester_id_foreign` FOREIGN KEY (`paket_semester_id`) REFERENCES `paket_semester` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dosen`
--

DROP TABLE IF EXISTS `dosen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dosen` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `kode_dosen` varchar(40) NOT NULL,
  `nidn` varchar(40) DEFAULT NULL,
  `gelar` varchar(100) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dosen_user_id_unique` (`user_id`),
  UNIQUE KEY `dosen_kode_dosen_unique` (`kode_dosen`),
  UNIQUE KEY `dosen_nidn_unique` (`nidn`),
  KEY `dosen_status_kode_dosen_index` (`status`,`kode_dosen`),
  CONSTRAINT `dosen_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `jadwal_kuliah`
--

DROP TABLE IF EXISTS `jadwal_kuliah`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jadwal_kuliah` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `hari` tinyint(3) unsigned NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `berlaku_mulai` date NOT NULL,
  `berlaku_selesai` date NOT NULL,
  `metode` enum('daring','luring','campuran') NOT NULL,
  `lokasi` varchar(150) DEFAULT NULL,
  `tautan_pertemuan` text DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `dinonaktifkan_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jadwal_identitas_kelas_unique` (`id`,`kelas_kuliah_id`),
  KEY `jadwal_kelas_aktif_hari_index` (`kelas_kuliah_id`,`aktif`,`hari`),
  KEY `jadwal_pola_index` (`aktif`,`hari`,`berlaku_mulai`,`berlaku_selesai`),
  CONSTRAINT `jadwal_kuliah_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliah` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `jenis_biaya`
--

DROP TABLE IF EXISTS `jenis_biaya`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jenis_biaya` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(30) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dinonaktifkan_at` datetime DEFAULT NULL,
  `pembuat_id` bigint(20) unsigned NOT NULL,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jenis_biaya_form_unique` (`pembuat_id`,`form_token`),
  UNIQUE KEY `jenis_biaya_kode_unique` (`kode`),
  KEY `jenis_biaya_status_kode_index` (`aktif`,`kode`),
  CONSTRAINT `jenis_biaya_pembuat_id_foreign` FOREIGN KEY (`pembuat_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `jenis_surat`
--

DROP TABLE IF EXISTS `jenis_surat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jenis_surat` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(30) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `syarat` text DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dinonaktifkan_at` datetime DEFAULT NULL,
  `pembuat_id` bigint(20) unsigned NOT NULL,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jenis_surat_form_unique` (`pembuat_id`,`form_token`),
  UNIQUE KEY `jenis_surat_kode_unique` (`kode`),
  KEY `jenis_surat_status_kode_index` (`aktif`,`kode`),
  CONSTRAINT `jenis_surat_pembuat_id_foreign` FOREIGN KEY (`pembuat_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `updated_at` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kalender_akademik`
--

DROP TABLE IF EXISTS `kalender_akademik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kalender_akademik` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `periode_akademik_id` bigint(20) unsigned NOT NULL,
  `program_studi_id` bigint(20) unsigned DEFAULT NULL,
  `pembuat_id` bigint(20) unsigned NOT NULL,
  `judul` varchar(200) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `jenis` varchar(30) NOT NULL,
  `mulai_at` datetime NOT NULL,
  `selesai_at` datetime NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draf',
  `diterbitkan_at` datetime DEFAULT NULL,
  `dibatalkan_at` datetime DEFAULT NULL,
  `catatan_perubahan` text DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kalender_form_unique` (`pembuat_id`,`form_token`),
  KEY `kalender_status_mulai_index` (`status`,`mulai_at`),
  KEY `kalender_periode_mulai_index` (`periode_akademik_id`,`mulai_at`),
  KEY `kalender_prodi_mulai_index` (`program_studi_id`,`mulai_at`),
  CONSTRAINT `kalender_akademik_pembuat_id_foreign` FOREIGN KEY (`pembuat_id`) REFERENCES `users` (`id`),
  CONSTRAINT `kalender_akademik_periode_akademik_id_foreign` FOREIGN KEY (`periode_akademik_id`) REFERENCES `periode_akademik` (`id`),
  CONSTRAINT `kalender_akademik_program_studi_id_foreign` FOREIGN KEY (`program_studi_id`) REFERENCES `program_studi` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kegiatan`
--

DROP TABLE IF EXISTS `kegiatan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kegiatan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `pertemuan_id` bigint(20) unsigned DEFAULT NULL,
  `pembuat_id` bigint(20) unsigned NOT NULL,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `jenis` enum('materi','tugas','latihan','uts','uas') NOT NULL,
  `metode` enum('informasi','pengumpulan_berkas') NOT NULL DEFAULT 'informasi',
  `judul` varchar(200) NOT NULL,
  `instruksi` text DEFAULT NULL,
  `tautan_eksternal` text DEFAULT NULL,
  `buka_at` datetime DEFAULT NULL,
  `tenggat_at` datetime DEFAULT NULL,
  `maks_ukuran_byte` bigint(20) unsigned DEFAULT NULL,
  `maks_berkas` smallint(5) unsigned DEFAULT NULL,
  `ekstensi_diizinkan` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`ekstensi_diizinkan`)),
  `status` enum('terbit','ditutup','arsip') NOT NULL DEFAULT 'terbit',
  `terbit_at` datetime NOT NULL,
  `ditutup_at` datetime DEFAULT NULL,
  `diarsipkan_at` datetime DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kegiatan_form_unique` (`pembuat_id`,`form_token`),
  UNIQUE KEY `kegiatan_identitas_kelas_unique` (`id`,`kelas_kuliah_id`),
  KEY `kegiatan_pertemuan_kelas_fk` (`pertemuan_id`,`kelas_kuliah_id`),
  KEY `kegiatan_kelas_status_index` (`kelas_kuliah_id`,`status`,`jenis`,`terbit_at`),
  KEY `kegiatan_tenggat_index` (`status`,`tenggat_at`),
  CONSTRAINT `kegiatan_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliah` (`id`),
  CONSTRAINT `kegiatan_pembuat_id_foreign` FOREIGN KEY (`pembuat_id`) REFERENCES `users` (`id`),
  CONSTRAINT `kegiatan_pertemuan_kelas_fk` FOREIGN KEY (`pertemuan_id`, `kelas_kuliah_id`) REFERENCES `pertemuan` (`id`, `kelas_kuliah_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kegiatan_berkas`
--

DROP TABLE IF EXISTS `kegiatan_berkas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kegiatan_berkas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kegiatan_id` bigint(20) unsigned NOT NULL,
  `berkas_id` bigint(20) unsigned NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dilepas_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kegiatan_berkas_unique` (`kegiatan_id`,`berkas_id`),
  KEY `kegiatan_berkas_berkas_id_foreign` (`berkas_id`),
  KEY `kegiatan_berkas_aktif_index` (`kegiatan_id`,`aktif`),
  CONSTRAINT `kegiatan_berkas_berkas_id_foreign` FOREIGN KEY (`berkas_id`) REFERENCES `berkas` (`id`),
  CONSTRAINT `kegiatan_berkas_kegiatan_id_foreign` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kelas_kuliah`
--

DROP TABLE IF EXISTS `kelas_kuliah`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kelas_kuliah` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rombel_id` bigint(20) unsigned NOT NULL,
  `detail_paket_id` bigint(20) unsigned NOT NULL,
  `kode` varchar(40) NOT NULL,
  `nama_mk_snapshot` varchar(150) NOT NULL,
  `sks_snapshot` decimal(4,1) NOT NULL,
  `status` enum('persiapan','aktif','selesai','arsip') NOT NULL DEFAULT 'persiapan',
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `diaktifkan_at` timestamp NULL DEFAULT NULL,
  `diselesaikan_at` timestamp NULL DEFAULT NULL,
  `diarsipkan_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kelas_rombel_detail_unique` (`rombel_id`,`detail_paket_id`),
  UNIQUE KEY `kelas_rombel_kode_unique` (`rombel_id`,`kode`),
  KEY `kelas_kuliah_detail_paket_id_foreign` (`detail_paket_id`),
  KEY `kelas_rombel_status_index` (`rombel_id`,`status`),
  KEY `kelas_status_id_index` (`status`,`id`),
  CONSTRAINT `kelas_kuliah_detail_paket_id_foreign` FOREIGN KEY (`detail_paket_id`) REFERENCES `detail_paket` (`id`),
  CONSTRAINT `kelas_kuliah_rombel_id_foreign` FOREIGN KEY (`rombel_id`) REFERENCES `rombel` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `krs`
--

DROP TABLE IF EXISTS `krs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `krs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `registrasi_semester_id` bigint(20) unsigned NOT NULL,
  `status` enum('draf','diajukan','disahkan','dibatalkan') NOT NULL DEFAULT 'draf',
  `versi` int(10) unsigned NOT NULL DEFAULT 1,
  `diajukan_at` datetime DEFAULT NULL,
  `disahkan_oleh` bigint(20) unsigned DEFAULT NULL,
  `disahkan_at` datetime DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `krs_registrasi_semester_id_unique` (`registrasi_semester_id`),
  KEY `krs_disahkan_oleh_foreign` (`disahkan_oleh`),
  KEY `krs_status_id_index` (`status`,`id`),
  CONSTRAINT `krs_disahkan_oleh_foreign` FOREIGN KEY (`disahkan_oleh`) REFERENCES `users` (`id`),
  CONSTRAINT `krs_registrasi_semester_id_foreign` FOREIGN KEY (`registrasi_semester_id`) REFERENCES `registrasi_semester` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kurikulum`
--

DROP TABLE IF EXISTS `kurikulum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kurikulum` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `program_studi_id` bigint(20) unsigned NOT NULL,
  `kode` varchar(40) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `tahun_berlaku` smallint(5) unsigned NOT NULL,
  `status` enum('draf','aktif','arsip') NOT NULL DEFAULT 'draf',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kurikulum_prodi_kode_unique` (`program_studi_id`,`kode`),
  KEY `kurikulum_status_tahun_berlaku_index` (`status`,`tahun_berlaku`),
  CONSTRAINT `kurikulum_program_studi_id_foreign` FOREIGN KEY (`program_studi_id`) REFERENCES `program_studi` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kurikulum_mata_kuliah`
--

DROP TABLE IF EXISTS `kurikulum_mata_kuliah`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kurikulum_mata_kuliah` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kurikulum_id` bigint(20) unsigned NOT NULL,
  `mata_kuliah_id` bigint(20) unsigned NOT NULL,
  `sks` decimal(4,1) NOT NULL,
  `semester_rekomendasi` smallint(6) NOT NULL,
  `sifat` enum('wajib','pilihan') NOT NULL DEFAULT 'wajib',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kmk_kurikulum_mk_unique` (`kurikulum_id`,`mata_kuliah_id`),
  KEY `kurikulum_mata_kuliah_mata_kuliah_id_foreign` (`mata_kuliah_id`),
  KEY `kmk_kurikulum_semester_index` (`kurikulum_id`,`semester_rekomendasi`),
  CONSTRAINT `kurikulum_mata_kuliah_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulum` (`id`),
  CONSTRAINT `kurikulum_mata_kuliah_mata_kuliah_id_foreign` FOREIGN KEY (`mata_kuliah_id`) REFERENCES `mata_kuliah` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mahasiswa`
--

DROP TABLE IF EXISTS `mahasiswa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mahasiswa` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `nim` varchar(40) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `konsentrasi` varchar(150) DEFAULT NULL,
  `sistem_kuliah` varchar(100) DEFAULT NULL,
  `jenis_pendaftaran` varchar(100) DEFAULT NULL,
  `jalur_pendaftaran` varchar(100) DEFAULT NULL,
  `gelombang` varchar(50) DEFAULT NULL,
  `tanggal_awal_masuk` date DEFAULT NULL,
  `tanggal_daftar_ulang` date DEFAULT NULL,
  `kebutuhan_khusus` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mahasiswa_user_id_unique` (`user_id`),
  UNIQUE KEY `mahasiswa_nim_unique` (`nim`),
  CONSTRAINT `mahasiswa_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mahasiswa_alamat`
--

DROP TABLE IF EXISTS `mahasiswa_alamat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mahasiswa_alamat` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `alamat_ktp` text DEFAULT NULL,
  `rt_ktp` varchar(5) DEFAULT NULL,
  `rw_ktp` varchar(5) DEFAULT NULL,
  `dusun_ktp` varchar(100) DEFAULT NULL,
  `desa_kelurahan_ktp` varchar(100) DEFAULT NULL,
  `provinsi_ktp` varchar(100) DEFAULT NULL,
  `kota_kabupaten_ktp` varchar(100) DEFAULT NULL,
  `kecamatan_ktp` varchar(100) DEFAULT NULL,
  `kode_pos_ktp` varchar(10) DEFAULT NULL,
  `domisili_sama_dengan_ktp` tinyint(1) NOT NULL DEFAULT 0,
  `alamat_domisili` text DEFAULT NULL,
  `rt_domisili` varchar(5) DEFAULT NULL,
  `rw_domisili` varchar(5) DEFAULT NULL,
  `dusun_domisili` varchar(100) DEFAULT NULL,
  `desa_kelurahan_domisili` varchar(100) DEFAULT NULL,
  `provinsi_domisili` varchar(100) DEFAULT NULL,
  `kota_kabupaten_domisili` varchar(100) DEFAULT NULL,
  `kecamatan_domisili` varchar(100) DEFAULT NULL,
  `kode_pos_domisili` varchar(10) DEFAULT NULL,
  `status_tinggal` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mahasiswa_alamat_mahasiswa_id_unique` (`mahasiswa_id`),
  CONSTRAINT `mahasiswa_alamat_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mahasiswa_biodata`
--

DROP TABLE IF EXISTS `mahasiswa_biodata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mahasiswa_biodata` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `agama` varchar(30) DEFAULT NULL,
  `suku` varchar(100) DEFAULT NULL,
  `berat_badan` tinyint(3) unsigned DEFAULT NULL,
  `tinggi_badan` smallint(5) unsigned DEFAULT NULL,
  `golongan_darah` varchar(3) DEFAULT NULL,
  `transportasi` varchar(50) DEFAULT NULL,
  `kewarganegaraan` varchar(60) DEFAULT NULL,
  `nik` varchar(32) DEFAULT NULL,
  `nomor_kk` varchar(32) DEFAULT NULL,
  `npwp` varchar(32) DEFAULT NULL,
  `nomor_kps` varchar(32) DEFAULT NULL,
  `status_nikah` varchar(30) DEFAULT NULL,
  `ukuran_jas_almamater` varchar(10) DEFAULT NULL,
  `nomor_hp` varchar(30) DEFAULT NULL,
  `email_pribadi` varchar(190) DEFAULT NULL,
  `pekerjaan` varchar(100) DEFAULT NULL,
  `instansi_pekerjaan` varchar(190) DEFAULT NULL,
  `penghasilan` bigint(20) unsigned DEFAULT NULL,
  `nomor_rekening` varchar(50) DEFAULT NULL,
  `nama_rekening` varchar(150) DEFAULT NULL,
  `nama_bank` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mahasiswa_biodata_mahasiswa_id_unique` (`mahasiswa_id`),
  UNIQUE KEY `mahasiswa_biodata_nik_unique` (`nik`),
  CONSTRAINT `mahasiswa_biodata_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mahasiswa_biodata_berkas`
--

DROP TABLE IF EXISTS `mahasiswa_biodata_berkas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mahasiswa_biodata_berkas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `berkas_id` bigint(20) unsigned NOT NULL,
  `jenis_berkas` enum('akta_kelahiran','ijazah_terakhir','surat_rekomendasi_pindah','transkrip','ktp','kartu_keluarga','pas_foto_3x4') NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dilepas_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mhs_biodata_berkas_unique` (`mahasiswa_id`,`berkas_id`,`jenis_berkas`),
  KEY `mahasiswa_biodata_berkas_berkas_id_foreign` (`berkas_id`),
  KEY `mhs_biodata_berkas_aktif_index` (`mahasiswa_id`,`jenis_berkas`,`aktif`),
  CONSTRAINT `mahasiswa_biodata_berkas_berkas_id_foreign` FOREIGN KEY (`berkas_id`) REFERENCES `berkas` (`id`),
  CONSTRAINT `mahasiswa_biodata_berkas_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mahasiswa_keluarga`
--

DROP TABLE IF EXISTS `mahasiswa_keluarga`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mahasiswa_keluarga` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `jenis_hubungan` enum('ayah','ibu','wali') NOT NULL,
  `nama_lengkap` varchar(150) DEFAULT NULL,
  `nik` varchar(32) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `status_hidup` varchar(30) DEFAULT NULL,
  `status_kekerabatan` varchar(60) DEFAULT NULL,
  `pendidikan_terakhir` varchar(100) DEFAULT NULL,
  `pekerjaan` varchar(100) DEFAULT NULL,
  `penghasilan` bigint(20) unsigned DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `nomor_telepon` varchar(30) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mhs_keluarga_peran_unique` (`mahasiswa_id`,`jenis_hubungan`),
  KEY `mahasiswa_keluarga_nik_index` (`nik`),
  CONSTRAINT `mahasiswa_keluarga_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mahasiswa_pendidikan_asal`
--

DROP TABLE IF EXISTS `mahasiswa_pendidikan_asal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mahasiswa_pendidikan_asal` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `jenis_pendidikan_asal` varchar(100) DEFAULT NULL,
  `perguruan_tinggi` varchar(190) DEFAULT NULL,
  `program_studi_asal` varchar(190) DEFAULT NULL,
  `ipk` decimal(3,2) DEFAULT NULL,
  `sks_diakui` smallint(5) unsigned DEFAULT NULL,
  `nomor_ijazah` varchar(100) DEFAULT NULL,
  `nisn` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mahasiswa_pendidikan_asal_mahasiswa_id_unique` (`mahasiswa_id`),
  CONSTRAINT `mahasiswa_pendidikan_asal_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mata_kuliah`
--

DROP TABLE IF EXISTS `mata_kuliah`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mata_kuliah` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `program_studi_id` bigint(20) unsigned NOT NULL,
  `kode` varchar(40) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mata_kuliah_prodi_kode_unique` (`program_studi_id`,`kode`),
  KEY `mata_kuliah_aktif_nama_index` (`aktif`,`nama`),
  CONSTRAINT `mata_kuliah_program_studi_id_foreign` FOREIGN KEY (`program_studi_id`) REFERENCES `program_studi` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materi`
--

DROP TABLE IF EXISTS `materi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `pertemuan_id` bigint(20) unsigned DEFAULT NULL,
  `pembuat_id` bigint(20) unsigned NOT NULL,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `isi` text DEFAULT NULL,
  `tautan_eksternal` text DEFAULT NULL,
  `status` enum('draf','terbit','arsip') NOT NULL DEFAULT 'draf',
  `terbit_at` datetime DEFAULT NULL,
  `diarsipkan_at` datetime DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `materi_form_unique` (`pembuat_id`,`form_token`),
  KEY `materi_pertemuan_kelas_fk` (`pertemuan_id`,`kelas_kuliah_id`),
  KEY `materi_kelas_status_index` (`kelas_kuliah_id`,`status`,`terbit_at`),
  CONSTRAINT `materi_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliah` (`id`),
  CONSTRAINT `materi_pembuat_id_foreign` FOREIGN KEY (`pembuat_id`) REFERENCES `users` (`id`),
  CONSTRAINT `materi_pertemuan_kelas_fk` FOREIGN KEY (`pertemuan_id`, `kelas_kuliah_id`) REFERENCES `pertemuan` (`id`, `kelas_kuliah_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materi_berkas`
--

DROP TABLE IF EXISTS `materi_berkas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materi_berkas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `materi_id` bigint(20) unsigned NOT NULL,
  `berkas_id` bigint(20) unsigned NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dilepas_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `materi_berkas_unique` (`materi_id`,`berkas_id`),
  KEY `materi_berkas_berkas_id_foreign` (`berkas_id`),
  KEY `materi_berkas_aktif_index` (`materi_id`,`aktif`),
  CONSTRAINT `materi_berkas_berkas_id_foreign` FOREIGN KEY (`berkas_id`) REFERENCES `berkas` (`id`),
  CONSTRAINT `materi_berkas_materi_id_foreign` FOREIGN KEY (`materi_id`) REFERENCES `materi` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notifikasi`
--

DROP TABLE IF EXISTS `notifikasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifikasi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `penerima_id` bigint(20) unsigned NOT NULL,
  `jenis` varchar(30) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `sumber_tabel` varchar(60) NOT NULL,
  `sumber_id` bigint(20) unsigned NOT NULL,
  `sumber_revisi` int(10) unsigned NOT NULL,
  `kunci_peristiwa` varchar(190) NOT NULL,
  `dibaca_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `notifikasi_penerima_peristiwa_unik` (`penerima_id`,`kunci_peristiwa`),
  KEY `notifikasi_kotak_masuk` (`penerima_id`,`dibaca_at`,`id`),
  KEY `notifikasi_sumber_tabel_sumber_id_index` (`sumber_tabel`,`sumber_id`),
  CONSTRAINT `notifikasi_penerima_id_foreign` FOREIGN KEY (`penerima_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `paket_semester`
--

DROP TABLE IF EXISTS `paket_semester`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `paket_semester` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kurikulum_id` bigint(20) unsigned NOT NULL,
  `semester_studi` smallint(6) NOT NULL,
  `versi` smallint(6) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `status` enum('draf','diterbitkan','arsip') NOT NULL DEFAULT 'draf',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `paket_identitas_unique` (`kurikulum_id`,`semester_studi`,`versi`),
  KEY `paket_status_semester_index` (`status`,`semester_studi`),
  CONSTRAINT `paket_semester_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulum` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pembayaran`
--

DROP TABLE IF EXISTS `pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pembayaran` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tagihan_id` bigint(20) unsigned NOT NULL,
  `pengunggah_id` bigint(20) unsigned NOT NULL,
  `bukti_berkas_id` bigint(20) unsigned NOT NULL,
  `nomor_pengajuan` varchar(60) NOT NULL,
  `nominal_diajukan` decimal(14,2) NOT NULL,
  `tanggal_transfer` date NOT NULL,
  `referensi_bank` varchar(100) DEFAULT NULL,
  `tujuan_transfer` varchar(150) NOT NULL,
  `tagihan_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`tagihan_snapshot`)),
  `bukti_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`bukti_snapshot`)),
  `bukti_sha256` char(64) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'menunggu',
  `tagihan_aktif_id` bigint(20) unsigned DEFAULT NULL,
  `bukti_aktif_sha256` char(64) DEFAULT NULL,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `diajukan_at` datetime NOT NULL,
  `dibatalkan_at` datetime DEFAULT NULL,
  `alasan_batal` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pembayaran_form_unique` (`pengunggah_id`,`form_token`),
  UNIQUE KEY `pembayaran_nomor_pengajuan_unique` (`nomor_pengajuan`),
  UNIQUE KEY `pembayaran_slot_tagihan_unique` (`tagihan_aktif_id`),
  UNIQUE KEY `pembayaran_slot_bukti_unique` (`bukti_aktif_sha256`),
  KEY `pembayaran_bukti_berkas_id_foreign` (`bukti_berkas_id`),
  KEY `pembayaran_tagihan_id_status_id_index` (`tagihan_id`,`status`,`id`),
  KEY `pembayaran_status_diajukan_at_index` (`status`,`diajukan_at`),
  KEY `pembayaran_bukti_sha256_index` (`bukti_sha256`),
  CONSTRAINT `pembayaran_bukti_berkas_id_foreign` FOREIGN KEY (`bukti_berkas_id`) REFERENCES `berkas` (`id`),
  CONSTRAINT `pembayaran_pengunggah_id_foreign` FOREIGN KEY (`pengunggah_id`) REFERENCES `users` (`id`),
  CONSTRAINT `pembayaran_tagihan_id_foreign` FOREIGN KEY (`tagihan_id`) REFERENCES `tagihan` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pengajar_kelas`
--

DROP TABLE IF EXISTS `pengajar_kelas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengajar_kelas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `dosen_id` bigint(20) unsigned NOT NULL,
  `peran` enum('koordinator','pengajar') NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `diaktifkan_at` datetime NOT NULL,
  `dinonaktifkan_at` datetime DEFAULT NULL,
  `koordinator_aktif` tinyint(3) unsigned GENERATED ALWAYS AS (case when `aktif` = 1 and `peran` = 'koordinator' then 1 else NULL end) STORED,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengajar_kelas_dosen_unique` (`kelas_kuliah_id`,`dosen_id`),
  UNIQUE KEY `pengajar_identitas_kelas_unique` (`id`,`kelas_kuliah_id`),
  UNIQUE KEY `pengajar_koordinator_aktif_unique` (`kelas_kuliah_id`,`koordinator_aktif`),
  KEY `pengajar_dosen_aktif_index` (`dosen_id`,`aktif`),
  CONSTRAINT `pengajar_kelas_dosen_id_foreign` FOREIGN KEY (`dosen_id`) REFERENCES `dosen` (`id`),
  CONSTRAINT `pengajar_kelas_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliah` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pengumpulan`
--

DROP TABLE IF EXISTS `pengumpulan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengumpulan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kegiatan_id` bigint(20) unsigned NOT NULL,
  `detail_krs_id` bigint(20) unsigned NOT NULL,
  `pemilik_id` bigint(20) unsigned NOT NULL,
  `jawaban_teks` text DEFAULT NULL,
  `status` enum('terkirim','dibatalkan') NOT NULL DEFAULT 'terkirim',
  `dikirim_at` datetime NOT NULL,
  `diubah_at` datetime DEFAULT NULL,
  `dibatalkan_at` datetime DEFAULT NULL,
  `tenggat_snapshot` datetime NOT NULL,
  `revisi_kegiatan` int(10) unsigned NOT NULL,
  `hash_jawaban` char(64) DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengumpulan_peserta_unique` (`kegiatan_id`,`detail_krs_id`),
  KEY `pengumpulan_detail_krs_id_foreign` (`detail_krs_id`),
  KEY `pengumpulan_pemilik_status_index` (`pemilik_id`,`status`,`kegiatan_id`),
  KEY `pengumpulan_kegiatan_status_index` (`kegiatan_id`,`status`,`dikirim_at`),
  CONSTRAINT `pengumpulan_detail_krs_id_foreign` FOREIGN KEY (`detail_krs_id`) REFERENCES `detail_krs` (`id`),
  CONSTRAINT `pengumpulan_kegiatan_id_foreign` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatan` (`id`),
  CONSTRAINT `pengumpulan_pemilik_id_foreign` FOREIGN KEY (`pemilik_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pengumpulan_berkas`
--

DROP TABLE IF EXISTS `pengumpulan_berkas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengumpulan_berkas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pengumpulan_id` bigint(20) unsigned NOT NULL,
  `berkas_id` bigint(20) unsigned NOT NULL,
  `nama_asli` varchar(255) NOT NULL,
  `mime_type` varchar(150) NOT NULL,
  `ekstensi` varchar(10) NOT NULL,
  `ukuran_byte` bigint(20) unsigned NOT NULL,
  `sha256` char(64) NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dilepas_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengumpulan_berkas_unique` (`pengumpulan_id`,`berkas_id`),
  KEY `pengumpulan_berkas_berkas_id_foreign` (`berkas_id`),
  KEY `pengumpulan_berkas_aktif_index` (`pengumpulan_id`,`aktif`),
  CONSTRAINT `pengumpulan_berkas_berkas_id_foreign` FOREIGN KEY (`berkas_id`) REFERENCES `berkas` (`id`),
  CONSTRAINT `pengumpulan_berkas_pengumpulan_id_foreign` FOREIGN KEY (`pengumpulan_id`) REFERENCES `pengumpulan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pengumuman`
--

DROP TABLE IF EXISTS `pengumuman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengumuman` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pembuat_id` bigint(20) unsigned NOT NULL,
  `judul` varchar(200) NOT NULL,
  `isi` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draf',
  `terbit_at` datetime DEFAULT NULL,
  `berakhir_at` datetime DEFAULT NULL,
  `diarsipkan_at` datetime DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengumuman_token_unik` (`pembuat_id`,`form_token`),
  KEY `pengumuman_status_terbit_at_index` (`status`,`terbit_at`),
  KEY `pengumuman_pembuat_id_status_index` (`pembuat_id`,`status`),
  CONSTRAINT `pengumuman_pembuat_id_foreign` FOREIGN KEY (`pembuat_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `periode_akademik`
--

DROP TABLE IF EXISTS `periode_akademik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `periode_akademik` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(30) NOT NULL,
  `tahun_mulai` smallint(5) unsigned NOT NULL,
  `jenis` enum('ganjil','genap','pendek') NOT NULL,
  `mulai` date NOT NULL,
  `selesai` date NOT NULL,
  `krs_mulai` datetime DEFAULT NULL,
  `krs_selesai` datetime DEFAULT NULL,
  `status` enum('persiapan','aktif','arsip') NOT NULL DEFAULT 'persiapan',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `periode_akademik_tahun_mulai_jenis_unique` (`tahun_mulai`,`jenis`),
  UNIQUE KEY `periode_akademik_kode_unique` (`kode`),
  KEY `periode_akademik_status_mulai_index` (`status`,`mulai`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `permohonan_surat`
--

DROP TABLE IF EXISTS `permohonan_surat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `permohonan_surat` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nomor_pengajuan` varchar(32) NOT NULL,
  `registrasi_semester_id` bigint(20) unsigned NOT NULL,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `pemohon_id` bigint(20) unsigned NOT NULL,
  `jenis_surat_id` bigint(20) unsigned NOT NULL,
  `keperluan` text NOT NULL,
  `akademik_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`akademik_snapshot`)),
  `jenis_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`jenis_snapshot`)),
  `lampiran_berkas_id` bigint(20) unsigned DEFAULT NULL,
  `lampiran_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`lampiran_snapshot`)),
  `status` varchar(20) NOT NULL,
  `slot_aktif` char(64) DEFAULT NULL,
  `nomor_surat` varchar(100) DEFAULT NULL,
  `hasil_berkas_id` bigint(20) unsigned DEFAULT NULL,
  `hasil_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`hasil_snapshot`)),
  `diajukan_at` datetime NOT NULL,
  `terbit_at` datetime DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `surat_form_unique` (`pemohon_id`,`form_token`),
  UNIQUE KEY `permohonan_surat_nomor_pengajuan_unique` (`nomor_pengajuan`),
  UNIQUE KEY `surat_hasil_unique` (`hasil_berkas_id`),
  UNIQUE KEY `permohonan_surat_slot_aktif_unique` (`slot_aktif`),
  UNIQUE KEY `permohonan_surat_nomor_surat_unique` (`nomor_surat`),
  KEY `permohonan_surat_registrasi_semester_id_foreign` (`registrasi_semester_id`),
  KEY `permohonan_surat_jenis_surat_id_foreign` (`jenis_surat_id`),
  KEY `permohonan_surat_lampiran_berkas_id_foreign` (`lampiran_berkas_id`),
  KEY `surat_mahasiswa_index` (`mahasiswa_id`,`id`),
  KEY `surat_antrian_index` (`status`,`id`),
  CONSTRAINT `permohonan_surat_hasil_berkas_id_foreign` FOREIGN KEY (`hasil_berkas_id`) REFERENCES `berkas` (`id`),
  CONSTRAINT `permohonan_surat_jenis_surat_id_foreign` FOREIGN KEY (`jenis_surat_id`) REFERENCES `jenis_surat` (`id`),
  CONSTRAINT `permohonan_surat_lampiran_berkas_id_foreign` FOREIGN KEY (`lampiran_berkas_id`) REFERENCES `berkas` (`id`),
  CONSTRAINT `permohonan_surat_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`),
  CONSTRAINT `permohonan_surat_pemohon_id_foreign` FOREIGN KEY (`pemohon_id`) REFERENCES `users` (`id`),
  CONSTRAINT `permohonan_surat_registrasi_semester_id_foreign` FOREIGN KEY (`registrasi_semester_id`) REFERENCES `registrasi_semester` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pertemuan`
--

DROP TABLE IF EXISTS `pertemuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pertemuan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `jadwal_kuliah_id` bigint(20) unsigned DEFAULT NULL,
  `pengajar_kelas_id` bigint(20) unsigned NOT NULL,
  `nomor` smallint(5) unsigned NOT NULL,
  `jenis` enum('kuliah','uts','uas','pengganti') NOT NULL,
  `topik` varchar(200) NOT NULL,
  `rencana` text DEFAULT NULL,
  `realisasi` text DEFAULT NULL,
  `mulai_rencana` datetime NOT NULL,
  `selesai_rencana` datetime NOT NULL,
  `mulai_aktual` datetime DEFAULT NULL,
  `selesai_aktual` datetime DEFAULT NULL,
  `metode` enum('daring','luring','campuran') NOT NULL,
  `lokasi` varchar(150) DEFAULT NULL,
  `tautan_pertemuan` text DEFAULT NULL,
  `jadwal_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`jadwal_snapshot`)),
  `pengajar_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`pengajar_snapshot`)),
  `status` enum('terjadwal','berlangsung','selesai','batal') NOT NULL DEFAULT 'terjadwal',
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `dibatalkan_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pertemuan_nomor_kelas_unique` (`kelas_kuliah_id`,`nomor`),
  UNIQUE KEY `pertemuan_identitas_kelas_unique` (`id`,`kelas_kuliah_id`),
  KEY `pertemuan_jadwal_kelas_fk` (`jadwal_kuliah_id`,`kelas_kuliah_id`),
  KEY `pertemuan_pengajar_kelas_fk` (`pengajar_kelas_id`,`kelas_kuliah_id`),
  KEY `pertemuan_waktu_index` (`status`,`mulai_rencana`,`selesai_rencana`),
  KEY `pertemuan_pengajar_status_index` (`pengajar_kelas_id`,`status`),
  CONSTRAINT `pertemuan_jadwal_kelas_fk` FOREIGN KEY (`jadwal_kuliah_id`, `kelas_kuliah_id`) REFERENCES `jadwal_kuliah` (`id`, `kelas_kuliah_id`),
  CONSTRAINT `pertemuan_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliah` (`id`),
  CONSTRAINT `pertemuan_pengajar_kelas_fk` FOREIGN KEY (`pengajar_kelas_id`, `kelas_kuliah_id`) REFERENCES `pengajar_kelas` (`id`, `kelas_kuliah_id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pertemuan_backup_20261028`
--

DROP TABLE IF EXISTS `pertemuan_backup_20261028`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pertemuan_backup_20261028` (
  `id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `jadwal_kuliah_id` bigint(20) unsigned DEFAULT NULL,
  `pengajar_kelas_id` bigint(20) unsigned NOT NULL,
  `nomor` smallint(5) unsigned NOT NULL,
  `jenis` enum('kuliah','uts','uas','pengganti') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `topik` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rencana` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `realisasi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mulai_rencana` datetime NOT NULL,
  `selesai_rencana` datetime NOT NULL,
  `mulai_aktual` datetime DEFAULT NULL,
  `selesai_aktual` datetime DEFAULT NULL,
  `metode` enum('daring','luring','campuran') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lokasi` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tautan_pertemuan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jadwal_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`jadwal_snapshot`)),
  `pengajar_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`pengajar_snapshot`)),
  `status` enum('terjadwal','berlangsung','selesai','batal') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'terjadwal',
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `dibatalkan_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `presensi`
--

DROP TABLE IF EXISTS `presensi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `presensi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `presensi_pertemuan_id` bigint(20) unsigned NOT NULL,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `detail_krs_id` bigint(20) unsigned NOT NULL,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `peserta_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`peserta_snapshot`)),
  `status` enum('belum_dicatat','hadir','izin','sakit','alpa') NOT NULL DEFAULT 'belum_dicatat',
  `catatan` text DEFAULT NULL,
  `dicatat_oleh` bigint(20) unsigned DEFAULT NULL,
  `dicatat_at` datetime DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `presensi_detail_unique` (`presensi_pertemuan_id`,`detail_krs_id`),
  UNIQUE KEY `presensi_mahasiswa_unique` (`presensi_pertemuan_id`,`mahasiswa_id`),
  KEY `presensi_mahasiswa_id_foreign` (`mahasiswa_id`),
  KEY `presensi_dicatat_oleh_foreign` (`dicatat_oleh`),
  KEY `presensi_status_index` (`presensi_pertemuan_id`,`status`),
  KEY `presensi_daftar_fk` (`presensi_pertemuan_id`,`kelas_kuliah_id`),
  KEY `presensi_detail_kelas_fk` (`detail_krs_id`,`kelas_kuliah_id`),
  CONSTRAINT `presensi_daftar_fk` FOREIGN KEY (`presensi_pertemuan_id`, `kelas_kuliah_id`) REFERENCES `presensi_pertemuan` (`id`, `kelas_kuliah_id`),
  CONSTRAINT `presensi_detail_kelas_fk` FOREIGN KEY (`detail_krs_id`, `kelas_kuliah_id`) REFERENCES `detail_krs` (`id`, `kelas_kuliah_id`),
  CONSTRAINT `presensi_dicatat_oleh_foreign` FOREIGN KEY (`dicatat_oleh`) REFERENCES `users` (`id`),
  CONSTRAINT `presensi_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=489 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `presensi_pertemuan`
--

DROP TABLE IF EXISTS `presensi_pertemuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `presensi_pertemuan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pertemuan_id` bigint(20) unsigned NOT NULL,
  `kelas_kuliah_id` bigint(20) unsigned NOT NULL,
  `status` enum('terbuka','ditutup') NOT NULL DEFAULT 'terbuka',
  `jumlah_peserta` int(10) unsigned NOT NULL,
  `dibuka_oleh` bigint(20) unsigned NOT NULL,
  `dibuka_at` datetime NOT NULL,
  `ditutup_oleh` bigint(20) unsigned DEFAULT NULL,
  `ditutup_at` datetime DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `presensi_pertemuan_identitas_unique` (`id`,`kelas_kuliah_id`),
  UNIQUE KEY `presensi_pertemuan_pertemuan_id_unique` (`pertemuan_id`),
  KEY `presensi_pertemuan_dibuka_oleh_foreign` (`dibuka_oleh`),
  KEY `presensi_pertemuan_ditutup_oleh_foreign` (`ditutup_oleh`),
  KEY `presensi_pertemuan_sesi_fk` (`pertemuan_id`,`kelas_kuliah_id`),
  CONSTRAINT `presensi_pertemuan_dibuka_oleh_foreign` FOREIGN KEY (`dibuka_oleh`) REFERENCES `users` (`id`),
  CONSTRAINT `presensi_pertemuan_ditutup_oleh_foreign` FOREIGN KEY (`ditutup_oleh`) REFERENCES `users` (`id`),
  CONSTRAINT `presensi_pertemuan_sesi_fk` FOREIGN KEY (`pertemuan_id`, `kelas_kuliah_id`) REFERENCES `pertemuan` (`id`, `kelas_kuliah_id`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `program_studi`
--

DROP TABLE IF EXISTS `program_studi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `program_studi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(30) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `jenjang` varchar(30) NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `program_studi_kode_unique` (`kode`),
  KEY `program_studi_aktif_nama_index` (`aktif`,`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `registrasi_semester`
--

DROP TABLE IF EXISTS `registrasi_semester`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `registrasi_semester` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `riwayat_studi_id` bigint(20) unsigned NOT NULL,
  `rombel_id` bigint(20) unsigned NOT NULL,
  `periode_akademik_id` bigint(20) unsigned NOT NULL,
  `semester_studi` smallint(6) NOT NULL,
  `status` enum('terdaftar','aktif','cuti','batal') NOT NULL DEFAULT 'terdaftar',
  `alasan_status` text DEFAULT NULL,
  `penempatan_dikunci_at` timestamp NULL DEFAULT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `registrasi_riwayat_periode_unique` (`riwayat_studi_id`,`periode_akademik_id`),
  KEY `registrasi_rombel_status_index` (`rombel_id`,`status`),
  KEY `registrasi_periode_status_index` (`periode_akademik_id`,`status`),
  KEY `registrasi_rombel_periode_foreign` (`rombel_id`,`periode_akademik_id`),
  CONSTRAINT `registrasi_rombel_periode_foreign` FOREIGN KEY (`rombel_id`, `periode_akademik_id`) REFERENCES `rombel` (`id`, `periode_akademik_id`),
  CONSTRAINT `registrasi_semester_periode_akademik_id_foreign` FOREIGN KEY (`periode_akademik_id`) REFERENCES `periode_akademik` (`id`),
  CONSTRAINT `registrasi_semester_riwayat_studi_id_foreign` FOREIGN KEY (`riwayat_studi_id`) REFERENCES `riwayat_studi` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `riwayat_studi`
--

DROP TABLE IF EXISTS `riwayat_studi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `riwayat_studi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `kurikulum_id` bigint(20) unsigned NOT NULL,
  `angkatan` smallint(5) unsigned NOT NULL,
  `periode_mulai_id` bigint(20) unsigned NOT NULL,
  `periode_akhir_id` bigint(20) unsigned DEFAULT NULL,
  `dosen_pa_id` bigint(20) unsigned DEFAULT NULL,
  `status` enum('aktif','selesai','pindah','keluar') NOT NULL DEFAULT 'aktif',
  `aktif_guard` tinyint(4) GENERATED ALWAYS AS (case when `status` = 'aktif' then 1 else NULL end) STORED,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rs_identitas_unique` (`mahasiswa_id`,`kurikulum_id`,`periode_mulai_id`),
  UNIQUE KEY `rs_satu_aktif_unique` (`mahasiswa_id`,`aktif_guard`),
  KEY `riwayat_studi_kurikulum_id_foreign` (`kurikulum_id`),
  KEY `riwayat_studi_periode_mulai_id_foreign` (`periode_mulai_id`),
  KEY `riwayat_studi_periode_akhir_id_foreign` (`periode_akhir_id`),
  KEY `riwayat_studi_dosen_pa_id_foreign` (`dosen_pa_id`),
  KEY `rs_status_angkatan_index` (`status`,`angkatan`),
  CONSTRAINT `riwayat_studi_dosen_pa_id_foreign` FOREIGN KEY (`dosen_pa_id`) REFERENCES `dosen` (`id`),
  CONSTRAINT `riwayat_studi_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulum` (`id`),
  CONSTRAINT `riwayat_studi_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`),
  CONSTRAINT `riwayat_studi_periode_akhir_id_foreign` FOREIGN KEY (`periode_akhir_id`) REFERENCES `periode_akademik` (`id`),
  CONSTRAINT `riwayat_studi_periode_mulai_id_foreign` FOREIGN KEY (`periode_mulai_id`) REFERENCES `periode_akademik` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `riwayat_surat`
--

DROP TABLE IF EXISTS `riwayat_surat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `riwayat_surat` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `permohonan_surat_id` bigint(20) unsigned NOT NULL,
  `pelaku_id` bigint(20) unsigned NOT NULL,
  `status_lama` varchar(20) DEFAULT NULL,
  `status_baru` varchar(20) NOT NULL,
  `revisi_permohonan` int(10) unsigned NOT NULL,
  `catatan` text NOT NULL,
  `waktu` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `surat_riwayat_revisi_unique` (`permohonan_surat_id`,`revisi_permohonan`),
  KEY `riwayat_surat_pelaku_id_foreign` (`pelaku_id`),
  CONSTRAINT `riwayat_surat_pelaku_id_foreign` FOREIGN KEY (`pelaku_id`) REFERENCES `users` (`id`),
  CONSTRAINT `riwayat_surat_permohonan_surat_id_foreign` FOREIGN KEY (`permohonan_surat_id`) REFERENCES `permohonan_surat` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(40) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_kode_unique` (`kode`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rombel`
--

DROP TABLE IF EXISTS `rombel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rombel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `periode_akademik_id` bigint(20) unsigned NOT NULL,
  `paket_semester_id` bigint(20) unsigned NOT NULL,
  `kode` varchar(40) NOT NULL,
  `kapasitas` smallint(6) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rombel_periode_kode_unique` (`periode_akademik_id`,`kode`),
  UNIQUE KEY `rombel_id_periode_unique` (`id`,`periode_akademik_id`),
  KEY `rombel_paket_semester_id_foreign` (`paket_semester_id`),
  CONSTRAINT `rombel_paket_semester_id_foreign` FOREIGN KEY (`paket_semester_id`) REFERENCES `paket_semester` (`id`),
  CONSTRAINT `rombel_periode_akademik_id_foreign` FOREIGN KEY (`periode_akademik_id`) REFERENCES `periode_akademik` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sasaran_pengumuman`
--

DROP TABLE IF EXISTS `sasaran_pengumuman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sasaran_pengumuman` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pengumuman_id` bigint(20) unsigned NOT NULL,
  `lingkup` varchar(20) NOT NULL,
  `program_studi_id` bigint(20) unsigned DEFAULT NULL,
  `kelas_kuliah_id` bigint(20) unsigned DEFAULT NULL,
  `role_id` bigint(20) unsigned DEFAULT NULL,
  `kunci_sasaran` char(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengumuman_sasaran_unik` (`pengumuman_id`,`kunci_sasaran`),
  KEY `sasaran_pengumuman_program_studi_id_foreign` (`program_studi_id`),
  KEY `sasaran_pengumuman_kelas_kuliah_id_foreign` (`kelas_kuliah_id`),
  KEY `sasaran_pengumuman_role_id_foreign` (`role_id`),
  KEY `sasaran_pengumuman_lingkup_program_studi_id_index` (`lingkup`,`program_studi_id`),
  KEY `sasaran_pengumuman_lingkup_kelas_kuliah_id_index` (`lingkup`,`kelas_kuliah_id`),
  CONSTRAINT `sasaran_pengumuman_kelas_kuliah_id_foreign` FOREIGN KEY (`kelas_kuliah_id`) REFERENCES `kelas_kuliah` (`id`),
  CONSTRAINT `sasaran_pengumuman_pengumuman_id_foreign` FOREIGN KEY (`pengumuman_id`) REFERENCES `pengumuman` (`id`),
  CONSTRAINT `sasaran_pengumuman_program_studi_id_foreign` FOREIGN KEY (`program_studi_id`) REFERENCES `program_studi` (`id`),
  CONSTRAINT `sasaran_pengumuman_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tagihan`
--

DROP TABLE IF EXISTS `tagihan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tagihan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `registrasi_semester_id` bigint(20) unsigned NOT NULL,
  `jenis_biaya_id` bigint(20) unsigned NOT NULL,
  `nomor` varchar(60) NOT NULL,
  `tahun_tagihan` smallint(5) unsigned NOT NULL,
  `bulan_tagihan` tinyint(3) unsigned NOT NULL,
  `nominal` decimal(14,2) NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draf',
  `snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`snapshot`)),
  `catatan` text DEFAULT NULL,
  `diterbitkan_at` datetime DEFAULT NULL,
  `dibatalkan_at` datetime DEFAULT NULL,
  `pembuat_id` bigint(20) unsigned NOT NULL,
  `form_token` char(36) NOT NULL,
  `hash_permohonan` char(64) NOT NULL,
  `revisi` int(10) unsigned NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tagihan_bulan_unique` (`mahasiswa_id`,`jenis_biaya_id`,`tahun_tagihan`,`bulan_tagihan`),
  UNIQUE KEY `tagihan_form_unique` (`pembuat_id`,`form_token`),
  UNIQUE KEY `tagihan_nomor_unique` (`nomor`),
  KEY `tagihan_jenis_biaya_id_foreign` (`jenis_biaya_id`),
  KEY `tagihan_status_jatuh_tempo_index` (`status`,`jatuh_tempo`),
  KEY `tagihan_registrasi_semester_id_status_index` (`registrasi_semester_id`,`status`),
  CONSTRAINT `tagihan_jenis_biaya_id_foreign` FOREIGN KEY (`jenis_biaya_id`) REFERENCES `jenis_biaya` (`id`),
  CONSTRAINT `tagihan_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`),
  CONSTRAINT `tagihan_pembuat_id_foreign` FOREIGN KEY (`pembuat_id`) REFERENCES `users` (`id`),
  CONSTRAINT `tagihan_registrasi_semester_id_foreign` FOREIGN KEY (`registrasi_semester_id`) REFERENCES `registrasi_semester` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `role_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_roles_user_id_role_id_unique` (`user_id`,`role_id`),
  KEY `user_roles_role_id_foreign` (`role_id`),
  CONSTRAINT `user_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `user_roles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `peran` enum('admin','dosen','mahasiswa') DEFAULT NULL,
  `telepon` varchar(30) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_status_nama_index` (`status`,`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `verifikasi_pembayaran`
--

DROP TABLE IF EXISTS `verifikasi_pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `verifikasi_pembayaran` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pembayaran_id` bigint(20) unsigned NOT NULL,
  `petugas_id` bigint(20) unsigned NOT NULL,
  `tindakan` varchar(20) NOT NULL,
  `status_sebelum` varchar(20) NOT NULL,
  `status_sesudah` varchar(20) NOT NULL,
  `catatan` text NOT NULL,
  `revisi_pembayaran` int(10) unsigned NOT NULL,
  `waktu` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `verifikasi_pembayaran_revisi_unique` (`pembayaran_id`,`revisi_pembayaran`),
  KEY `verifikasi_pembayaran_waktu_index` (`pembayaran_id`,`waktu`),
  KEY `verifikasi_pembayaran_petugas_index` (`petugas_id`,`waktu`),
  KEY `verifikasi_pembayaran_tindakan_index` (`tindakan`,`waktu`),
  CONSTRAINT `verifikasi_pembayaran_pembayaran_id_foreign` FOREIGN KEY (`pembayaran_id`) REFERENCES `pembayaran` (`id`),
  CONSTRAINT `verifikasi_pembayaran_petugas_id_foreign` FOREIGN KEY (`petugas_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'siakad_ilyas'
--

--
-- Dumping routines for database 'siakad_ilyas'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 19:27:38
