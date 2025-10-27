-- Departemen / Prodi
CREATE TABLE departments (
dept_id INT PRIMARY KEY, dept_name VARCHAR(100)
);-- Mahasiswa
CREATE TABLE students (
student_id INT PRIMARY KEY, student_name VARCHAR(100), entry_year INT, dept_id INT, FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);-- Dosen
CREATE TABLE lecturers (
lect_id INT PRIMARY KEY, lect_name VARCHAR(100), dept_id INT, FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);-- Mata kuliah
CREATE TABLE courses (
course_id INT PRIMARY KEY, course_code VARCHAR(20) UNIQUE, course_title VARCHAR(150), credits INT, dept_id INT, FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);-- Kelas (penyelenggaraan MK per semester & dosen)
CREATE TABLE classes (
class_id INT PRIMARY KEY, course_id INT, lect_id INT, semester VARCHAR(10), -- misal: '2025-1'
FOREIGN KEY (course_id) REFERENCES courses(course_id), FOREIGN KEY (lect_id) REFERENCES lecturers(lect_id)
);-- Ruang
CREATE TABLE rooms (
room_id INT PRIMARY KEY, room_name VARCHAR(50), capacity INT
);-- Jadwal kelas di ruang
CREATE TABLE schedules (
schedule_id INT PRIMARY KEY, class_id INT, room_id INT, day_of_week VARCHAR(10), -- Mon..Sun (silakan sesuaikan)
start_time TIME, end_time TIME, FOREIGN KEY (class_id) REFERENCES classes(class_id), FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);-- KRS (relasi many-to-many mhs <-> kelas)
CREATE TABLE enrollments (
student_id INT,
class_id INT, grade VARCHAR(2), -- contoh: 'A','B','C', NULL bila belum nilai
PRIMARY KEY (student_id, class_id), FOREIGN KEY (student_id) REFERENCES students(student_id), FOREIGN KEY (class_id) REFERENCES classes(class_id)
);-- Prasyarat MK (self-join pada courses)
CREATE TABLE prerequisites (
course_id INT, prereq_id INT, PRIMARY KEY (course_id, prereq_id), FOREIGN KEY (course_id) REFERENCES courses(course_id), FOREIGN KEY (prereq_id) REFERENCES courses(course_id)
);-- Hierarki dosen (self-join lecturers: atasan/pembina)
CREATE TABLE lecturer_supervisions (
lect_id INT, supervisor_id INT, PRIMARY KEY (lect_id, supervisor_id), FOREIGN KEY (lect_id) REFERENCES lecturers(lect_id), FOREIGN KEY (supervisor_id) REFERENCES lecturers(lect_id)
);
--Contoh DML
INSERT INTO departments VALUES
(10,'Sistem Informasi Kelautan'), (20,'Ilmu Komputer'), (30,'Biologi Kelautan');
INSERT INTO students VALUES
(2103118,'Roni Antonius Sinabutar',2021,10), (2103120,'Salsa Aurelia',2021,10), (2204101,'Rakhil Syakira Yusuf',2022,10), (2205205,'Adit Pratama',2022,20), (2306102,'Nadia Putri',2023,20), (2307107,'Bima Mahesa',2023,30);
INSERT INTO lecturers VALUES
(501,'Willdan',10), (502,'Supriadi',10), (503,'Ayang',20), (504,'Alam',30), (505,'Luthfi',10);
INSERT INTO courses VALUES
(1001,'KL202','Algoritma & Pemrograman',3,10), (1002,'KL218','Sistem Basis Data',3,10), (1003,'CS101','Pengantar Ilmu Komputer',2,20), (1004,'CS205','Basis Data Lanjut',3,20),
(1005,'MB110','Biologi Laut Dasar',2,30), (1006,'KL305','SIG Kelautan',3,10);
INSERT INTO classes VALUES
(9001,1002,501,'2025-1'), -- SBD oleh Willdan
(9002,1001,502,'2025-1'), -- Algo oleh Supriadi
(9003,1003,503,'2025-1'), -- Pengantar IK oleh Ayang
(9004,1005,504,'2025-1'), -- Biologi Laut Dasar oleh Alam
(9005,1004,503,'2025-1'), -- Basis Data Lanjut oleh Ayang
(9006,1006,505,'2025-1'); -- SIG Kelautan oleh Luthfi
INSERT INTO rooms VALUES
(1,'Lab Big Data',30), (2,'Ruang Kuliah 201',40), (3,'Lab Komputasi 1',25), (4,'Aula 3',100);
INSERT INTO schedules VALUES
(7001,9001,3,'Monday','08:00','10:30'), (7002,9002,2,'Tuesday','10:00','12:00'), (7003,9003,2,'Wednesday','08:00','10:00'), (7004,9004,4,'Thursday','13:00','15:00'), (7005,9005,3,'Friday','09:00','11:30'), (7006,9006,1,'Monday','13:00','15:30');
INSERT INTO enrollments VALUES
(2103118,9001,'A'), (2103118,9002,'B'), (2103120,9001,'B'), (2103120,9006,'A'), (2204101,9001,NULL), (2204101,9005,NULL), (2205205,9003,'A'), (2306102,9003,'B'), (2306102,9005,NULL), (2307107,9004,'A');
INSERT INTO prerequisites VALUES
(1004,1002), -- Basis Data Lanjut mensyaratkan Sistem Basis Data
(1006,1001); -- SIG Kelautan mensyaratkan Algoritma & Pemrograman
INSERT INTO lecturer_supervisions VALUES
(501,505), -- Willdan dibina oleh Luthfi
(502,501), -- Supriadi dibina oleh Willdan
(503,501), -- Ayang dibina oleh Willdan
(504,505); -- Alam dibina oleh Luthfi


/*JAWAN SOAL JOIN QUERY 1-25 TUGAS LATIHAN DARI PAK WILDAN
 Soal 1: Menampilkan nama mahasiswa dan nama departemennya.
 1. students (untuk student_name)
 2. departments (untuk dept_name)
 Kunci penghubungnya adalah 'dept_id'.
*/
SELECT
    s.student_name,  -- Ambil kolom 'student_name' dari tabel students
    d.dept_name      -- Ambil kolom 'dept_name' dari tabel departments
FROM
    students s       -- Mulai dari tabel 'students', kita beri alias (nama panggilan) 's'
INNER JOIN
    departments d    -- Gabungkan dengan tabel 'departments', kita beri alias 'd'
    ON s.dept_id = d.dept_id; -- Syarat gabungnya: kolom 'dept_id' di 's' harus sama dengan 'dept_id' di 'd'


    /*
  Soal 2: Menampilkan daftar kelas, nama mata kuliah, dan nama dosen pengajarnya.
  Tabel yang dibutuhkan:
  1. classes (sebagai tabel pusat, punya course_id dan lect_id)
  2. courses (untuk mengambil course_title)
  3. lecturers (untuk mengambil lect_name)
  
  Kunci penghubung:
  - classes.course_id = courses.course_id
  - classes.lect_id = lecturers.lect_id
  
  Jenis JOIN: INNER JOIN (karena kelas pasti punya mata kuliah dan dosen).
*/
SELECT
    c.class_id,       -- Ambil kolom 'class_id' dari tabel classes
    co.course_title,  -- Ambil kolom 'course_title' dari tabel courses
    l.lect_name       -- Ambil kolom 'lect_name' dari tabel lecturers
FROM
    classes c         -- Mulai dari tabel 'classes', beri alias 'c'
INNER JOIN
    courses co        -- Gabungkan dengan tabel 'courses', beri alias 'co'
    ON c.course_id = co.course_id -- Syarat gabung: 'course_id' di 'c' = 'course_id' di 'co'
INNER JOIN
    lecturers l       -- Gabungkan LAGI dengan tabel 'lecturers', beri alias 'l'
    ON c.lect_id = l.lect_id; -- Syarat gabung: 'lect_id' di 'c' = 'lect_id' di 'l'

    /*
  Soal 3: Menampilkan mahasiswa yang mengambil mata kuliah 'Sistem Basis Data' (course_id 1002).
  Tabel yang dibutuhkan:
  1. students (untuk mengambil student_name)
  2. enrollments (tabel "KRS" yang menghubungkan mahasiswa dan kelas)
  3. classes (untuk mencari kelas yang course_id-nya 1002)
  
  Kunci penghubung:
  - students.student_id = enrollments.student_id
  - enrollments.class_id = classes.class_id
  
  Jenis JOIN: INNER JOIN (kita hanya mau data yang saling terhubung).
*/
SELECT
    s.student_name,  -- Ambil kolom 'student_name' dari tabel students
    s.student_id     -- Ambil 'student_id' juga (opsional, untuk cek)
FROM
    students s       -- Mulai dari tabel 'students', beri alias 's'
INNER JOIN
    enrollments e    -- Gabungkan dengan tabel 'enrollments' (KRS), beri alias 'e'
    ON s.student_id = e.student_id -- Syarat gabung: 'student_id' di 's' = 'student_id' di 'e'
INNER JOIN
    classes c        -- Gabungkan LAGI dengan tabel 'classes', beri alias 'c'
    ON e.class_id = c.class_id   -- Syarat gabung: 'class_id' di 'e' = 'class_id' di 'c'
WHERE
    c.course_id = 1002; -- Beri filter (syarat) DI MANA 'course_id' di 'c' adalah 1002

    /*
  Soal 3: Menampilkan mahasiswa yang mengambil mata kuliah 'Sistem Basis Data' (course_id 1002).
  Tabel yang dibutuhkan:
  1. students (untuk mengambil student_name)
  2. enrollments (tabel "KRS" yang menghubungkan mahasiswa dan kelas)
  3. classes (untuk mencari kelas yang course_id-nya 1002)
  
  Kunci penghubung:
  - students.student_id = enrollments.student_id
  - enrollments.class_id = classes.class_id
  
  Jenis JOIN: INNER JOIN (kita hanya mau data yang saling terhubung).
*/
SELECT
    s.student_name,  -- Ambil kolom 'student_name' dari tabel students
    s.student_id     -- Ambil 'student_id' juga (opsional, untuk cek)
FROM
    students s       -- Mulai dari tabel 'students', beri alias 's'
INNER JOIN
    enrollments e    -- Gabungkan dengan tabel 'enrollments' (KRS), beri alias 'e'
    ON s.student_id = e.student_id -- Syarat gabung: 'student_id' di 's' = 'student_id' di 'e'
INNER JOIN
    classes c        -- Gabungkan LAGI dengan tabel 'classes', beri alias 'c'
    ON e.class_id = c.class_id   -- Syarat gabung: 'class_id' di 'e' = 'class_id' di 'c'
WHERE
    c.course_id = 1002; -- Beri filter (syarat) DI MANA 'course_id' di 'c' adalah 1002

    /*
  Soal 4: Menampilkan jadwal lengkap (nama MK, hari, jam, ruang).
  Tabel yang dibutuhkan:
  1. courses (untuk course_title)
  2. classes (penghubung antara MK dan jadwal)
  3. schedules (untuk hari, jam, dan room_id)
  4. rooms (untuk room_name)
  
  Kunci penghubung:
  - courses.course_id = classes.course_id
  - classes.class_id = schedules.class_id
  - schedules.room_id = rooms.room_id
  
  Jenis JOIN: INNER JOIN (kita hanya mau jadwal dari kelas yang benar-benar ada).
*/
SELECT
    co.course_title,  -- Ambil nama mata kuliah dari tabel courses
    s.day_of_week,    -- Ambil hari dari tabel schedules
    s.start_time,     -- Ambil jam mulai dari tabel schedules
    s.end_time,       -- Ambil jam selesai dari tabel schedules
    r.room_name       -- Ambil nama ruang dari tabel rooms
FROM
    courses co        -- Mulai dari tabel 'courses', beri alias 'co'
INNER JOIN
    classes c         -- Gabungkan dengan tabel 'classes', beri alias 'c'
    ON co.course_id = c.course_id -- Syarat gabung: 'course_id' di 'co' = 'course_id' di 'c'
INNER JOIN
    schedules s       -- Gabungkan LAGI dengan tabel 'schedules', beri alias 's'
    ON c.class_id = s.class_id   -- Syarat gabung: 'class_id' di 'c' = 'class_id' di 's'
INNER JOIN
    rooms r           -- Gabungkan LAGI dengan tabel 'rooms', beri alias 'r'
    ON s.room_id = r.room_id;     -- Syarat gabung: 'room_id' di 's' = 'room_id' di 'r'

    /*
  Soal 5: Menghitung jumlah mahasiswa per departemen di semester '2025-1'.
  Tabel yang dibutuhkan:
  1. departments (untuk dept_name)
  2. students (untuk menghubungkan dept ke mahasiswa)
  3. enrollments (untuk menghubungkan mahasiswa ke kelas)
  4. classes (untuk filter semester '2025-1')
  
  Kunci penghubung:
  - departments.dept_id = students.dept_id
  - students.student_id = enrollments.student_id
  - enrollments.class_id = classes.class_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    d.dept_name, -- Ambil nama departemen
    COUNT(DISTINCT s.student_id) AS jumlah_mahasiswa -- Hitung jumlah mahasiswa YANG UNIK (DISTINCT)
FROM
    departments d -- Mulai dari tabel 'departments', beri alias 'd'
INNER JOIN
    students s    -- Gabungkan dengan tabel 'students', beri alias 's'
    ON d.dept_id = s.dept_id -- Syarat gabung: 'dept_id' di 'd' = 'dept_id' di 's'
INNER JOIN
    enrollments e -- Gabungkan dengan tabel 'enrollments', beri alias 'e'
    ON s.student_id = e.student_id -- Syarat gabung: 'student_id' di 's' = 'student_id' di 'e'
INNER JOIN
    classes c     -- Gabungkan dengan tabel 'classes', beri alias 'c'
    ON e.class_id = c.class_id -- Syarat gabung: 'class_id' di 'e' = 'class_id' di 'c'
WHERE
    c.semester = '2025-1' -- Filter hanya untuk semester '2025-1'
GROUP BY
    d.dept_name; -- Kelompokkan hasilnya berdasarkan nama departemen

    /*
  Soal 6: Menampilkan kelas dimana departemen dosen SAMA DENGAN departemen mata kuliah.
  Tabel yang dibutuhkan:
  1. classes (sebagai tabel pusat)
  2. courses (untuk dapat 'dept_id' mata kuliah)
  3. lecturers (untuk dapat 'dept_id' dosen)
  4. departments (opsional, untuk menampilkan nama departemen)
  
  Kunci penghubung:
  - classes.course_id = courses.course_id
  - classes.lect_id = lecturers.lect_id
  - Syarat filter: courses.dept_id = lecturers.dept_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    c.class_id,       -- Ambil ID kelas
    co.course_title,  -- Ambil nama mata kuliah
    l.lect_name,      -- Ambil nama dosen
    d.dept_name AS departemen_bersama -- Ambil nama departemen gabungan mereka
FROM
    classes c         -- Mulai dari tabel 'classes', beri alias 'c'
INNER JOIN
    courses co        -- Gabungkan dengan 'courses', beri alias 'co'
    ON c.course_id = co.course_id -- Syarat gabung: 'course_id'
INNER JOIN
    lecturers l       -- Gabungkan dengan 'lecturers', beri alias 'l'
    ON c.lect_id = l.lect_id -- Syarat gabung: 'lect_id'
INNER JOIN
    departments d     -- Gabungkan dengan 'departments', beri alias 'd'
    ON l.dept_id = d.dept_id -- Syarat gabung: 'dept_id' (bisa pakai l.dept_id atau co.dept_id)
WHERE
    l.dept_id = co.dept_id; -- Syarat UTAMA: 'dept_id' dosen HARUS SAMA DENGAN 'dept_id' MK

    /*
  Soal 7: Menampilkan mahasiswa dari dept 10 yang mengambil MK dari dept BUKAN 10.
  Tabel yang dibutuhkan:
  1. students (untuk filter mhs dept 10 dan ambil nama)
  2. enrollments (penghubung mhs ke kelas)
  3. classes (penghubung kelas ke MK)
  4. courses (untuk cek 'dept_id' mata kuliah)
  5. departments (opsional, untuk menampilkan nama departemen MK)

  Kunci penghubung:
  - students.student_id = enrollments.student_id
  - enrollments.class_id = classes.class_id
  - classes.course_id = courses.course_id
  - courses.dept_id = departments.dept_id
  - Syarat filter: students.dept_id = 10 DAN courses.dept_id != 10
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    s.student_name,  -- Ambil nama mahasiswa
    co.course_title, -- Ambil nama mata kuliah yang diambil
    d_course.dept_name AS departemen_matkul -- Ambil nama departemen dari MK tsb
FROM
    students s       -- Mulai dari tabel 'students', beri alias 's'
INNER JOIN
    enrollments e ON s.student_id = e.student_id -- Gabung ke 'enrollments' (alias 'e')
INNER JOIN
    classes c ON e.class_id = c.class_id       -- Gabung ke 'classes' (alias 'c')
INNER JOIN
    courses co ON c.course_id = co.course_id     -- Gabung ke 'courses' (alias 'co')
INNER JOIN
    -- Gabung ke 'departments' untuk dapat nama dept MK, beri alias 'd_course'
    departments d_course ON co.dept_id = d_course.dept_id
WHERE
    s.dept_id = 10      -- Syarat 1: Mahasiswa HARUS dari dept 10
    AND co.dept_id != 10; -- Syarat 2: DAN departemen MK-nya BUKAN 10

    /*
  Soal 8: Menampilkan pasangan Mata Kuliah dan Prasyaratnya.
  Tabel yang dibutuhkan:
  1. prerequisites (sebagai tabel 'jembatan' yang berisi ID)
  2. courses (dijoin 2x, sekali untuk MK utama, sekali untuk MK prasyarat)
  
  Kunci penghubung:
  - prerequisites.course_id = courses(1).course_id
  - prerequisites.prereq_id = courses(2).course_id
  
  Jenis JOIN: INNER JOIN dan SELF JOIN (tekniknya).
  Kita join tabel 'courses' ke dirinya sendiri melalui tabel 'prerequisites'.
*/
SELECT
    mk_utama.course_title AS mata_kuliah, -- Ambil nama MK dari alias 'mk_utama'
    mk_prasyarat.course_title AS prasyarat  -- Ambil nama MK dari alias 'mk_prasyarat'
FROM
    prerequisites p -- Mulai dari tabel 'prerequisites', beri alias 'p'
INNER JOIN
    -- Gabungkan ke 'courses' untuk dapat nama MK utamanya
    courses mk_utama
    ON p.course_id = mk_utama.course_id
INNER JOIN
    -- Gabungkan ke 'courses' LAGI untuk dapat nama MK prasyaratnya
    courses mk_prasyarat
    ON p.prereq_id = mk_prasyarat.course_id;

    /*
  Soal 9: Menampilkan pasangan Dosen dan Dosen Pembinanya.
  Tabel yang dibutuhkan:
  1. lecturers (dijoin 2x, sekali sebagai Dosen, sekali sebagai Pembina)
  2. lecturer_supervisions (sebagai tabel 'jembatan')
  
  Kunci penghubung:
  - lecturer_supervisions.lect_id = lecturers(1).lect_id
  - lecturer_supervisions.supervisor_id = lecturers(2).lect_id
  
  Jenis JOIN: LEFT JOIN dan SELF JOIN (tekniknya).
  Kita pakai LEFT JOIN agar dosen yang TIDAK PUNYA pembina (jika ada) tetap tampil.
*/
SELECT
    dosen.lect_name AS nama_dosen,    -- Ambil nama dari alias 'dosen'
    pembina.lect_name AS nama_pembina -- Ambil nama dari alias 'pembina'
FROM
    -- Mulai dari 'lecturers' sebagai tabel 'dosen' (kiri)
    lecturers dosen
LEFT JOIN
    -- Gabungkan ke tabel 'jembatan'
    lecturer_supervisions ls
    ON dosen.lect_id = ls.lect_id
LEFT JOIN
    -- Gabungkan ke 'lecturers' LAGI sebagai tabel 'pembina' (kanan)
    lecturers pembina
    ON ls.supervisor_id = pembina.lect_id;

    /*
  Soal 10: Menampilkan kelas yang punya nilai 'NULL' di tabel enrollments.
  Tabel yang dibutuhkan:
  1. enrollments (untuk filter 'grade IS NULL')
  2. classes (untuk mengambil info kelas)
  3. courses (opsional, untuk menampilkan nama MK)
  
  Kunci penghubung:
  - enrollments.class_id = classes.class_id
  - classes.course_id = courses.course_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT DISTINCT
    c.class_id,       -- Ambil ID kelas. 'DISTINCT' agar ID kelas tidak berulang
    co.course_title   -- Ambil nama mata kuliah
FROM
    enrollments e     -- Mulai dari tabel 'enrollments', beri alias 'e'
INNER JOIN
    classes c         -- Gabungkan dengan 'classes', beri alias 'c'
    ON e.class_id = c.class_id -- Syarat gabung: 'class_id'
INNER JOIN
    courses co        -- Gabungkan dengan 'courses', beri alias 'co'
    ON c.course_id = co.course_id -- Syarat gabung: 'course_id'
WHERE
    e.grade IS NULL;  -- Syarat: DI MANA kolom 'grade' di 'e' ADALAH NULL (kosong)

    /*
  Soal 11 (Alternatif 1): Menggunakan 'NOT IN'
*/
SELECT
    s.student_name -- Ambil nama mahasiswa
FROM
    students s     -- Dari tabel students (alias 's')
WHERE
    -- Syarat 1: Mahasiswa harus dari dept 10
    s.dept_id = 10
    
    -- Syarat 2: DAN student_id-nya TIDAK ADA DI DALAM (...)
    AND s.student_id NOT IN (
    
        -- Ini adalah subquery: Dapatkan SEMUA mhs yang MENGAMBIL MK 1006
        SELECT
            e.student_id
        FROM
            enrollments e
        INNER JOIN
            classes c ON e.class_id = c.class_id
        WHERE
            c.course_id = 1006
    );

    /*
  Soal 12: Menghitung jumlah kelas dan total kapasitas per hari.
  Tabel yang dibutuhkan:
  1. schedules (untuk 'day_of_week' dan 'room_id')
  2. rooms (untuk 'capacity')
  
  Kunci penghubung:
  - schedules.room_id = rooms.room_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    s.day_of_week,     -- Ambil nama hari
    COUNT(s.class_id) AS jumlah_kelas, -- Hitung (COUNT) jumlah kelas di hari itu
    SUM(r.capacity) AS total_kapasitas -- Jumlahkan (SUM) kapasitas ruang di hari itu
FROM
    schedules s        -- Mulai dari tabel 'schedules', beri alias 's'
INNER JOIN
    rooms r            -- Gabungkan dengan tabel 'rooms', beri alias 'r'
    ON s.room_id = r.room_id -- Syarat gabung: 'room_id'
GROUP BY
    s.day_of_week      -- Kelompokkan hasilnya berdasarkan hari
ORDER BY
    -- Urutkan (opsional) agar rapi sesuai urutan hari
    FIELD(s.day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday');

    /*
  Soal 13: Menghitung total SKS per mahasiswa untuk semester '2025-1'.
  Tabel yang dibutuhkan:
  1. students (untuk 'student_name')
  2. enrollments (penghubung mhs ke kelas)
  3. classes (penghubung kelas ke MK dan filter semester)
  4. courses (untuk mengambil data 'credits' atau SKS)
  
  Kunci penghubung:
  - students.student_id = enrollments.student_id
  - enrollments.class_id = classes.class_id
  - classes.course_id = courses.course_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    s.student_name,  -- Ambil nama mahasiswa
    SUM(co.credits) AS total_sks -- Jumlahkan (SUM) kolom 'credits' dari tabel courses
FROM
    students s       -- Mulai dari tabel 'students', beri alias 's'
INNER JOIN
    enrollments e ON s.student_id = e.student_id -- Gabung ke 'enrollments' (alias 'e')
INNER JOIN
    classes c ON e.class_id = c.class_id       -- Gabung ke 'classes' (alias 'c')
INNER JOIN
    courses co ON c.course_id = co.course_id     -- Gabung ke 'courses' (alias 'co')
WHERE
    c.semester = '2025-1' -- Filter hanya untuk semester '2025-1'
GROUP BY
    s.student_id, s.student_name; -- Kelompokkan hasilnya per mahasiswa

    /*
  Soal 14: Mencari kelas dimana departemen MK BEDA dengan departemen Dosen.
  Tabel yang dibutuhkan:
  1. classes (sebagai tabel pusat)
  2. courses (untuk 'dept_id' MK dan nama MK)
  3. lecturers (untuk 'dept_id' Dosen dan nama Dosen)
  4. departments (dijoin 2x, untuk nama dept MK dan nama dept Dosen)

  Kunci penghubung:
  - classes.course_id = courses.course_id
  - classes.lect_id = lecturers.lect_id
  - courses.dept_id = departments(1).dept_id
  - lecturers.dept_id = departments(2).dept_id
  - Syarat filter: courses.dept_id != lecturers.dept_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    c.class_id,
    co.course_title, -- Nama mata kuliah
    d_course.dept_name AS departemen_matkul, -- Nama departemen MK
    l.lect_name,     -- Nama dosen
    d_lect.dept_name AS departemen_dosen   -- Nama departemen Dosen
FROM
    classes c        -- Mulai dari tabel 'classes', beri alias 'c'
INNER JOIN
    courses co ON c.course_id = co.course_id -- Gabung ke 'courses' (alias 'co')
INNER JOIN
    lecturers l ON c.lect_id = l.lect_id   -- Gabung ke 'lecturers' (alias 'l')
INNER JOIN
    -- Gabung ke 'departments' untuk dapat nama dept MK
    departments d_course ON co.dept_id = d_course.dept_id
INNER JOIN
    -- Gabung ke 'departments' LAGI untuk dapat nama dept Dosen
    departments d_lect ON l.dept_id = d_lect.dept_id
WHERE
    co.dept_id != l.dept_id; -- Syarat: DI MANA 'dept_id' MK TIDAK SAMA (!=) 'dept_id' Dosen

    /*
  Soal 15: Menampilkan info kelas, peserta, kapasitas, dan status (PENUH/TERSEDIA).
  Tabel yang dibutuhkan:
  1. classes (sebagai tabel utama)
  2. courses (untuk nama MK)
  3. schedules (untuk dapat 'room_id')
  4. rooms (untuk 'capacity')
  5. Subquery/CTE (untuk menghitung jumlah peserta per kelas dari 'enrollments')
  
  Kunci penghubung:
  - classes.course_id = courses.course_id
  - classes.class_id = schedules.class_id
  - schedules.room_id = rooms.room_id
  - classes.class_id = Subquery.class_id
  
  Jenis JOIN: INNER JOIN dan LEFT JOIN (ke subquery).
*/

-- Gunakan WITH (Common Table Expression) untuk buat tabel virtual 'JumlahPeserta'
WITH JumlahPeserta AS (
    SELECT
        class_id, -- Ambil ID kelas
        COUNT(student_id) AS jumlah_peserta -- Hitung jumlah mahasiswa di kelas itu
    FROM
        enrollments -- Dari tabel KRS
    GROUP BY
        class_id -- Kelompokkan per kelas
)
SELECT
    c.class_id, -- Ambil ID kelas
    co.course_title, -- Ambil nama mata kuliah
    -- COALESCE: Jika 'jumlah_peserta' NULL (karena LEFT JOIN), ganti jadi 0
    COALESCE(jp.jumlah_peserta, 0) AS jumlah_peserta,
    r.capacity AS kapasitas_ruang, -- Ambil kapasitas ruang
    -- CASE adalah IF-THEN-ELSE di SQL
    CASE
        -- JIKA jumlah peserta >= kapasitas
        WHEN COALESCE(jp.jumlah_peserta, 0) >= r.capacity THEN 'PENUH'
        -- JIKA TIDAK (ELSE)
        ELSE 'TERSEDIA'
    END AS status_kelas -- Akhiri CASE dan beri nama kolom 'status_kelas'
FROM
    classes c -- Mulai dari tabel 'classes', beri alias 'c'
INNER JOIN
    courses co ON c.course_id = co.course_id -- Gabung ke 'courses' (alias 'co')
INNER JOIN
    schedules s ON c.class_id = s.class_id   -- Gabung ke 'schedules' (alias 's')
INNER JOIN
    rooms r ON s.room_id = r.room_id         -- Gabung ke 'rooms' (alias 'r')
LEFT JOIN
    -- Gabung ke tabel virtual 'JumlahPeserta' (alias 'jp')
    -- Pakai LEFT JOIN agar kelas yang pesertanya 0 tetap tampil
    JumlahPeserta jp ON c.class_id = jp.class_id;

    /*
  Soal 16: Menampilkan KRS mahasiswa semester '2025-1', diurutkan.
  Tabel yang dibutuhkan:
  1. students (untuk 'student_name')
  2. enrollments (penghubung dan 'grade')
  3. classes (filter semester)
  4. courses (untuk 'course_code' dan 'course_title')
  
  Kunci penghubung:
  - students.student_id = enrollments.student_id
  - enrollments.class_id = classes.class_id
  - classes.course_id = courses.course_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    s.student_name,  -- Ambil nama mahasiswa
    co.course_code,  -- Ambil kode MK
    co.course_title, -- Ambil nama MK
    e.grade          -- Ambil nilai
FROM
    students s       -- Mulai dari tabel 'students', beri alias 's'
INNER JOIN
    enrollments e ON s.student_id = e.student_id -- Gabung ke 'enrollments' (alias 'e')
INNER JOIN
    classes c ON e.class_id = c.class_id       -- Gabung ke 'classes' (alias 'c')
INNER JOIN
    courses co ON c.course_id = co.course_id     -- Gabung ke 'courses' (alias 'co')
WHERE
    c.semester = '2025-1' -- Filter hanya semester '2025-1'
ORDER BY
    s.student_name ASC, -- Urutkan (ORDER BY) pertama berdasarkan nama mhs (A-Z)
    co.course_code ASC; -- Urutkan kedua berdasarkan kode MK (A-Z)

    /*
  Soal 17: Menampilkan MK yang ID-nya ada di kolom 'prereq_id'.
  Tabel yang dibutuhkan:
  1. courses (untuk nama MK)
  2. prerequisites (untuk memfilter MK)
  
  Kunci penghubung:
  - courses.course_id = prerequisites.prereq_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT DISTINCT
    mk.course_title, -- Ambil nama MK (DISTINCT agar tidak duplikat)
    mk.course_code   -- Ambil kode MK
FROM
    courses mk       -- Mulai dari tabel 'courses', beri alias 'mk'
INNER JOIN
    prerequisites p  -- Gabungkan dengan 'prerequisites', beri alias 'p'
    -- Syarat gabung: 'course_id' di 'mk' HARUS SAMA DENGAN 'prereq_id' di 'p'
    ON mk.course_id = p.prereq_id;

    /*
  Soal 18: Menghitung jumlah "anak binaan" per dosen pembina.
  Tabel yang dibutuhkan:
  1. lecturer_supervisions (sebagai tabel utama untuk menghitung)
  2. lecturers (untuk mengambil nama si pembina/supervisor)
  
  Kunci penghubung:
  - lecturer_supervisions.supervisor_id = lecturers.lect_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    pembina.lect_name AS nama_pembina, -- Ambil nama dari alias 'pembina'
    COUNT(ls.lect_id) AS jumlah_dosen_dibina -- Hitung jumlah 'lect_id' (bawahan)
FROM
    lecturer_supervisions ls -- Mulai dari tabel 'jembatan', beri alias 'ls'
INNER JOIN
    lecturers pembina -- Gabungkan dengan 'lecturers', beri alias 'pembina'
    -- Syarat gabung: 'supervisor_id' di 'ls' = 'lect_id' di 'pembina'
    ON ls.supervisor_id = pembina.lect_id
GROUP BY
    ls.supervisor_id, pembina.lect_name; -- Kelompokkan per pembina

    /*
  Soal 19: Menampilkan mhs, MK, dan ruang, khusus hari 'Monday'.
  Tabel yang dibutuhkan:
  1. students (untuk 'student_name')
  2. enrollments (penghubung mhs ke kelas)
  3. classes (penghubung kelas ke MK dan jadwal)
  4. courses (untuk 'course_title')
  5. schedules (untuk filter hari 'Monday' dan dapat 'room_id')
  6. rooms (untuk 'room_name')
  
  Kunci penghubung:
  - (students -> enrollments -> classes -> courses)
  - (classes -> schedules -> rooms)
  
  Jenis JOIN: INNER JOIN.
*/
SELECT
    s.student_name,  -- Ambil nama mahasiswa
    co.course_title, -- Ambil nama mata kuliah
    r.room_name      -- Ambil nama ruang
FROM
    students s       -- Mulai dari 'students' (alias 's')
INNER JOIN
    enrollments e ON s.student_id = e.student_id -- Gabung ke 'enrollments' (alias 'e')
INNER JOIN
    classes c ON e.class_id = c.class_id       -- Gabung ke 'classes' (alias 'c')
INNER JOIN
    courses co ON c.course_id = co.course_id     -- Gabung ke 'courses' (alias 'co')
INNER JOIN
    schedules sch ON c.class_id = sch.class_id   -- Gabung ke 'schedules' (alias 'sch')
INNER JOIN
    rooms r ON sch.room_id = r.room_id         -- Gabung ke 'rooms' (alias 'r')
WHERE
    sch.day_of_week = 'Monday'; -- Filter HANYA untuk hari 'Monday'

    /*
  Soal 20: Menampilkan mhs dan MK dimana dept mhs BEDA dengan dept MK.
  (Ini mirip soal 7, tapi berlaku untuk semua departemen, tidak hanya dept 10)
  Tabel yang dibutuhkan:
  1. students (untuk 'student_name' dan 'dept_id' mhs)
  2. enrollments
  3. classes
  4. courses (untuk 'course_title' dan 'dept_id' MK)
  5. departments (dijoin 2x, untuk nama dept mhs dan nama dept MK)
  
  Kunci penghubung: (Sama seperti soal 14, tapi perbandingan 'students' vs 'courses')
  
  Jenis JOIN: INNER JOIN.
*/
SELECT DISTINCT
    s.student_name,  -- Ambil nama mahasiswa (DISTINCT agar tidak duplikat)
    d_stud.dept_name AS departemen_mahasiswa, -- Nama departemen mhs
    co.course_title, -- Nama mata kuliah
    d_cour.dept_name AS departemen_matkul     -- Nama departemen MK
FROM
    students s       -- Mulai dari 'students' (alias 's')
INNER JOIN
    enrollments e ON s.student_id = e.student_id
INNER JOIN
    classes c ON e.class_id = c.class_id
INNER JOIN
    courses co ON c.course_id = co.course_id
INNER JOIN
    -- Gabung 'departments' untuk dapat nama dept mhs
    departments d_stud ON s.dept_id = d_stud.dept_id
INNER JOIN
    -- Gabung 'departments' LAGI untuk dapat nama dept MK
    departments d_cour ON co.dept_id = d_cour.dept_id
WHERE
    s.dept_id != co.dept_id; -- Syarat: 'dept_id' mhs TIDAK SAMA dengan 'dept_id' MK

    /*
  Soal 21: Tampilkan SEMUA dosen, dan kelas yang diajar.
  Kata kunci "Semua dosen" dan "tetap tampil" = LEFT JOIN.
  Tabel yang dibutuhkan:
  1. lecturers (sebagai tabel KIRI / tabel master)
  2. classes (sebagai tabel KANAN / tabel detail)
  3. courses (opsional, untuk nama MK)
  
  Kunci penghubung:
  - lecturers.lect_id = classes.lect_id
  
  Jenis JOIN: LEFT JOIN.
*/
SELECT
    l.lect_name,     -- Ambil nama dosen
    c.class_id,      -- Ambil ID kelas (akan NULL jika dosen tdk mengajar)
    co.course_title  -- Ambil nama mata kuliah (akan NULL jika dosen tdk mengajar)
FROM
    lecturers l      -- Mulai dari 'lecturers' (alias 'l') - INI TABEL KIRI
LEFT JOIN
    classes c        -- Gabungkan dengan 'classes' (alias 'c') - INI TABEL KANAN
    ON l.lect_id = c.lect_id -- Syarat gabung: 'lect_id'
LEFT JOIN
    -- Lanjutkan LEFT JOIN ke 'courses' (alias 'co')
    -- Jika 'c.course_id' tadi NULL, ini juga akan NULL
    courses co
    ON c.course_id = co.course_id;

    /*
  Soal 22: Tampilkan SEMUA MK, dan kelasnya di sem '2025-1'.
  Kata kunci "Semua mata kuliah" dan "tetap tampil" = LEFT JOIN.
  Tabel yang dibutuhkan:
  1. courses (sebagai tabel KIRI / tabel master)
  2. classes (sebagai tabel KANAN / tabel detail)
  
  Kunci penghubung:
  - courses.course_id = classes.course_id
  - PENTING: Filter semester '2025-1' harus di dalam 'ON', BUKAN 'WHERE'.
  
  Jenis JOIN: LEFT JOIN.
*/
SELECT
    co.course_title, -- Ambil nama mata kuliah
    c.class_id,      -- Ambil ID kelas (akan NULL jika tdk ada kelasnya)
    c.semester       -- Ambil semester (akan NULL jika tdk ada kelasnya)
FROM
    courses co       -- Mulai dari 'courses' (alias 'co') - INI TABEL KIRI
LEFT JOIN
    classes c        -- Gabungkan dengan 'classes' (alias 'c') - INI TABEL KANAN
    -- Syarat gabung ada 2:
    ON co.course_id = c.course_id -- 1. 'course_id' harus cocok
    -- 2. DAN semester di 'c' harus '2025-1'
    -- Filter semester DITARUH DI SINI (di dalam ON) agar
    -- LEFT JOIN tetap menampilkan MK yang tidak punya kelas sama sekali.
    AND c.semester = '2025-1';

    /*
  Soal 23: Tampilkan SEMUA MK, dan prasyaratnya.
  Kata kunci "termasuk yang tidak punya" = LEFT JOIN.
  Ini adalah gabungan Soal 8 (SELF JOIN) dan Soal 21 (LEFT JOIN).
  Tabel yang dibutuhkan:
  1. courses (sebagai tabel KIRI, 'mk_utama')
  2. prerequisites (tabel 'jembatan')
  3. courses (sebagai tabel KANAN, 'mk_prasyarat')
  
  Kunci penghubung:
  - courses(1).course_id = prerequisites.course_id
  - prerequisites.prereq_id = courses(2).course_id
  
  Jenis JOIN: LEFT JOIN (dua kali) dan SELF JOIN (tekniknya).
*/
SELECT
    mk_utama.course_title AS mata_kuliah, -- Nama MK dari tabel kiri
    mk_prasyarat.course_title AS prasyarat  -- Nama prasyarat (akan NULL jika tdk ada)
FROM
    -- Mulai dari SEMUA 'courses' sebagai 'mk_utama' (TABEL KIRI)
    courses mk_utama
LEFT JOIN
    -- Gabungkan ke 'jembatan' 'prerequisites' (alias 'p')
    prerequisites p
    ON mk_utama.course_id = p.course_id
LEFT JOIN
    -- Gabungkan ke 'courses' LAGI sebagai 'mk_prasyarat'
    -- Jika 'p' tadi NULL, 'p.prereq_id' juga NULL, dan join ini akan NULL
    courses mk_prasyarat
    ON p.prereq_id = mk_prasyarat.course_id;

    /*
  Soal 24: Mahasiswa yang mengambil kelas dari dosen yang juga seorang PEMBINA.
  Asumsi: "Dosen Pembina" adalah dosen yang 'lect_id'-nya muncul di kolom 'supervisor_id'.
  Tabel yang dibutuhkan:
  1. students (untuk 'student_name')
  2. enrollments
  3. classes
  4. lecturers (untuk 'lect_id' dosen pengajar)
  5. lecturer_supervisions (untuk mem-FILTER apakah dosen tsb pembina)
  
  Kunci penghubung:
  - (students -> enrollments -> classes -> lecturers)
  - lecturers.lect_id = lecturer_supervisions.supervisor_id
  
  Jenis JOIN: INNER JOIN.
*/
SELECT DISTINCT
    s.student_name,  -- Ambil nama mahasiswa (DISTINCT agar tidak duplikat)
    l.lect_name AS nama_dosen_pengajar -- Ambil nama dosen pengajar
FROM
    students s       -- Mulai dari 'students' (alias 's')
INNER JOIN
    enrollments e ON s.student_id = e.student_id -- Gabung ke 'enrollments'
INNER JOIN
    classes c ON e.class_id = c.class_id       -- Gabung ke 'classes'
INNER JOIN
    lecturers l ON c.lect_id = l.lect_id       -- Gabung ke 'lecturers' (dosen pengajar)
INNER JOIN
    -- Gabung ke 'lecturer_supervisions' (alias 'ls')
    -- Ini berfungsi sebagai FILTER
    lecturer_supervisions ls
    -- Syarat: 'lect_id' dosen pengajar HARUS SAMA DENGAN 'supervisor_id'
    ON l.lect_id = ls.supervisor_id;

    /*
  Soal 25: Mencari 2 kelas berbeda yang bentrok (ruang, hari, dan jam tumpang tindih).
  Tabel yang dibutuhkan:
  1. schedules (dijoin ke dirinya sendiri, 's1' dan 's2')
  2. rooms (opsional, untuk nama ruang)
  3. classes & courses (opsional, untuk nama MK)
  
  Kunci penghubung:
  - s1.room_id = s2.room_id (Ruang sama)
  - s1.day_of_week = s2.day_of_week (Hari sama)
  - s1.start_time < s2.end_time AND s1.end_time > s2.start_time (Logika tumpang tindih)
  - s1.schedule_id < s2.schedule_id (Mencegah duplikat A-B, B-A dan A-A)
  
  Jenis JOIN: INNER JOIN dan SELF JOIN (tekniknya).
*/
SELECT
    -- Info kelas 1
    c1.course_title AS kelas_1,
    s1.day_of_week,
    s1.start_time AS mulai_1,
    s1.end_time AS selesai_1,
    -- Info kelas 2 (yang bentrok)
    c2.course_title AS kelas_2,
    s2.start_time AS mulai_2,
    s2.end_time AS selesai_2,
    -- Info ruang
    r.room_name
FROM
    schedules s1 -- Mulai dari 'schedules', beri alias 's1'
INNER JOIN
    -- Gabungkan 'schedules' ke dirinya sendiri, beri alias 's2'
    schedules s2
    -- Syarat 1: Ruang harus sama
    ON s1.room_id = s2.room_id
    -- Syarat 2: Hari harus sama
    AND s1.day_of_week = s2.day_of_week
    -- Syarat 3: Logika tumpang tindih (overlap)
    -- Waktu mulai 's1' LEBIH AWAL dari waktu selesai 's2'
    AND s1.start_time < s2.end_time
    -- DAN Waktu selesai 's1' LEBIH AKHIR dari waktu mulai 's2'
    AND s1.end_time > s2.start_time
    -- Syarat 4: Mencegah perbandingan ganda (A-B dan B-A) dan diri sendiri (A-A)
    AND s1.schedule_id < s2.schedule_id
-- Join tambahan di bawah ini hanya untuk menampilkan NAMA agar mudah dibaca
INNER JOIN
    rooms r ON s1.room_id = r.room_id
INNER JOIN
    classes cl1 ON s1.class_id = cl1.class_id
INNER JOIN
    courses c1 ON cl1.course_id = c1.course_id
INNER JOIN
    classes cl2 ON s2.class_id = cl2.class_id
INNER JOIN
    courses c2 ON cl2.course_id = c2.course_id;