-- DDL
CREATE TABLE barang (
  kode_barang INT PRIMARY KEY,
  nama VARCHAR(50) NOT NULL,
  satuan VARCHAR(10) NOT NULL,
  hargajual INT,
  hargabeli INT,
  tgl_produksi DATE
);

CREATE TABLE kategori (
  id_kat INT PRIMARY KEY,
  nama_kat VARCHAR(50),
  id_barang INT,
  FOREIGN KEY (id_barang) REFERENCES barang(kode_barang)
);

-- DML
INSERT INTO barang (kode_barang, nama, satuan, hargajual, hargabeli, tgl_produksi)
VALUES
(101, 'Pulpen Pilot',   'pcs', 8000,  5000, '2025-09-01'),
(102, 'Buku Tulis A5',  'pcs', 12000, 9000, '2025-09-03'),
(103, 'Kopi Arabica',   'box', 65000, 48000, '2025-08-27'),
(104, 'Gula Pasir',     'kg',  16000, 12000, '2025-09-05'),
(105, 'Teh Celup',      'box', 14000, 10000, '2025-09-08'),
(106, 'Penggaris 30cm', 'pcs', 7000,  4000, '2025-09-09'),
(107, 'Beras Premium',  'kg',  15000, 13000, '2025-09-10'),
(108, 'Susu UHT 1L',    'pcs', 19000, 15000, '2025-09-12'),
(109, 'Pasta Gigi',     'pcs', 13000, 9000,  '2025-09-06'),
(110, 'Sabun Mandi',    'pcs', 9000,  6000,  '2025-09-04');

INSERT INTO kategori (id_kat, nama_kat, id_barang)
VALUES
(1, 'ATK',        101),
(2, 'ATK',        102),
(3, 'Minuman',    103),
(4, 'Sembako',    104),
(5, 'Minuman',    105),
(6, 'ATK',        106),
(7, 'Sembako',    107),
(8, 'Minuman',    108),
(9, 'Kebutuhan Rumah', 109),
(10, 'Kebutuhan Rumah', 110);

-- DQL

SELECT nama, hargajual, satuan
FROM barang;

SELECT DISTINCT satuan
FROM barang;

SELECT nama, hargajual
FROM barang
WHERE hargajual > 15000;

SELECT satuan, COUNT(*) AS jumlah_barang
FROM barang
GROUP BY satuan;

SELECT nama_kat, COUNT(*) AS jumlah
FROM kategori
GROUP BY nama_kat
HAVING COUNT(*) > 2;

SELECT nama, hargajual
FROM barang
ORDER BY hargajual DESC;

SELECT 
  k.nama_kat, 
  b.nama AS nama_barang,
  b.satuan,
  AVG(b.hargajual) AS rata_harga
FROM kategori k
JOIN barang b ON k.id_barang = b.kode_barang
WHERE b.hargajual > 10000
GROUP BY k.nama_kat
HAVING AVG(b.hargajual) > 15000
ORDER BY rata_harga DESC;

-- String Function
SELECT nama, UPPER(nama) AS nama_kapital
FROM barang;

SELECT nama, LOWER(nama) AS nama_kecil
FROM barang;

SELECT nama, SUBSTRING(nama, 1, 4) AS potongan
FROM barang;

SELECT CONCAT(nama, ' - ', satuan) AS label_barang
FROM barang;

SELECT nama, LENGTH(nama) AS jumlah_karakter
FROM barang;

SELECT CONCAT(UCASE(LEFT(nama,1)), LCASE(SUBSTRING(nama,2))) AS hasil
FROM barang;

-- Date Function

SELECT NOW() AS waktu_sekarang;

SELECT CURDATE() AS tanggal_hari_ini;

SELECT 
  tgl_produksi,
  YEAR(tgl_produksi) AS tahun,
  MONTH(tgl_produksi) AS bulan,
  DAY(tgl_produksi) AS hari
FROM barang;

SELECT 
  nama,
  tgl_produksi,
  DATEDIFF(CURDATE(), tgl_produksi) AS umur_hari
FROM barang
ORDER BY umur_hari DESC;

SELECT 
  tgl_produksi,
  DATE_FORMAT(tgl_produksi, '%d/%m/%Y') AS format_id,
  DATE_FORMAT(tgl_produksi, '%W, %M %e %Y') AS format_lengkap
FROM barang;

SELECT 
  tgl_produksi,
  MONTHNAME(tgl_produksi) AS nama_bulan,
  DAYNAME(tgl_produksi) AS nama_hari
FROM barang;

SELECT 
  EXTRACT(YEAR FROM tgl_produksi) AS tahun,
  EXTRACT(MONTH FROM tgl_produksi) AS bulan,
  EXTRACT(DAY FROM tgl_produksi) AS hari
FROM barang;

-- Number Function

SELECT ABS(-15);          -- Hasil: 15

SELECT ROUND(123.456, 2); -- Hasil: 123.46

SELECT POWER(2, 3);       -- Hasil: 8

SELECT SQRT(25);          -- Hasil: 5

SELECT MOD(17, 5);        -- Hasil: 2

-- Aggregate Function 

SELECT MIN(hargajual)  AS harga_minimum   -- Nilai terkecil dari kolom
FROM barang;

SELECT MAX(hargajual)  AS harga_maksimum  -- Nilai terbesar dari kolom
FROM barang;

SELECT SUM(hargajual)  AS total_harga     -- Jumlah total nilai kolom
FROM barang;

SELECT AVG(hargajual)  AS rata_harga      -- Rata-rata dari kolom
FROM barang;

SELECT COUNT(*)         AS jumlah_data    -- Jumlah baris (record)
FROM barang;

-- Join
-- Membuat tabel mahasiswa
CREATE TABLE mahasiswa (
    id_mhs INT PRIMARY KEY,
    nama VARCHAR(50) NOT NULL
);

-- Membuat tabel nilai
CREATE TABLE nilai (
    id_mhs INT,
    nilai INT
);

INSERT INTO mahasiswa (id_mhs, nama) VALUES
(1, 'Andi'),
(2, 'Budi'),
(3, 'Citra');

INSERT INTO nilai (id_mhs, nilai) VALUES
(2, 90),
(3, 80),
(4, 70);


-- Inner Join
SELECT * FROM mahasiswa m
INNER JOIN nilai n ON m.id_mhs = n.id_mhs;

-- Right Join
SELECT * FROM mahasiswa m
RIGHT JOIN nilai n ON m.id_mhs = n.id_mhs;
-- Left Join
SELECT * FROM mahasiswa m
LEFT JOIN nilai n ON m.id_mhs = n.id_mhs;
-- Full Outer Join
SELECT * FROM mahasiswa m
RIGHT JOIN nilai n ON m.id_mhs = n.id_mhs
UNION
SELECT * FROM mahasiswa m
LEFT JOIN nilai n ON m.id_mhs = n.id_mhs;
-- Cross Join
SELECT * FROM mahasiswa m
CROSS JOIN nilai;
-- Self Join
CREATE TABLE karyawan
(
	id_karyawan INT,
	nama VARCHAR(50),
	id_manager int
);
INSERT INTO karyawan (id_karyawan, nama, id_manager) VALUES
(1, 'Andi', NULL),
(2, 'Budi', 1),
(3, 'Citra', 1),
(4, 'Toni', 2);

SELECT k1.nama AS karyawan, k2.nama AS manager 
FROM karyawan k1 
JOIN karyawan k2 ON k1.id_manager = k2.id_karyawan;


-- sub query

CREATE TABLE departemen (
    id_dept INT PRIMARY KEY,
    nama_dept VARCHAR(50) NOT NULL,
    lokasi VARCHAR(50)
);

-- Buat tabel pegawai
CREATE TABLE pegawai (
    id_karyawan INT PRIMARY KEY,
    nama VARCHAR(50) NOT NULL,
    gaji DECIMAL(10,2),
    id_dept INT,
    FOREIGN KEY (id_dept) REFERENCES departemen(id_dept)
);

INSERT INTO departemen (id_dept, nama_dept, lokasi) VALUES
(1, 'IT', 'Jakarta'),
(2, 'HRD', 'Bandung'),
(3, 'Keuangan', 'Surabaya'),
(4, 'Marketing', 'Jakarta');

-- Isi tabel karyawan
INSERT INTO pegawai (id_karyawan, nama, gaji, id_dept) VALUES
(101, 'Andi', 8000000, 1),
(102, 'Budi', 5000000, 2),
(103, 'Citra', 7500000, 1),
(104, 'Dewi', 6000000, 3),
(105, 'Eka', 5500000, 4),
(106, 'Fajar', 9000000, 1);

SELECT nama, gaji
FROM pegawai
WHERE gaji > (SELECT AVG(gaji) FROM pegawai);

SELECT nama
FROM pegawai
WHERE id_dept IN (
  SELECT id_dept
  FROM departemen
  WHERE lokasi = 'Jakarta'
);

SELECT nama
FROM pegawai
WHERE id_dept IN (
  SELECT id_dept
  FROM departemen
  WHERE lokasi = 'Jakarta'
);

SELECT nama_dept, rata_gaji
FROM (
  SELECT d.nama_dept, AVG(k.gaji) AS rata_gaji
  FROM pegawai k
  JOIN departemen d ON k.id_dept = d.id_dept
  GROUP BY d.nama_dept
) AS hasil
WHERE rata_gaji > 6000000;

SELECT 
  nama, 
  gaji, 
  (SELECT AVG(gaji) FROM pegawai) AS rata_semua
FROM pegawai;

