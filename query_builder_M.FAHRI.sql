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