-- Core table for all schools
CREATE TABLE schools (
    school_id TEXT PRIMARY KEY,
    school_name TEXT NOT NULL,
    school_type TEXT,               -- e.g., SK, SMK, SJK(C), Private Pri, International, KV, SR SABK
    ppd TEXT,                       -- PPD = District Education Office (e.g., SIBU, SERIAN, KUCHING)
    address TEXT,
    latitude REAL,
    longitude REAL
);

-- Mapping of school_id to event/operational location code
-- Codes: 'LB' (Lokasi Biasa), 'P1', 'P2', 'P3' (event phases/clusters), 'B' (Bandar/urban or special)
CREATE TABLE school_location_codes (
    school_id TEXT NOT NULL,
    location_code TEXT NOT NULL,
    FOREIGN KEY (school_id) REFERENCES schools(school_id)
);

-- STEM event participation records (from 2024 event schedule)
CREATE TABLE stem_events (
    school_id TEXT NOT NULL,
    event_date DATE,
    day_of_week TEXT,
    phase TEXT,                     -- Often NULL in source
    num_students INTEGER,
    num_teachers INTEGER,
    year INTEGER,
    FOREIGN KEY (school_id) REFERENCES schools(school_id)
);

-- Accepted STEM project submissions (from SRDC Brightsparx list)
CREATE TABLE stem_projects (
    internal_code TEXT PRIMARY KEY,
    school_id TEXT NOT NULL,
    team_name TEXT,
    project_brief TEXT,
    category TEXT,                  -- e.g., Chemistry
    status TEXT,                    -- Usually empty in source
    year INTEGER,
    FOREIGN KEY (school_id) REFERENCES schools(school_id)
);

-- PPD-level school type statistics (from breakdown sheets)
CREATE TABLE ppd_school_stats (
    ppd_name TEXT PRIMARY KEY,
    total_schools INTEGER,
    number_of_smk_in_the_ppd INTEGER,
    number_of_smka INTEGER,
    number_of_smt INTEGER,
    number_of_sm_sabk INTEGER,
    number_of_sk_in_the_ppd INTEGER,
    number_of_sjk_c_in_the_ppd INTEGER,
    number_of_sk_khas_in_the_ppd INTEGER,
    number_of_sr_sabk_in_the_ppd INTEGER,
    number_of_kt6_in_the_ppd INTEGER,
    number_of_kv_in_the_ppd INTEGER,
    number_of_model_khas_in_the_ppd INTEGER,
    number_of_sbp_in_the_ppd INTEGER,
    number_of_seni_in_the_ppd INTEGER,
    international INTEGER,
    private_pri INTEGER,
    private_sec INTEGER,
    ind_chinese INTEGER
);

INSERT INTO schools (school_id, school_name, school_type, ppd, address, latitude, longitude) VALUES
('YBB4334', 'SEKOLAH KEBANGSAAN LONG JEEH', 'SK', 'BARAM', 'Marudi, Sarawak', 2.9650912239116067, 114.92551219548444),
('YEA3104', 'SEKOLAH MENENGAH KEBANGSAAN LANANG', 'SMK', 'SIBU', 'Jalan Lanang, Sibu, Sarawak', 2.312345, 111.823456),
('YCC3105', 'SEKOLAH JENIS KEBANGSAAN (CINA) CHUNG HUA', 'SJK(C)', 'SIBU', 'Jalan Tun Abang Haji Openg, Sibu', 2.298765, 111.834567),
('YPS0012', 'Woodlands International School', 'International', 'SIBU', 'Jln Teku, 96000 Sibu, Sarawak', 2.3430991575964937, 111.8423695380707),
('YHA1201', 'KOLEJ VOKASIONAL KUCHING', 'KV', 'KUCHING', 'Jalan College, Batu Lintang, 93200 Kuching, Sarawak', 1.5340756748276887, 110.34666689815292),
('YBB1205', 'SEKOLAH KEBANGSAAN PENDIDIKAN KHAS KUCHING', 'SK KHAS', 'KUCHING', 'Taman Liong Seng, 93200 Kuching, Sarawak', 1.5323517152643091, 110.34696489894668),
('YCA1303', 'SEKOLAH KEBANGSAAN MADRASAH DATUK HJ. ABDUL KADIR HASAN', 'SR SABK', 'KUCHING', 'Jalan Sultan Tengah, Petra Jaya, 93050 Kuching, Sarawak', 1.617270447213794, 110.34086393259292);

INSERT INTO school_location_codes (school_id, location_code) VALUES
('YBB4313', 'P3'),
('YEA4307', 'P3'),
('YBB3403', 'P2'),
('YBB3404', 'LB'),
('YBB3414', 'P1'),
('YPS0012', 'B'),
('YCC3105', 'B'),
('YBB2301', 'LB'),
('YBA3406', 'P1');

INSERT INTO stem_events (school_id, event_date, day_of_week, phase, num_students, num_teachers, year) VALUES
('YBE8201', '2024-12-04', 'Wednesday', NULL, 396, 15, 2024),
('YBB8209', '2024-12-04', 'Wednesday', NULL, 20, 2, 2024),
('YCE2101', '2024-12-06', 'Friday', NULL, 160, 34, 2024),
('YCB8113', '2024-12-03', 'Tuesday', NULL, 182, 10, 2024);

INSERT INTO stem_projects (internal_code, school_id, team_name, project_brief, category, status, year) VALUES
('SRDC25CHEM003', 'YEA3104', 'LANANG 1', 'Biohealing patch', 'Chemistry', '', 2025),
('SRDC25CHEM007', 'YCC3105', 'Super boys', 'Natural fire extinguisher', 'Chemistry', '', 2025),
('SRDC25ELEC005', 'YBB2301', 'SKENo.1_Dreamwork', 'Solar powered aquaponics', 'Electronics', '', 2025),
('SRDC25FOOD007', 'YCE2101', 'SK ST LUKE TEAM 1', 'kombucha', 'Food', '', 2025),
('SRDC25MAT013', 'YEB8202', 'VITA'' VERDE SARAWAK', 'Sarawak herbal bioplastic bag', 'Material Science', '', 2025),
('SRDC25CHEM029', 'YPS0012', 'Triple Spark', 'Natural antioxidant cream from fruit peel waste', 'Chemistry', '', 2025);

INSERT INTO ppd_school_stats (
    ppd_name,
    total_schools,
    number_of_smk_in_the_ppd,
    number_of_smka,
    number_of_smt,
    number_of_sm_sabk,
    number_of_sk_in_the_ppd,
    number_of_sjk_c_in_the_ppd,
    number_of_sk_khas_in_the_ppd,
    number_of_sr_sabk_in_the_ppd,
    number_of_kt6_in_the_ppd,
    number_of_kv_in_the_ppd,
    number_of_model_khas_in_the_ppd,
    number_of_sbp_in_the_ppd,
    number_of_seni_in_the_ppd,
    international,
    private_pri,
    private_sec,
    ind_chinese
) VALUES
('KUCHING', 98, 86, 60, 25, 22, 0, 1, 1, 44, 14, 1, 1, 0, 1, 4, 2, 2, 4),
('SIBU', 118, 116, 93, 22, 21, 1, 0, 0, 44, 47, 1, 1, 0, 1, 2, 0, 0, 0),
('LUBOK ANTU', 30, 30, 28, 2, 2, 0, 0, 0, 27, 1, 0, 0, 0, 0, 0, 0, 0, 0),
('BARAM', 49, 49, 45, 4, 4, 0, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0),
('SERIAN', 53, 53, 49, 4, 4, 0, 0, 0, 46, 3, 0, 0, 0, 0, 0, 0, 0, 0);
