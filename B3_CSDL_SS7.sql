-- 1 Bao ve quan diem
-- Cơ chế 'Short-circuit' (Dừng sớm) của EXISTS la: Voi moi hoc vien no chi ngo vao bang payments 
-- ngay khi tim thay dieu kien thoa man no se lap tuc dung tim kiem de chuyen nguoi tiep theo
-- Nguoi B chien thang ve mat hieu nang boi vi : , độ phức tạp trung bình của 
-- EXISTS trong trường hợp co index O(1) hoac O(logN) cho moi lan kiem tra
-- thay vì phải quét qua một tập hợp dữ liệu lớn. 

-- Thuc thi
-- Tao database
CREATE DATABASE IF NOT EXISTS education_platform;
USE education_platform;

-- Bảng Học viên (5 triệu bản ghi trong thực tế)
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    full_name VARCHAR(100)
);

-- Bảng Thanh toán
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- Nạp dữ liệu mẫu
INSERT INTO Students (student_id, email, full_name) VALUES
(1, 'an@gmail.com', 'An'),
(2, 'binh@gmail.com', 'Bình'),
(3, 'chi@gmail.com', 'Chi');

-- An đã mua trong năm 2024, Bình mua năm 2023, Chi chưa từng mua
INSERT INTO Payments (student_id, payment_date) VALUES
(1, '2024-05-20'),
(2, '2023-12-15');
INSERT INTO Payments (student_id, payment_date) VALUES
(3, '2024-06-24');
select s.email
from Students s
where not exists(
	select 1 
	from Payments p
	where s.student_id =p.student_id
		and YEAR(p.payment_date) = 2024
);

