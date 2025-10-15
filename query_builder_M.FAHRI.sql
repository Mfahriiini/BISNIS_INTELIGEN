-- Jawaban nomor 1 Membuat table berdasarkan entitas-entitas pada diagram
-- Membuat tabel untuk nelayan
CREATE TABLE nelayan (
    id_nelayan INT(11),
    nama_nelayan VARCHAR(100),
    alamat VARCHAR(255)
);

-- Membuat tabel untuk kapal
CREATE TABLE kapal (
    id_kapal INT(11),
    nama_kapal VARCHAR(100),
    kapasitas_kapal DECIMAL(10, 2),
    id_nelayan INT(11)
);

-- Membuat tabel untuk jenis ikan
CREATE TABLE jenis_ikan (
    id_jenis_ikan INT(11),
    nama_ikan VARCHAR(100),
    kategori_ikan VARCHAR(50)
);

-- Membuat tabel untuk daerah tangkap
CREATE TABLE daerah_tangkap (
    id_daerah INT(11),
    nama_daerah VARCHAR(100),
    koordinat VARCHAR(100)
);

-- Membuat tabel untuk hasil tangkapan nelayan
CREATE TABLE hasil_tangkapan (
    id_tangkapan INT(11),
    id_nelayan INT(11),
    id_jenis_ikan INT(11),
    id_daerah INT(11),
    berat_tangkapan DECIMAL(10, 2)
);

-- Membuat tabel untuk pelabuhan
CREATE TABLE pelabuhan (
    id_pelabuhan INT(11),
    nama_pelabuhan VARCHAR(100),
    lokasi VARCHAR(255)
);

-- Membuat tabel untuk pendaratan ikan di pelabuhan
CREATE TABLE pendaratan_ikan (
    id_pendaratan INT(11),
    id_pelabuhan INT(11),
    id_tangkapan INT(11),
    tanggal_pendaratan DATE
);

-- Membuat tabel untuk penjual ikan
CREATE TABLE penjual_ikan (
    id_penjual INT(11),
    nama_penjual VARCHAR(100),
    id_pelabuhan INT(11)
);

-- Membuat tabel untuk harga ikan
CREATE TABLE harga_ikan (
    id_harga INT(11),
    id_jenis_ikan INT(11),
    id_pelabuhan INT(11),
    harga_per_kg DECIMAL(10, 2)
);

-- Membuat tabel untuk pembeli ikan
CREATE TABLE pembeli_ikan (
    id_pembeli INT(11),
    nama_pembeli VARCHAR(100),
    id_penjual INT(11),
    jumlah_pembelian DECIMAL(10, 2),
    tanggal_pembelian DATE
);

-- Jawaban nomor 2 Memasukan data data setiap table
-- Mengisi tabel nelayan
INSERT INTO nelayan (id_nelayan, nama_nelayan, alamat) VALUES
(1, 'Budi', 'Jalan Laut 10'),
(2, 'Slamet', 'Jalan Samudra 20'),
(3, 'Joko', 'Jalan Bahari 5'),
(4, 'Hasan', 'Jalan Pelabuhan 15'),
(5, 'Hendra', 'Jalan Karang 30'),
(6, 'Rahmat', 'Jalan Laut Selatan 12'),
(7, 'Dewi', 'Jalan Samudra Kecil 18'),
(8, 'Fajar', 'Jalan Ikan Patin 9'),
(9, 'Rizal', 'Jalan Pantai Timur 27'),
(10, 'Andi', 'Jalan Karang Laut 5');

-- Mengisi tabel kapal
INSERT INTO kapal (id_kapal, nama_kapal, kapasitas_kapal, id_nelayan) VALUES
(101, 'Sumber Laut', 100, 1),
(102, 'Makmur Jaya', 120, 2),
(103, 'Bahari Indah', 150, 3),
(104, 'Laut Sejahtera', 200, 4),
(105, 'Nusantara Indah', 180, 5),
(106, 'Nusantara', 130, 6),
(107, 'Samudra Perkasa', 150, 7),
(108, 'Angin Laut', 110, 8),
(109, 'Bintang Laut', 140, 9),
(110, 'Bahari Sejahtera', 120, 10);

-- Mengisi tabel jenis_ikan
INSERT INTO jenis_ikan (id_jenis_ikan, nama_ikan, kategori_ikan) VALUES
(1, 'Tongkol', 'Pelagis Kecil'),
(2, 'Tenggiri', 'Pelagis Besar'),
(3, 'Cakalang', 'Pelagis Kecil'),
(4, 'Layur', 'Demersal'),
(5, 'Kakap Merah', 'Karang'),
(6, 'Tuna', 'Pelagis Besar'),
(7, 'Barakuda', 'Pelagis Besar'),
(8, 'Ikan Kembung', 'Pelagis Kecil'),
(9, 'Layang', 'Pelagis Kecil'),
(10, 'Kakap', 'Karang');

-- Mengisi tabel daerah_tangkap
INSERT INTO daerah_tangkap (id_daerah, nama_daerah, koordinat) VALUES
(301, 'Laut Jawa', '-6.112, 110.419'),
(302, 'Samudra Hindia', '-9.412, 112.873'),
(303, 'Selat Makassar', '-2.205, 117.461'),
(304, 'Laut Banda', '-4.523, 129.289'),
(305, 'Selat Karimata', '-1.832, 108.972'),
(306, 'Laut Sulawesi', '-3.945, 123.721'),
(307, 'Selat Sunda', '-5.882, 105.842'),
(308, 'Laut Jawa', '-6.105, 110.719'),
(309, 'Laut Maluku', '-1.654, 126.451'),
(310, 'Samudra Hindia', '-9.125, 112.453');

-- Mengisi tabel hasil_tangkapan
INSERT INTO hasil_tangkapan (id_tangkapan, id_nelayan, id_jenis_ikan, id_daerah, berat_tangkapan) VALUES
(5001, 1, 1, 301, 500),
(5002, 2, 2, 302, 400),
(5003, 3, 3, 303, 350),
(5004, 4, 4, 304, 450),
(5005, 5, 5, 305, 600),
(5006, 6, 6, 306, 520),
(5007, 7, 7, 307, 480),
(5008, 8, 8, 308, 360),
(5009, 9, 9, 309, 420),
(5010, 10, 10, 310, 530),
(5011, 1, 1, 301, 200),
(5012, 2, 2, 302, 150),
(5013, 3, 3, 303, 300),
(5014, 4, 4, 304, 250),
(5015, 5, 5, 305, 220),
(5016, 6, 6, 306, 180),
(5017, 2, 2, 302, 160),
(5018, 4, 4, 304, 210),
(5019, 6, 6, 306, 190),
(5020, 7, 7, 307, 230),
(5021, 8, 8, 308, 400);

-- Mengisi tabel pelabuhan
INSERT INTO pelabuhan (id_pelabuhan, nama_pelabuhan, lokasi) VALUES
(1, 'Pelabuhan Perikanan Samudra Jakarta', 'Jakarta'),
(2, 'Pelabuhan Perikanan Samudra Cilacap', 'Cilacap'),
(3, 'Pelabuhan Perikanan Samudra Bitung', 'Bitung'),
(4, 'Pelabuhan Perikanan Samudra Kendari', 'Kendari'),
(5, 'Pelabuhan Perikanan Samudra Ambon', 'Ambon'),
(6, 'Pelabuhan Perikanan Samudra Tual', 'Tual'),
(7, 'Pelabuhan Perikanan Samudra Palabuhanratu', 'Palabuhanratu'),
(8, 'Pelabuhan Perikanan Samudra Muara Angke', 'Jakarta Utara'),
(9, 'Pelabuhan Perikanan Samudra Ternate', 'Ternate'),
(10, 'Pelabuhan Perikanan Samudra Bali', 'Bali');

-- Mengisi tabel pendaratan_ikan
INSERT INTO pendaratan_ikan (id_pendaratan, id_pelabuhan, id_tangkapan, tanggal_pendaratan) VALUES
(9001, 1, 5001, '2024-09-12'),
(9002, 2, 5002, '2024-09-13'),
(9003, 3, 5003, '2024-09-14'),
(9004, 4, 5004, '2024-09-15'),
(9005, 5, 5005, '2024-09-16'),
(9006, 6, 5006, '2024-09-16'),
(9007, 7, 5007, '2024-09-17'),
(9008, 8, 5008, '2024-09-17'),
(9009, 9, 5009, '2024-09-18'),
(9010, 10, 5010, '2024-09-18'),
(9011, 1, 5011, '2024-09-19'),
(9012, 2, 5012, '2024-09-19'),
(9013, 3, 5013, '2024-09-20'),
(9014, 4, 5014, '2024-09-20'),
(9015, 5, 5015, '2024-09-21'),
(9016, 6, 5016, '2024-09-25'),
(9017, 2, 5017, '2024-09-26'),
(9018, 4, 5018, '2024-09-27'),
(9019, 6, 5019, '2024-09-28'),
(9020, 7, 5020, '2024-09-29'),
(9021, 10, 5021, '2024-09-30');

-- Mengisi tabel penjual_ikan
INSERT INTO penjual_ikan (id_penjual, nama_penjual, id_pelabuhan) VALUES
(101, 'Pak Budi', 1),
(102, 'Pak Slamet', 2),
(103, 'Pak Joko', 3),
(104, 'Bu Siti', 4),
(105, 'Pak Yoyo', 5),
(106, 'Pak Herman', 6),
(107, 'Bu Nina', 7),
(108, 'Pak Edi', 8),
(109, 'Bu Wati', 9),
(110, 'Pak Suryo', 10);

-- Mengisi tabel harga_ikan
INSERT INTO harga_ikan (id_harga, id_jenis_ikan, id_pelabuhan, harga_per_kg) VALUES
(1, 1, 1, 50000),
(2, 2, 2, 75000),
(3, 3, 3, 60000),
(4, 4, 4, 40000),
(5, 5, 5, 85000),
(6, 6, 6, 85000),
(7, 7, 7, 76000),
(8, 8, 8, 35000),
(9, 9, 9, 32000),
(10, 10, 10, 70000);

-- Mengisi tabel pembeli_ikan
INSERT INTO pembeli_ikan (id_pembeli, nama_pembeli, id_penjual, jumlah_pembelian, tanggal_pembelian) VALUES
(1001, 'Pak Ahmad', 101, 50, '2024-09-12'),
(1002, 'Bu Rini', 102, 100, '2024-09-13'),
(1003, 'Pak Sugeng', 103, 75, '2024-09-14'),
(1004, 'Bu Dian', 104, 60, '2024-09-15'),
(1005, 'Pak Iwan', 106, 90, '2024-09-16'),
(1006, 'Bu Ani', 107, 40, '2024-09-16'),
(1007, 'Pak Hari', 108, 120, '2024-09-17'),
(1008, 'Bu Nita', 109, 85, '2024-09-17'),
(1009, 'Pak Danu', 110, 70, '2024-09-18'),
(1010, 'Bu Sari', 101, 95, '2024-09-18'),
(1011, 'Pak Ahmad', 101, 50, '2024-09-19'),
(1012, 'Pak Budi', 102, 75, '2024-09-19'),
(1013, 'Bu Citra', 103, 60, '2024-09-20'),
(1014, 'Bu Dewi', 104, 80, '2024-09-20'),
(1015, 'Pak Eko', 106, 70, '2024-09-21'),
(1016, 'Pak Fahmi', 101, 55, '2024-09-25'),
(1017, 'Bu Gita', 103, 62, '2024-09-26'),
(1018, 'Pak Hendra', 104, 78, '2024-09-27'),
(1019, 'Bu Indah', 102, 8, '2024-09-28'),
(1020, 'Pak Joko', 106, 710, '2024-09-29');

--Jawaban nomor 3 Mengubah berat tangkapan menjadi 550 kg
UPDATE hasil_tangkapan
SET berat_tangkapan = 550
WHERE id_tangkapan = 5001;

SELECT * FROM hasil_tangkapan;

--Jawaban nomor 4 Mengubah harga ikan Tenggiri
UPDATE harga_ikan
SET harga_per_kg = 80000
WHERE id_jenis_ikan = 2 AND id_pelabuhan = 2;

--Nomor 5 Mengubah nama penjual ikan
UPDATE penjual_ikan
SET nama_penjual = 'Pak Joni'
WHERE nama_penjual = 'Pak Joko';

SELECT * FROM penjual_ikan;

--Nomor 6 Mengubah nama pelabuhan
SELECT * FROM pelabuhan;
UPDATE pelabuhan
SET lokasi = 'Ambon Baru'
WHERE lokasi = 'Ambon';

--Nomor 7 Mengubah tanggal pendaratan
SELECT * FROM pendaratan_ikan;
UPDATE pendaratan_ikan
SET tanggal_pendaratan = '2024-09-15'
WHERE id_pendaratan = 9003;

--Nomor 8 Menghapus data sebelum tanggal tersebut
DELETE FROM pendaratan_ikan
WHERE tanggal_pendaratan < '2024-09-30';

--Nomor 9 Menghapus data dari id_tangkapan 5021
DELETE FROM hasil_tangkapan
WHERE id_tangkapan = 5021;

--Nomor 10 menghapus data Penjual_Ikan yang tidak aktif mejual
SELECT * FROM penjual_ikan;
DELETE FROM penjual_ikan
WHERE nama_penjual = 'Pak Yoyo';

--Nomor 11 Menampilkan data kapal yang berkapasitas lebih dari 150
SELECT * FROM kapal;
SELECT nama_kapal, kapasitas_kapal
FROM kapal
WHERE kapasitas_kapal > 150;

--Nomor 12 Menampilkan jenis ikan Pelagis Kecil 
SELECT * FROM jenis_ikan;
SELECT * FROM jenis_ikan
WHERE kategori_ikan = 'Pelagis Kecil';

--Nomor 13 Menampilkan gabungan dua table antara nelayan dan hasil tangkapan
SELECT
    n.id_nelayan,
    n.nama_nelayan,
    SUM(ht.berat_tangkapan) AS total_tangkapan
FROM nelayan n
JOIN hasil_tangkapan ht ON n.id_nelayan = ht.id_nelayan
GROUP BY n.id_nelayan, n.nama_nelayan;

--Nomor 14 Menampilkan nama dan jumlah pembelian ikan yang lebih dari 100kg
SELECT * FROM pembeli_ikan;
SELECT nama_pembeli, jumlah_pembelian
FROM pembeli_ikan
WHERE jumlah_pembelian > 100;

--Nomor 15 Menampilkan gabungan tabel nama ikan dan harga ikan yang lebih dari 60 ribu
SELECT * FROM jenis_ikan;
SELECT * FROM harga_ikan;
SELECT ji.nama_ikan, hi.harga_per_kg
FROM harga_ikan hi
JOIN jenis_ikan ji ON hi.id_jenis_ikan = ji.id_jenis_ikan
WHERE hi.harga_per_kg > 60000;

--Nomor 16 Menampilkan semua nama pembeli yang melakukan transaksi di tanggal tersebut
SELECT *
FROM pembeli_ikan
WHERE tanggal_pembelian = '2024-09-20';

--Nomor 17 Menamp[ilkan jenis ikan, dan hasil tangkapan dari 2 tabel gabungan
SELECT * FROM jenis_ikan;
SELECT * FROM hasil_tangkapan;
SELECT ht.id_tangkapan, ji.nama_ikan, ht.berat_tangkapan
FROM hasil_tangkapan ht
JOIN jenis_ikan ji ON ht.id_jenis_ikan = ji.id_jenis_ikan;

--Nomor 18
SELECT dt.nama_daerah, SUM(ht.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan ht
JOIN daerah_tangkap dt ON ht.id_daerah = dt.id_daerah
GROUP BY dt.nama_daerah;

--Nomor 19
SELECT ji.nama_ikan, AVG(hi.harga_per_kg) AS rata_rata_harga
FROM harga_ikan hi
JOIN jenis_ikan ji ON hi.id_jenis_ikan = ji.id_jenis_ikan
GROUP BY ji.nama_ikan;

--Nomor 20
SELECT n.id_nelayan, n.nama_nelayan, SUM(ht.berat_tangkapan) AS total_berat_tangkapan
FROM nelayan n
JOIN hasil_tangkapan ht ON n.id_nelayan = ht.id_nelayan
GROUP BY n.id_nelayan, n.nama_nelayan;

--Nomor 21
SELECT pi.id_penjual, pi.nama_penjual, COUNT(pbi.id_pembeli) AS total_jumlah_pembeli
FROM penjual_ikan pi
JOIN pembeli_ikan pbi ON pi.id_penjual = pbi.id_penjual
GROUP BY pi.id_penjual, pi.nama_penjual;

--Nomor 22
SELECT ji.nama_ikan, SUM(ht.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan ht
JOIN jenis_ikan ji ON ht.id_jenis_ikan = ji.id_jenis_ikan
GROUP BY ji.nama_ikan
ORDER BY total_berat_tangkapan DESC
LIMIT 1;

--Nomor 23
SELECT n.id_nelayan, n.nama_nelayan, ji.id_jenis_ikan, ji.nama_ikan, SUM(ht.berat_tangkapan) AS total_berat
FROM hasil_tangkapan ht
JOIN nelayan n ON ht.id_nelayan = n.id_nelayan
JOIN jenis_ikan ji ON ht.id_jenis_ikan = ji.id_jenis_ikan
GROUP BY n.id_nelayan, n.nama_nelayan, ji.id_jenis_ikan, ji.nama_ikan
ORDER BY n.nama_nelayan, ji.nama_ikan;

--Nomor 24
SELECT p.id_pelabuhan, p.nama_pelabuhan, AVG(hi.harga_per_kg) AS rata_rata_harga
FROM harga_ikan hi
JOIN pelabuhan p ON hi.id_pelabuhan = p.id_pelabuhan
GROUP BY p.id_pelabuhan, p.nama_pelabuhan
ORDER BY p.nama_pelabuhan;

--Nomor 25
SELECT
    pbi.id_pembeli,
    pbi.nama_pembeli,
    SUM(pbi.jumlah_pembelian * hi.harga_per_kg) AS total_pembelian
FROM pembeli_ikan pbi
JOIN penjual_ikan pi ON pbi.id_penjual = pi.id_penjual
JOIN harga_ikan hi ON pi.id_pelabuhan = hi.id_pelabuhan
/* Anggapan: jenis ikan yang dibeli tidak spesifik, jadi harga diambil dari rata-rata pelabuhan penjual. Query ini butuh asumsi lebih jelas. */
/* Jika diasumsikan setiap pembelian adalah untuk satu jenis ikan, maka perlu kolom id_jenis_ikan di tabel pembeli_ikan. */
/* Mari kita sederhanakan dengan asumsi yang paling mungkin: harga diasosiasikan dengan pelabuhan saja. */
GROUP BY pbi.id_pembeli, pbi.nama_pembeli
HAVING total_pembelian > 5000
ORDER BY total_pembelian DESC;