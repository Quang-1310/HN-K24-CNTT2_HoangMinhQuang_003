DROP database hackathon;

CREATE database hackathon;

use hackathon;

CREATE table patient(
	patient_id varchar(5) primary key not null,
    patient_full_name varchar(100) not null,
    patient_dob Date not null,
    patient_gender varchar(10) not null,
    patient_phone varchar(15) unique
);

CREATE table doctor(
	doctor_id varchar(5) primary key not null,
    doctor_full_name varchar(100) not null,
    doctor_specialty varchar(100) not null,
    doctor_phone varchar(15) not null unique
);

CREATE table department(
	department_id varchar(5) primary key not null,
    department_name varchar(100) not null unique,
    department_location varchar(100)
);

CREATE table appointment(
	appointment_id int primary key not null auto_increment,
    patient_id varchar(5),
    doctor_id varchar(5),
    department_id varchar(5),
    appointment_date Date,
    appointment_status varchar(20),
    foreign key(patient_id) references patient(patient_id),
    foreign key(doctor_id) references doctor(doctor_id),
    foreign key(department_id) references department(department_id)
);

INSERT INTO patient(patient_id, patient_full_name, patient_dob, patient_gender, patient_phone) 
VALUES ('P001', 'Nguyễn Văn An' , '1995-03-15', 'Nam', '0912345678'),
('P002', 'Trần Thị Bích', '1998-07-22', 'Nữ', '0923456789'),
('P003', 'Lê Hoàng Minh', '1987-11-05', 'Nam', '0934567890'),
('P004', 'Phạm Thu Hà', '2000-01-18', 'Nữ', '0945678901'),
('P005', 'Võ Quốc Huy', '1992-09-30', 'Nam', '0956789012');

INSERT INTO doctor(doctor_id, doctor_full_name, doctor_specialty, doctor_phone)
VALUES ('D001', 'BS. Nguyễn Thanh Tùng' , 'Nội khoa', '0901112222'),
('D002', 'BS. Trần Minh Đức', 'Ngoại khoa', '0902223333'),
('D003', 'BS. Lê Thị Lan', 'Nhi khoa', '0903334444'),
('D004', 'BS. Phạm Quốc Bảo', 'Tim mạch', '0904445555'),
('D005', 'BS. Võ Hoàng Yến', 'Da liễu', '0905556666');

INSERT INTO department(department_id, department_name, department_location)
VALUES ('DP01', 'Khoa Nội' , 'Tầng 1'),
('DP02', 'Khoa Ngoại', 'Tầng 2'),
('DP03', 'Khoa Nhi', 'Tầng 3'),
('DP04', 'Khoa Tim mạch', 'Tầng 4'),
('DP05', 'Khoa Da liễu', 'Tầng 5');

INSERT INTO appointment(appointment_id, patient_id, doctor_id, department_id, appointment_date, appointment_status)
VALUES (1, 'P001' , 'D001', 'DP01', '2025-10-01', 'Completed'),
(2, 'P002' , 'D003', 'DP03', '2025-10-02', 'Completed'),
(3, 'P003' , 'D004', 'DP04', '2025-10-03', 'Pending'),
(4, 'P004' , 'D002', 'DP02', '2025-10-04', 'Cancelled'),
(5, 'P005' , 'D005', 'DP05', '2025-10-05', 'Completed');

SELECT * from patient;
SELECT * from doctor;
SELECT * from department;
SELECT * from appointment;

-- PHẦN 1

-- Cập nhật thông tin bệnh nhân. Hãy viết câu lệnh cập nhật số điện thoại của khách hàng có patient_id = 'P003' thành "096536868".
UPDATE patient SET patient_phone = '096536868' where patient_id = 'P003';

-- Do khách hàng đã thay đổi giờ hẹn, nên lịch hẹn có appointment_id = 3 bị huỷ, Hãy viết câu lệnh cập nhật appointment_status thành "Cancelled".
UPDATE appointment SET appointment_status = 'Cancelled' where appointment_id = 3;

-- Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các bản ghi trong bảng Appointment có appointment_status là "Cancelled" và appointment_date trước ngày “2025-10-04”.
DELETE FROM appointment where appointment_status = 'Cancelled' and appointment_date < '2025-10-04';

-- PHẦN 2

--   Liệt kê danh sách lịch hẹn: appointment_id, appointment_date, appointment_status có trạng thái là 'Completed' và ngày hẹn sau ngày “2025-10-01”.
SELECT appointment_id ,  appointment_date , appointment_status 
FROM appointment
WHERE appointment_status = 'Completed' and appointment_date > '2025-10-01';

--  Lấy thông tin patient_full_name, patient_phone, patient_gender, của những bệnh nhân có số điện thoại bắt đầu bằng “09”.
SELECT patient_full_name , patient_phone , patient_gender 
FROM patient
WHERE patient_phone LIKE ('09%');

-- Hiển thị danh sách tất cả các lịch hẹn gồm: appointment_id, patient_id, appointment_date. Kết quả sắp xếp theo (appointment_date) giảm dần.
SELECT appointment_id, patient_id, appointment_date 
FROM appointment
ORDER BY appointment_date desc;

-- Lấy 3 bản ghi đầu tiên trong bảng Appointment có appointment_status là 'Completed'.
SELECT * 
FROM appointment
WHERE appointment_status = 'Completed'
LIMIT 3;

-- Hiển thị thông tin gồm mã bệnh nhân (patient_id) và họ tên bệnh nhân (patient_full_name) từ bảng Patient, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).
SELECT patient_id , patient_full_name
FROM patient
LIMIT 3 OFFSET 2;

-- PHẦN 3

-- Hiển thị danh sách lịch hẹn gồm: appointment_id, patient_full_name (từ bảng Patient), doctor_id và appointment_date. Chỉ lấy những lịch hẹn có appointment_status = 'Completed'.
SELECT appointment_id , patient_full_name , doctor_id , appointment_date 
FROM appointment as a
JOIN patient as p ON a.patient_id = p.patient_id
WHERE a.appointment_status = 'Completed';

-- Liệt kê tất cả các bác sĩ trong hệ thống gồm: doctor_id, doctor_full_name và appointment_id tương ứng (nếu có). Kết quả phải bao gồm cả những bác sĩ chưa từng có lịch hẹn.
SELECT d.doctor_id ,  d.doctor_full_name , a.appointment_id 
FROM doctor as d
LEFT JOIN appointment as a ON d.doctor_id = a.doctor_id;

-- Tính tổng số lịch hẹn theo từng (appointment_status). Kết quả hiển thị 2 cột: appointment_status và Total_Appointment.
SELECT appointment_status, COUNT(appointment_status) 'Total_Appointment' 
FROM appointment
GROUP BY appointment_status;

-- Thống kê số lượng lịch hẹn của mỗi bệnh nhân. Hiển thị patient_id và Count_Appointment. Chỉ hiện những bệnh nhân có từ 2 lịch hẹn trở lên.
SELECT patient_id, COUNT(patient_id) 'Count_Appointment'
FROM appointment
GROUP BY patient_id
HAVING COUNT(patient_id) >= 2;

--  Lấy thông tin các lịch hẹn gồm: (appointment_id, appointment_date, doctor_id) có appointment_date muộn hơn ngày hẹn trung bình của tất cả các lịch hẹn trong bảng Appointment
SELECT appointment_id, appointment_date, doctor_id
FROM appointment
WHERE appointment_date > (
							SELECT avg(appointment_date)
							FROM appointment
                        );

-- Hiển thị patient_full_name và patient_phone của những bệnh nhân đã từng khám tại khoa có department_name là “Khoa nội”.

SELECT * 
FROM patient
WHERE patient_id = (
					SELECT patient_id 
					FROM appointment
					WHERE department_id = (
					SELECT department_id
					FROM department
					WHERE department_name = 'Khoa nội'
                    )
				);
                
-- Hiển thị thông tin tổng hợp gồm: appointment_id, patient_full_name, doctor_full_name, department_name và appointment_status.
SELECT a.appointment_id, p.patient_full_name, do.doctor_full_name, de.department_name, a.appointment_status
FROM appointment as a
JOIN patient as p ON a.patient_id = p.patient_id
JOIN doctor as do ON a.doctor_id = do.doctor_id
JOIN department as de ON a.department_id = de.department_id;


                    




