use RoomMatch;

#sample data for students table
insert into Students(f_name, l_name, email, phone, university)
values
('Jack','Rayn','jackrayn12@gmail.com','8911546212','TU Berlin'),
('Ruban','Madhu','rubanm1243@gmail.com','1552788901','GISMA University'),
('James','Taylor','jamest256@gmail.com','1345898063','GISMA University'),
('David','Lee','davidlee@gmail.com','2435879034','Humboldt University'),
('John','Jacob','jacobjohn773@gmail.com','1347176383','Free University'),
('Abel','John','abell001@gmail.com','5678531264','TU Berlin'),
('Ben','Bradley','benbrad4@gmail.com','8922178901','HW Berlin');

select * from Students;

#sample data for properties table 
insert into Properties(property_name, address, city, postal_code)
values
('StudFlats Berlin','Alexanderplatz 15','Berlin','12253'),
('UniLiving Berlin','Togostrasse 19','Berlin','16534'),
('BerlinHome','Mehringdamm 7','Berlin','15562');

select * from Properties;

#sample data for rooms table
insert into Rooms(property_id, room_number, room_type, monthly_rent, status)
values
(1,'101','single',550.00,'Occupied'),
(1,'102','shared',450.00,'Available'),
(1,'103','studio',600.00,'Available'),
(1,'104','single',525.00,'Occupied'),
(2,'201','single',500.00,'Available'),
(2,'202','studio',580.00,'Available'),
(2,'203','single',530.00,'Occupied'),
(3,'301','shared',425.00,'occupied'),
(3,'302','studio',700.00,'occupied'),
(3,'303','studio',650.00,'Available');

select * from Rooms;

#sample data for bookings table
insert into Bookings(student_id,room_id,start_date,end_date,booking_status)
values 
(1,1,'2027-01-01','2027-06-30','Confirmed'),
(2,2,'2027-02-01','2027-07-31','Confirmed'),
(3,3,'2027-03-01','2027-08-30','Pending'),
(4,4,'2027-01-15','2027-06-15','Confirmed'),
(5,5,'2027-02-01','2027-07-31','Cancelled'),
(6,6,'2027-03-15','2027-09-15','Pending'),
(7,7,'2027-01-01','2027-06-30','Confirmed'),
(1,8,'2027-04-01','2027-09-30','Pending');

select * from Bookings;

#sample data for payments table
insert into Payments(booking_id,amount,payment_date,payment_method,payment_status)
values
(1,550.00,'2027-01-01','Bank Transfer','Paid'),
(2,450.00,'2027-02-01','Card','Paid'),
(3,600.00,'2027-03-01','Bank Transfer','Pending'),
(4,525.00,'2027-01-15','Card','Paid'),
(5,500.00,'2027-02-01','Bank Transfer','Failed'),
(6, 580.00, '2027-03-15', 'Card', 'Pending'),
(7, 530.00, '2027-01-01', 'Bank Transfer', 'Paid'),
(8, 425.00, '2027-04-01', 'Card', 'Pending');

select * from Payments;

#sample data for staff table
insert into Staff(property_id, f_name, l_name, email, role)
values
(1, 'Michael', 'Brown', 'michaelbrown123@gmail.com', 'Manager'),
(1, 'Sarah', 'Wilson', 'sarahwilson11@gmail.com', 'Receptionist'),
(1, 'David', 'Miller', 'davmiller004@gmail.com', 'Cleaning Staff'),
(1, 'Jacob', 'John', 'jacobjohn53@gmail.com', 'Maintenance Staff'),
(2, 'Robert', 'Smith', 'robertsmith8@gmail.com', 'Manager'),
(2, 'Emily', 'Davis', 'emilydavis@gmail.com', 'Receptionist'),
(2, 'Daniel', 'Thomas', 'danielthomas@gmail.com', 'Cleaning Staff'),
(2, 'William', 'Moore', 'william.moore@gmail.com', 'Maintenance Staff'),
(3, 'John', 'Martin', 'johnmartin68@gmail.com', 'Manager'),
(3, 'Olivia', 'Clark', 'oliviaclark@gmail.com', 'Receptionist'),
(3, 'Benjamin', 'Lewis', 'benjaminlewis789@gmail.com', 'Cleaning Staff'),
(3, 'Thomas', 'Walker', 'thomaswalker1234@gmail.com', 'Maintenance Staff');

select * from Staff;


