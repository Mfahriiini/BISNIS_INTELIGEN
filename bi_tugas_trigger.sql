
-- 2. Tabel Mahasiswa (Untuk Trigger No. 3)

CREATE TABLE mahasiswa (
    id_mahasiswa INT PRIMARY KEY,
    nama_mahasiswa VARCHAR(100),
    total_nilai INT DEFAULT 0 -- Kolom ini akan diisi otomatis oleh Trigger
);

-- 3. Tabel Mata Kuliah (Untuk Stored Procedure Error Handling)
CREATE TABLE mata_kuliah (
    id_mk INT PRIMARY KEY,
    nama_mk VARCHAR(100)
);

-- 4. Tabel Nilai (Tabel Utama untuk semua soal)
CREATE TABLE nilai (
    id_nilai INT AUTO_INCREMENT PRIMARY KEY,
    id_mahasiswa INT,
    nilai INT,
    FOREIGN KEY (id_mahasiswa) REFERENCES mahasiswa(id_mahasiswa)
);

-- 5. Tabel Log (Khusus untuk Trigger No. 2)
CREATE TABLE log_hapus_nilai (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_nilai_dihapus INT,
    nilai_dihapus INT,
    waktu_hapus DATETIME
);

-- 6. Isi Data Awal (Dummy Data BARU)
-- Kita pakai ID 10 dan 11 supaya tidak bentrok dengan ID 1 dan 2 yang sudah ada
INSERT INTO mahasiswa (id_mahasiswa, nama_mahasiswa) VALUES 
(10, 'Fahri'), 
(11, 'Iman');

-- Kita pakai ID 201 dan 202 untuk mata kuliah baru
INSERT INTO mata_kuliah (id_mk, nama_mk) VALUES 
(201, 'Jaringan Komputer'), 
(202, 'Kecerdasan Buatan');

-- Isi Nilai untuk Mahasiswa ID 10 dan 11
-- Mahasiswa 10 (Fahri) -> Nilai campur
INSERT INTO nilai (id_mahasiswa, nilai) VALUES (10, 80), (10, 40);

-- Mahasiswa 11 (Iman) -> Nilai bagus
INSERT INTO nilai (id_mahasiswa, nilai) VALUES (11, 90);

-- Pastikan menggunakan database yang benar (sesuai yang aktif di VS Code kamu)
-- USE nama_database_kamu; 

DELIMITER //

-- ==============================================================
-- SOAL 1: Blokir Hapus Data Jika Nilai < 50
-- ==============================================================
-- Logika: Sebelum dihapus (BEFORE DELETE), cek dulu angkanya.
CREATE TRIGGER blokir_hapus_nilai_rendah
BEFORE DELETE ON nilai
FOR EACH ROW
BEGIN
    IF OLD.nilai < 50 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'GAGAL: Nilai di bawah 50 tidak boleh dihapus!';
    END IF;
END //

-- ==============================================================
-- SOAL 2: Catat Data yang Dihapus ke Tabel Log (AFTER DELETE)
-- ==============================================================
-- Logika: Setelah berhasil dihapus (AFTER DELETE), salin data lama ke tabel log.
CREATE TRIGGER log_data_terhapus
AFTER DELETE ON nilai
FOR EACH ROW
BEGIN
    INSERT INTO log_hapus_nilai (id_nilai_dihapus, nilai_dihapus, waktu_hapus)
    VALUES (OLD.id_nilai, OLD.nilai, NOW());
END //

-- ==============================================================
-- SOAL 3: Update Kolom total_nilai di Tabel Mahasiswa (BEFORE UPDATE)
-- ==============================================================
-- Penjelasan: Soal meminta "menambahkan kolom total_nilai", maksud teknisnya
-- adalah "mengisi value kolom total_nilai" secara otomatis saat data mahasiswa di-update.
CREATE TRIGGER update_total_nilai_mahasiswa
BEFORE UPDATE ON mahasiswa
FOR EACH ROW
BEGIN
    DECLARE v_total INT;
    
    -- Hitung total nilai dari tabel nilai milik mahasiswa tersebut
    SELECT SUM(nilai) INTO v_total 
    FROM nilai 
    WHERE id_mahasiswa = NEW.id_mahasiswa;
    
    -- Masukkan hasilnya ke kolom total_nilai
    -- IFNULL digunakan jaga-jaga kalau nilainya kosong, dianggap 0
    SET NEW.total_nilai = IFNULL(v_total, 0);
END //

DELIMITER ;

DELETE FROM nilai WHERE id_mahasiswa = 10 AND nilai = 40;
-- Hasil yang diharapkan: Error Message "GAGAL: Nilai di bawah 50 tidak boleh dihapus!"

DELETE FROM nilai WHERE id_mahasiswa = 10 AND nilai = 80;
-- Cek apakah masuk ke tabel log?
SELECT * FROM log_hapus_nilai;
-- Hasil yang diharapkan: Ada data baru di tabel log berisi nilai 80.

-- Cek dulu data awal (total_nilai pasti masih 0 atau NULL)
SELECT * FROM mahasiswa WHERE id_mahasiswa = 11;

-- Lakukan pemicu (Update Nama)
UPDATE mahasiswa SET nama_mahasiswa = 'Iman Santoso' WHERE id_mahasiswa = 11;

-- Cek lagi, kolom total_nilai harusnya sudah terisi angka 90 (sesuai nilai Iman)
SELECT * FROM mahasiswa WHERE id_mahasiswa = 11;

DELIMITER //

-- =============================================
-- 1. MEMBUAT PROSEDUR CEK KELULUSAN
-- =============================================
CREATE PROCEDURE cek_kelulusan(IN p_id_mahasiswa INT)
BEGIN
    DECLARE v_rata FLOAT;
    -- Hitung rata-rata
    SELECT AVG(nilai) INTO v_rata FROM nilai WHERE id_mahasiswa = p_id_mahasiswa;
    
    -- Logika IF/ELSE
    IF v_rata >= 75 THEN
        SELECT CONCAT('Mahasiswa ID ', p_id_mahasiswa, ' LULUS. Rata-rata: ', v_rata) AS Status;
    ELSE
        SELECT CONCAT('Mahasiswa ID ', p_id_mahasiswa, ' TIDAK LULUS. Rata-rata: ', v_rata) AS Status;
    END IF;
END //

-- =============================================
-- 2. MEMBUAT PROSEDUR TOTAL NILAI (LOOPING)
-- =============================================
CREATE PROCEDURE total_nilai_semua_mahasiswa()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_nilai INT;
    DECLARE v_total INT DEFAULT 0;
    
    -- Cursor
    DECLARE cur CURSOR FOR SELECT nilai FROM nilai;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_nilai;
        IF done THEN LEAVE read_loop; END IF;
        SET v_total = v_total + v_nilai;
    END LOOP;
    CLOSE cur;
    
    SELECT v_total AS Total_Seluruh_Nilai_Di_Database;
END //

-- =============================================
-- 3. MEMBUAT PROSEDUR CARI MATKUL (ERROR HANDLING)
-- =============================================
CREATE PROCEDURE cari_nama_matakuliah(IN p_id_mk INT)
BEGIN
    DECLARE v_nama_mk VARCHAR(100);
    
    -- Error Handler jika data tidak ketemu
    DECLARE EXIT HANDLER FOR NOT FOUND SELECT 'Mata kuliah tidak ditemukan' AS Pesan_Error;

    SELECT nama_mk INTO v_nama_mk FROM mata_kuliah WHERE id_mk = p_id_mk;
    SELECT v_nama_mk AS Nama_Matkul;
END //

DELIMITER ;


-- Cek Fahri (ID 10)
-- Nilainya: 80 & 40. Rata-rata: 60. -> Harusnya: TIDAK LULUS
CALL cek_kelulusan(10); 

-- Cek Iman (ID 11)
-- Nilainya: 90. Rata-rata: 90. -> Harusnya: LULUS
CALL cek_kelulusan(11);

-- Menghitung total semua nilai (80 + 40 + 90)
-- Harusnya hasilnya: 210
CALL total_nilai_semua_mahasiswa();

-- Cari Mata Kuliah yang ADA (ID 201)
-- Harusnya muncul: "Jaringan Komputer"
CALL cari_nama_matakuliah(201);

-- Cari Mata Kuliah yang TIDAK ADA (Misal ID 999)
-- Harusnya muncul pesan: "Mata kuliah tidak ditemukan"
CALL cari_nama_matakuliah(999);