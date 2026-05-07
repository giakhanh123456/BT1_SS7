-- =========================================
-- TẠO DATABASE
-- =========================================
CREATE DATABASE IF NOT EXISTS CourseDB;
USE CourseDB;

-- =========================================
-- TẠO BẢNG COURSES
-- =========================================
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    instructor_id INT,
    price DECIMAL(10,2)
);

-- =========================================
-- THÊM DỮ LIỆU MẪU
-- =========================================
INSERT INTO Courses
VALUES
(101, 'SQL Basic', 5, 500),
(102, 'MySQL Advanced', 5, 700),
(103, 'Database Design', 5, 900),
(104, 'Java Core', 2, 500),
(105, 'Spring Boot', 3, 700),
(106, 'Python Basic', 4, 1200);

-- =========================================
-- DEV CODE CŨ (GÂY LỖI)
-- =========================================
-- Lỗi:
-- Subquery returns more than 1 row

/*
SELECT *
FROM Courses
WHERE price = (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);
*/

-- =========================================
-- GIẢI THÍCH
-- =========================================
-- instructor_id = 5 có nhiều khóa học:
-- 500
-- 700
-- 900
--
-- Toán tử = chỉ so sánh được với 1 giá trị.
-- Nhưng subquery trả về nhiều dòng nên SQL báo lỗi.

-- =========================================
-- CÁCH SỬA ĐÚNG
-- =========================================
-- Dùng IN thay cho =

SELECT *
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);

-- =========================================
-- KẾT QUẢ MONG ĐỢI
-- =========================================
-- Các khóa học có giá:
-- 500
-- 700
-- 900
--
-- Bao gồm:
-- SQL Basic
-- MySQL Advanced
-- Database Design
-- Java Core
-- Spring Boot