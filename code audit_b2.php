<?php

use Illuminate\Contracts\Console\Kernel;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Storage;

require __DIR__.'/vendor/autoload.php';
$app = require __DIR__.'/bootstrap/app.php';
$app->make(Kernel::class)->bootstrap();

$has = static fn (string $table): bool => Schema::hasTable($table);
$cnt = static function (string $table) use ($has): string {
    return $has($table) ? (string) DB::table($table)->count() : 'no table';
};
$section = static function (string $title): void {
    echo "\n=== ".$title." ===\n";
};
$printRows = static function (array $rows, string $empty = '  (nihil)'): void {
    if (count($rows) === 0) {
        echo $empty."\n";

        return;
    }
    foreach ($rows as $row) {
        $parts = [];
        foreach ((array) $row as $key => $val) {
            $parts[] = $key.'='.($val === null ? 'NULL' : (string) $val);
        }
        echo '  '.implode(' | ', $parts)."\n";
    }
};
$safeSelect = static function (string $label, string $sql, array $bindings = []) use ($printRows): void {
    echo "\n[".$label."]\n";
    try {
        $printRows(DB::select($sql, $bindings));
    } catch (Throwable $e) {
        echo '  ERROR: '.$e->getMessage()."\n";
    }
};

$section('B-2 RINGKASAN KETERSEDIAAN & JUMLAH BARIS');
$tables = [
    'periode_akademik', 'program_studi', 'kurikulum', 'mata_kuliah',
    'kurikulum_mata_kuliah', 'paket_semester', 'detail_paket', 'rombel',
    'kelas_kuliah', 'jadwal_kuliah', 'pengajar_kelas', 'pertemuan',
    'pertemuan_backup_20261028', 'presensi_pertemuan', 'presensi',
    'registrasi_semester', 'riwayat_studi', 'krs', 'detail_krs',
    'kegiatan', 'kegiatan_berkas', 'pengumpulan', 'pengumpulan_berkas',
    'berkas', 'materi', 'materi_berkas', 'notifikasi', 'audit_log',
    'tagihan', 'pembayaran', 'verifikasi_pembayaran', 'permohonan_surat',
    'riwayat_surat', 'pengumuman', 'sasaran_pengumuman', 'kalender_akademik',
    'jenis_biaya', 'jenis_surat', 'users', 'user_roles', 'roles',
    'dosen', 'mahasiswa', 'mahasiswa_biodata', 'mahasiswa_alamat',
    'mahasiswa_keluarga', 'mahasiswa_pendidikan_asal', 'mahasiswa_biodata_berkas',
];
foreach ($tables as $t) {
    echo sprintf("  %-30s %s\n", $t, $cnt($t));
}

$section('1. PERIODE AKADEMIK');
$safeSelect(
    'Daftar periode_akademik',
    'SELECT id, kode, tahun_mulai, jenis, mulai, selesai, krs_mulai, krs_selesai, status FROM periode_akademik ORDER BY id'
);

$section('2. USERS, ROLES, DOSEN & MAHASISWA');
$safeSelect(
    'Distribusi users (status, peran)',
    'SELECT status, peran, COUNT(*) AS jml FROM users GROUP BY status, peran ORDER BY status, peran'
);
$safeSelect(
    'Distribusi user_roles per kode role',
    'SELECT r.kode, COUNT(*) AS jml FROM user_roles ur JOIN roles r ON r.id = ur.role_id GROUP BY r.kode ORDER BY r.kode'
);
$safeSelect(
    'Users tanpa role',
    'SELECT u.id, u.username, u.status, u.peran FROM users u LEFT JOIN user_roles ur ON ur.user_id = u.id WHERE ur.id IS NULL ORDER BY u.id'
);
$safeSelect(
    'Users dengan lebih dari 1 role',
    'SELECT u.id, u.username, u.status, GROUP_CONCAT(r.kode ORDER BY r.kode) AS roles_list, COUNT(ur.id) AS jml FROM users u JOIN user_roles ur ON ur.user_id = u.id JOIN roles r ON r.id = ur.role_id GROUP BY u.id, u.username, u.status HAVING COUNT(ur.id) > 1 ORDER BY u.id'
);
$safeSelect(
    'Mismatch role dosen vs tabel dosen',
    "SELECT u.id AS user_id, u.username, 'punya_role_tanpa_profil_dosen' AS masalah FROM users u JOIN user_roles ur ON ur.user_id = u.id JOIN roles r ON r.id = ur.role_id AND r.kode = 'dosen' LEFT JOIN dosen d ON d.user_id = u.id WHERE d.id IS NULL UNION ALL SELECT d.user_id, u.username, 'punya_profil_dosen_tanpa_role' AS masalah FROM dosen d JOIN users u ON u.id = d.user_id LEFT JOIN (SELECT ur2.user_id FROM user_roles ur2 JOIN roles r2 ON r2.id = ur2.role_id WHERE r2.kode = 'dosen') x ON x.user_id = d.user_id WHERE x.user_id IS NULL"
);
$safeSelect(
    'Mismatch role mahasiswa vs tabel mahasiswa',
    "SELECT u.id AS user_id, u.username, 'punya_role_tanpa_profil_mhs' AS masalah FROM users u JOIN user_roles ur ON ur.user_id = u.id JOIN roles r ON r.id = ur.role_id AND r.kode = 'mahasiswa' LEFT JOIN mahasiswa m ON m.user_id = u.id WHERE m.id IS NULL UNION ALL SELECT m.user_id, u.username, 'punya_profil_mhs_tanpa_role' AS masalah FROM mahasiswa m JOIN users u ON u.id = m.user_id LEFT JOIN (SELECT ur2.user_id FROM user_roles ur2 JOIN roles r2 ON r2.id = ur2.role_id WHERE r2.kode = 'mahasiswa') x ON x.user_id = m.user_id WHERE x.user_id IS NULL"
);
$safeSelect(
    'Kelengkapan profil mahasiswa',
    'SELECT m.id, m.nim, (b.id IS NOT NULL) AS punya_biodata, (a.id IS NOT NULL) AS punya_alamat, (p.id IS NOT NULL) AS punya_pendidikan_asal, (SELECT COUNT(*) FROM mahasiswa_keluarga k WHERE k.mahasiswa_id = m.id) AS jml_keluarga FROM mahasiswa m LEFT JOIN mahasiswa_biodata b ON b.mahasiswa_id = m.id LEFT JOIN mahasiswa_alamat a ON a.mahasiswa_id = m.id LEFT JOIN mahasiswa_pendidikan_asal p ON p.mahasiswa_id = m.id ORDER BY m.id'
);

$section('3. REGISTRASI, RIWAYAT, KRS, KELAS & JADWAL');
$safeSelect(
    'Distribusi registrasi_semester',
    'SELECT status, COUNT(*) AS jml, SUM(CASE WHEN penempatan_dikunci_at IS NULL THEN 1 ELSE 0 END) AS belum_dikunci FROM registrasi_semester GROUP BY status ORDER BY status'
);
$safeSelect(
    'Mismatch registrasi vs rombel/paket/riwayat',
    'SELECT r.id AS registrasi_id, r.semester_studi, p.semester_studi AS paket_semester, p.kurikulum_id AS paket_kurikulum, h.kurikulum_id AS riwayat_kurikulum, r.periode_akademik_id AS reg_periode, rm.periode_akademik_id AS rombel_periode FROM registrasi_semester r JOIN riwayat_studi h ON h.id = r.riwayat_studi_id JOIN rombel rm ON rm.id = r.rombel_id JOIN paket_semester p ON p.id = rm.paket_semester_id WHERE r.semester_studi <> p.semester_studi OR p.kurikulum_id <> h.kurikulum_id OR r.periode_akademik_id <> rm.periode_akademik_id'
);
$safeSelect(
    'Distribusi krs',
    'SELECT status, COUNT(*) AS jml FROM krs GROUP BY status ORDER BY status'
);
$safeSelect(
    'Inkonsistensi status header krs vs detail_krs',
    "SELECT k.id AS krs_id, k.status AS krs_status, d.status AS detail_status, COUNT(d.id) AS jml FROM krs k JOIN detail_krs d ON d.krs_id = k.id WHERE (k.status IN ('draf', 'diajukan') AND d.status <> 'terdaftar') OR (k.status = 'disahkan' AND d.status <> 'aktif') OR (k.status = 'dibatalkan' AND d.status <> 'dibatalkan') GROUP BY k.id, k.status, d.status"
);
$safeSelect(
    'KRS tanpa detail_krs',
    'SELECT k.id, k.status FROM krs k LEFT JOIN detail_krs d ON d.krs_id = k.id WHERE d.id IS NULL'
);
$safeSelect(
    'Duplikat detail_krs per (mahasiswa_id, kelas_kuliah_id)',
    'SELECT h.mahasiswa_id, d.kelas_kuliah_id, COUNT(*) AS jml FROM detail_krs d JOIN krs k ON k.id = d.krs_id JOIN registrasi_semester r ON r.id = k.registrasi_semester_id JOIN riwayat_studi h ON h.id = r.riwayat_studi_id GROUP BY h.mahasiswa_id, d.kelas_kuliah_id HAVING COUNT(*) > 1'
);
$safeSelect(
    'Statistik kelas_kuliah & sks_snapshot per status',
    'SELECT status, COUNT(*) AS jml_kelas, MIN(sks_snapshot) AS min_sks, MAX(sks_snapshot) AS max_sks, SUM(sks_snapshot) AS total_sks FROM kelas_kuliah GROUP BY status ORDER BY status'
);
$safeSelect(
    'Kelas tanpa koordinator aktif / pengajar aktif',
    'SELECT c.id, c.kode, c.status, SUM(CASE WHEN pk.aktif = 1 THEN 1 ELSE 0 END) AS jml_pengajar_aktif, SUM(CASE WHEN pk.koordinator_aktif = 1 THEN 1 ELSE 0 END) AS jml_koordinator_aktif FROM kelas_kuliah c LEFT JOIN pengajar_kelas pk ON pk.kelas_kuliah_id = c.id GROUP BY c.id, c.kode, c.status HAVING jml_pengajar_aktif = 0 OR jml_koordinator_aktif = 0'
);
$safeSelect(
    'Anomali jadwal_kuliah (jam/tanggal terbalik)',
    'SELECT id, kelas_kuliah_id, jam_mulai, jam_selesai, berlaku_mulai, berlaku_selesai, aktif FROM jadwal_kuliah WHERE jam_selesai <= jam_mulai OR berlaku_selesai < berlaku_mulai'
);

$section('4. PERTEMUAN, BACKUP & PRESENSI');
$safeSelect(
    'Distribusi pertemuan per status',
    'SELECT status, COUNT(*) AS jml FROM pertemuan GROUP BY status ORDER BY status'
);
$safeSelect(
    'Pertemuan tanpa daftar presensi_pertemuan',
    'SELECT p.id, p.kelas_kuliah_id, p.nomor, p.jenis, p.status FROM pertemuan p LEFT JOIN presensi_pertemuan pp ON pp.pertemuan_id = p.id WHERE pp.id IS NULL ORDER BY p.id'
);
$safeSelect(
    'Pertemuan selesai dengan waktu aktual tidak valid',
    "SELECT id, kelas_kuliah_id, nomor, status, mulai_aktual, selesai_aktual FROM pertemuan WHERE status = 'selesai' AND (mulai_aktual IS NULL OR selesai_aktual IS NULL OR selesai_aktual <= mulai_aktual)"
);
$safeSelect(
    'Distribusi presensi_pertemuan per status',
    'SELECT status, COUNT(*) AS jml FROM presensi_pertemuan GROUP BY status ORDER BY status'
);
$safeSelect(
    'Presensi terbuka pada pertemuan selesai/batal',
    "SELECT pp.id, pp.pertemuan_id, p.status AS status_pertemuan, pp.status AS status_presensi FROM presensi_pertemuan pp JOIN pertemuan p ON p.id = pp.pertemuan_id WHERE pp.status = 'terbuka' AND p.status IN ('selesai', 'batal')"
);
$safeSelect(
    'Mismatch jumlah_peserta vs COUNT(presensi)',
    'SELECT pp.id, pp.pertemuan_id, pp.jumlah_peserta, COUNT(pr.id) AS aktual_baris FROM presensi_pertemuan pp LEFT JOIN presensi pr ON pr.presensi_pertemuan_id = pp.id GROUP BY pp.id, pp.pertemuan_id, pp.jumlah_peserta HAVING pp.jumlah_peserta <> COUNT(pr.id)'
);
$safeSelect(
    'Distribusi presensi per status',
    'SELECT status, COUNT(*) AS jml FROM presensi GROUP BY status ORDER BY status'
);
$safeSelect(
    'Presensi dengan KRS/detail_krs non-aktif atau mahasiswa mismatch',
    "SELECT pr.id, pr.presensi_pertemuan_id, pr.detail_krs_id, pr.mahasiswa_id, h.mahasiswa_id AS mhs_krs, d.status AS detail_status, k.status AS krs_status FROM presensi pr JOIN detail_krs d ON d.id = pr.detail_krs_id JOIN krs k ON k.id = d.krs_id JOIN registrasi_semester r ON r.id = k.registrasi_semester_id JOIN riwayat_studi h ON h.id = r.riwayat_studi_id WHERE d.status <> 'aktif' OR k.status <> 'disahkan' OR pr.mahasiswa_id <> h.mahasiswa_id"
);
if ($has('pertemuan_backup_20261028')) {
    $safeSelect(
        'Perbandingan pertemuan_backup_20261028 vs pertemuan',
        'SELECT COUNT(*) AS total_backup, SUM(CASE WHEN p.id IS NOT NULL THEN 1 ELSE 0 END) AS masih_ada, SUM(CASE WHEN p.id IS NULL THEN 1 ELSE 0 END) AS hilang_di_utama, SUM(CASE WHEN p.id IS NOT NULL AND BINARY CAST(p.status AS CHAR) <> BINARY CAST(b.status AS CHAR) THEN 1 ELSE 0 END) AS status_berubah FROM pertemuan_backup_20261028 b LEFT JOIN pertemuan p ON p.id = b.id'
    );
}

$section('5. KEGIATAN, PENGUMPULAN, BERKAS, NOTIFIKASI & AUDIT');
$safeSelect(
    'Distribusi kegiatan',
    'SELECT jenis, metode, status, COUNT(*) AS jml FROM kegiatan GROUP BY jenis, metode, status ORDER BY jenis, metode, status'
);
$safeSelect(
    'Kegiatan terhubung ke pertemuan batal',
    "SELECT kg.id, kg.pertemuan_id, kg.status FROM kegiatan kg JOIN pertemuan p ON p.id = kg.pertemuan_id WHERE p.status = 'batal'"
);
$safeSelect(
    'Distribusi pengumpulan',
    'SELECT status, COUNT(*) AS jml, SUM(CASE WHEN dikirim_at > tenggat_snapshot THEN 1 ELSE 0 END) AS terlambat FROM pengumpulan GROUP BY status'
);
$safeSelect(
    'Mismatch pemilik_id pengumpulan vs pemilik detail_krs',
    'SELECT pg.id, pg.pemilik_id, m.user_id AS pemilik_krs FROM pengumpulan pg JOIN detail_krs d ON d.id = pg.detail_krs_id JOIN krs k ON k.id = d.krs_id JOIN registrasi_semester r ON r.id = k.registrasi_semester_id JOIN riwayat_studi h ON h.id = r.riwayat_studi_id JOIN mahasiswa m ON m.id = h.mahasiswa_id WHERE pg.pemilik_id <> m.user_id'
);
$safeSelect(
    'Distribusi berkas (storage_disk, pemeriksaan, status)',
    'SELECT storage_disk, pemeriksaan, status, COUNT(*) AS jml FROM berkas GROUP BY storage_disk, pemeriksaan, status ORDER BY storage_disk, pemeriksaan, status'
);
$safeSelect(
    'Duplikat sha256 di berkas',
    'SELECT sha256, COUNT(*) AS jml FROM berkas GROUP BY sha256 HAVING COUNT(*) > 1'
);
$safeSelect(
    'Lampiran aktif menunjuk ke berkas tidak tersedia',
    "SELECT 'kegiatan_berkas' AS sumber, kb.berkas_id, b.status FROM kegiatan_berkas kb JOIN berkas b ON b.id = kb.berkas_id WHERE kb.aktif = 1 AND b.status <> 'tersedia' UNION ALL SELECT 'pengumpulan_berkas' AS sumber, pb.berkas_id, b.status FROM pengumpulan_berkas pb JOIN berkas b ON b.id = pb.berkas_id WHERE pb.aktif = 1 AND b.status <> 'tersedia'"
);
$safeSelect(
    'Mismatch snapshot pengumpulan_berkas vs berkas (binary compare)',
    'SELECT pb.pengumpulan_id, pb.berkas_id, pb.ukuran_byte AS snap_size, b.ukuran_byte AS live_size FROM pengumpulan_berkas pb JOIN berkas b ON b.id = pb.berkas_id WHERE pb.aktif = 1 AND (pb.ukuran_byte <> b.ukuran_byte OR BINARY pb.sha256 <> BINARY b.sha256)'
);
$safeSelect(
    'Berkas yatim (belum dirujuk modul mana pun)',
    'SELECT b.id, b.status, b.storage_disk, b.object_key FROM berkas b WHERE NOT EXISTS (SELECT 1 FROM kegiatan_berkas kb WHERE kb.berkas_id = b.id) AND NOT EXISTS (SELECT 1 FROM pengumpulan_berkas pb WHERE pb.berkas_id = b.id) AND NOT EXISTS (SELECT 1 FROM materi_berkas mb WHERE mb.berkas_id = b.id) AND NOT EXISTS (SELECT 1 FROM mahasiswa_biodata_berkas mbb WHERE mbb.berkas_id = b.id) AND NOT EXISTS (SELECT 1 FROM pembayaran p WHERE p.bukti_berkas_id = b.id) AND NOT EXISTS (SELECT 1 FROM permohonan_surat ps WHERE ps.lampiran_berkas_id = b.id OR ps.hasil_berkas_id = b.id) ORDER BY b.id'
);

echo "\n[Cek keberadaan file fisik berkas di Storage]\n";
$ada = 0;
$hilang = 0;
$gagalDisk = 0;
foreach (DB::table('berkas')->orderBy('id')->get(['id', 'storage_disk', 'object_key', 'status']) as $b) {
    try {
        if (Storage::disk($b->storage_disk)->exists($b->object_key)) {
            $ada++;
        } else {
            $hilang++;
            echo '  HILANG: berkas_id='.$b->id.' disk='.$b->storage_disk.' status='.$b->status.' key='.$b->object_key."\n";
        }
    } catch (Throwable $e) {
        $gagalDisk++;
        echo '  ERROR DISK: berkas_id='.$b->id.' disk='.$b->storage_disk.' msg='.$e->getMessage()."\n";
    }
}
echo '  Ringkasan fisik: ada='.$ada.' | hilang='.$hilang.' | error_disk='.$gagalDisk."\n";

$safeSelect(
    'Distribusi notifikasi',
    'SELECT jenis, sumber_tabel, COUNT(*) AS jml, SUM(CASE WHEN dibaca_at IS NULL THEN 1 ELSE 0 END) AS belum_dibaca FROM notifikasi GROUP BY jenis, sumber_tabel ORDER BY jenis, sumber_tabel'
);
$safeSelect(
    'Distribusi audit_log (entitas, aksi)',
    'SELECT entitas, aksi, COUNT(*) AS jml, SUM(CASE WHEN pelaku_id IS NULL THEN 1 ELSE 0 END) AS pelaku_null FROM audit_log GROUP BY entitas, aksi ORDER BY entitas, aksi'
);
