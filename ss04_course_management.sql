select* from public.instructors

INSERT INTO instructors (email, name) VALUES
('tran.van.a@gmail.com', 'Tran Van A'),
('le.thi.b@gmail.com', 'Le Thi B'),
('pham.van.c@gmail.com', 'Pham Van C'),
('nguyen.thi.d@gmail.com', 'Nguyen Thi D'),
('hoang.van.e@gmail.com', 'Hoang Van E'),
('vo.thi.f@gmail.com', 'Vo Thi F'),
('dang.van.g@gmail.com', 'Dang Van G'),
('bui.thi.h@gmail.com', 'Bui Thi H'),
('do.van.i@gmail.com', 'Do Van I');

select* from public.courses
INSERT INTO courses (title, status, instructor_id) VALUES
('Java Core', 'ACTIVE', 1),
('Spring Boot Fundamentals', 'ACTIVE', 2),
('Database Design', 'ACTIVE', 3),
('Data Structures', 'ACTIVE', 4),
('Algorithms', 'ACTIVE', 5),
('Web Development', 'ACTIVE', 6),
('REST API Development', 'ACTIVE', 7),
('Microservices Architecture', 'ACTIVE', 8),
('Docker Essentials', 'ACTIVE', 9),
('System Design Basics', 'ACTIVE', 10);