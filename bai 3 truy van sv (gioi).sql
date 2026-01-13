create type status_gender as enum ('nam' , 'nữ');
create table students (
	id serial not null primary key,
	full_name varchar(50) not null,
	gender status_gender not null,
	birth_date int not null,
	major varchar(20) not null,
	gpa numeric(3,2) default 0
);
insert into students (full_name, gender, birth_date, major, gpa) values 
('Nguyễn Văn A', 'nam', 2002, 'CNTT', 3.6),
('Trần Thị Bích Ngọc', 'nữ', 2001, 'Kinh tế', 3.2),
('Lê Quốc Cường', 'nam', 2003, 'CNTT', 2.7),
('Phạm Minh Anh', 'nữ', 2000, 'Luật', 3.9),
('Nguyễn Văn A', 'nam', 2002, 'CNTT', 3.6),
('Lưu Đức Tài', 'nam', 2004, 'Cơ khí', NULl),
('Võ Thị Thu Hằng', 'nữ', 2001, 'CNTT', 3.0);


--Chèn dữ liệu mới:
--Thêm sinh viên “Phan Hoàng Nam”, giới tính Nam, sinh năm 2003, ngành CNTT, GPA 3.8
insert into students (full_name, gender, birth_date, major, gpa ) values
('Phan Hoàng Nam', 'nam', 2003, 'CNTT', 3.8);
--Cập nhật dữ liệu:
--Sinh viên “Lê Quốc Cường” vừa cải thiện học lực, cập nhật gpa = 3.4
update students set gpa = 3.4 where full_name = 'Lê Quốc Cường';

--Xóa dữ liệu:
--Xóa tất cả sinh viên có gpa IS NULL
delete from students where gpa is null
--Truy vấn cơ bản:
--Hiển thị sinh viên ngành CNTT có gpa >= 3.0, chỉ lấy 3 kết quả đầu tiên
select * from students where gpa >= 3.0 order by gpa desc limit 3
select * from students
--Loại bỏ trùng lặp:
--Liệt kê danh sách ngành học duy nhất
select distinct major from students
--Sắp xếp:
--Hiển thị sinh viên ngành CNTT, sắp xếp giảm dần theo GPA, sau đó tăng dần theo tên
select * from students order by gpa desc, full_name asc
--Tìm kiếm:
--Tìm sinh viên có tên bắt đầu bằng “Nguyễn”
select * from students where full_name like 'Nguyễn%'
--Khoảng giá trị:
--Hiển thị sinh viên có năm sinh từ 2001 đến 2003
select * from students where birth_date between 2001 and 2003;

