 create schema RoomMatch;
 
 use RoomMatch;
 
 #student table
 create table Students(
 student_id int auto_increment primary key,
 f_name varchar(50) not null,
 l_name varchar(50) not null,
 email varchar(50) not null unique,
 phone varchar(25) not null unique,
 university varchar(50) not  null
 );
 
 show tables
 
 #properties table
 create table Properties (
 property_id int auto_increment primary key,
 property_name varchar(50) not null unique,
 address varchar(50) not null,
 city varchar(50) not null,
 postal_code varchar(50) not null
 );
 
 show tables
 
 #rooms table
 create table Rooms(
 room_id int auto_increment primary key,
 property_id int not null,
 room_number varchar(25) not null,
 room_type varchar(50) not null,
 monthly_rent decimal(8,2) not null,
 status varchar(50) 
 default 'Available',
 foreign key(property_id) references Properties(property_id),
 unique(property_id,room_number)
 );
 
 show tables
  
 #bookings table 
 create table Bookings(
 booking_id int auto_increment primary key,
 student_id int not null,
 room_id int not null,
 start_date date not null,
 end_date date not null,
 booking_status varchar(50)
 default 'Pending',
 foreign key(student_id) references Students(student_id),
 foreign key(room_id) references Rooms(room_id)
 ); 
 
 show tables
 
 #payments table
 create table Payments(
 payment_id int auto_increment primary key,
 booking_id int not null,
 amount decimal(8,2) not null,
 payment_date date not null,
 payment_method varchar(30) not null,
 payment_status varchar(20) default 'Pending',
 foreign key (booking_id) references Bookings(booking_id)
 );
 
 show tables
 
 #staff table 
create table Staff (
staff_id int auto_increment primary key,
property_id int not null,
f_name varchar(50) not null,
l_name varchar(50) not null,
email varchar(100) not null unique,
role varchar(50) not null,
foreign key (property_id) references Properties(property_id)
);

show tables 
















