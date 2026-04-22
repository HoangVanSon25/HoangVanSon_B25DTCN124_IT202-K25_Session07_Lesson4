-- Khám nghiệm tử thi: Hãy giải thích bằng logic toán học (Boolean Logic). 
-- Tại sao biểu thức NOT IN (1, 2, NULL) lại bị MySQL đánh giá là FALSE/UNKNOWN, 
-- dẫn đến việc toàn bộ truy vấn bên ngoài sụp đổ?

-- Tại vì khi sử dụng not in nó sẽ so sánh thuộc hay không thuộc nhưng giá trị null lại không so sáng đc kiểu đó và các toán tử so sanh
-- vì vậy nó sé bị ra giá trị UNKNOWN tức là không xác định
-- đúng vậy phải vá bên trong Subquery phải kiểm tra giá trị bên trong khi đưa ra truy vấn bên ngoài có phải null không và ta chỉ lấy các giá trị không bị null
-- thì lúc đó nó sẽ không bị false hay unknow nữa 

-- code 
use demo;
CREATE TABLE Courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(255)
);

CREATE TABLE Enroments (
    id INT PRIMARY KEY,
    course_id INT,
    student_name VARCHAR(255),
    FOREIGN KEY (course_id) REFERENCES Courses(id)
);

INSERT INTO Courses (id, course_name) VALUES 
(1, 'Lập trình C'),
(2, 'Cơ sở dữ liệu'),
(3, 'Mạng máy tính'),
(4, 'Bảo mật hệ thống'),
(5, 'Phát triển Web với Node.js');

INSERT INTO Enroments (id, course_id, student_name) VALUES 
(101, 1, 'Nguyễn Văn A'),
(102, null, 'Trần Thị B'),
(103, 5, 'Lê Văn C'),
(104, null, 'Phạm Văn D');
-- cách 1
SELECT * FROM Courses
WHERE id NOT IN (
	SELECT course_id 
    FROM Enroments
    WHERE course_id IS NOT NULL
);

-- cách 2
SELECT * FROM Courses c
WHERE NOT EXISTS(
	SELECT 1
    FROM Enroments e
	WHERE e.course_id = c.id
);



