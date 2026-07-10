CREATE DATABASE IF NOT EXISTS course_registration_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE course_registration_db;

DROP TABLE IF EXISTS course_registrations;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(100) NOT NULL,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE course_registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_code VARCHAR(20) NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    registration_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    CONSTRAINT uq_student_course_semester UNIQUE (student_code, course_code, semester)
);

-- Tai khoan mau:
-- Username: admin
-- Mat khau goc: password
-- BCrypt hash luu trong database:
-- $2a$10$Bu94EZkEu4rkbJQieRfe/ujFUbhjA95dc1FX1yAbjgH1z6dZVcwPi
INSERT INTO users (username, password_hash, full_name) VALUES
('admin', '$2a$10$Bu94EZkEu4rkbJQieRfe/ujFUbhjA95dc1FX1yAbjgH1z6dZVcwPi', 'Quan tri vien');

INSERT INTO course_registrations
(student_code, student_name, course_code, course_name, credits, semester, registration_date, status)
VALUES
('SV001', 'Nguyễn Văn An', 'WEB101', 'Lập trình Web', 3, 'HK1-2026', '2026-01-10', 'Đang học'),
('SV002', 'Trần Thị Bình', 'DB102', 'Cơ sở dữ liệu', 3, 'HK1-2026', '2026-01-11', 'Đã hoàn thành'),
('SV003', 'Lê Minh Châu', 'JAVA201', 'Lập trình Java', 4, 'HK1-2026', '2026-01-12', 'Đang học'),
('SV004', 'Phạm Quốc Dũng', 'NET301', 'Mạng máy tính', 3, 'HK2-2026', '2026-06-05', 'Đã hủy'),
('SV005', 'Hoàng Thanh Hà', 'SE202', 'Công nghệ phần mềm', 3, 'HK2-2026', '2026-06-06', 'Đang học');
