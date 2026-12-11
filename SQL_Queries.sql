use RoomMatch;

#query to sort rooms by room type and rent 
select * from Rooms
order by room_type asc, monthly_rent asc;

#query to retrieve data using like command
select * from Rooms
where room_type like '%single%';

#query to retrieve data in a range using between command
select * from Rooms
where monthly_rent between 450 and 550;

#query to retrieve data using in command which matches to multiple specified values
select * from Payments
where payment_status in ('Pending', 'Failed');

#query to filter out data
select * from Bookings
where start_date <= '2027-02-01';

#query to select all records from a table
select * from Students;

#query to rename columns with aliases
select
f_name as 'First Name',
l_name as 'Last Name'
from Students;

#query to concatinate strings
select
concat(f_name, ' ', l_name) as 'Staff Name'
from Staff;

#query to calculate differnce between two dates 
select
booking_id,
timestampdiff(month, start_date, end_date) as 'Duration (Months)'
from Bookings;

#query which uses case command to categorise using conditions
select room_id, room_type, monthly_rent,
case
when monthly_rent >= 550 then 'High'
when monthly_rent between 450 and 549 then 'Medium'
else 'Low'
end as rent_category
from Rooms;

#query to count and group the data 
select role, count(*) as total_staff
from Staff
group by role; 

#query to get sum of the data 
select sum(amount) as total_payments
from Payments;

#query to get avg of the data 
select avg(monthly_rent) as average_rent
from Rooms;

#query to update a value in a table
update Properties
set property_name = 'StudDorm Berlin'
where property_name = 'StudFlats Berlin';

update Properties
set property_name = 'StudFlats Berlin'
where property_name = 'StudDorm Berlin';

#query to delete an element from a table
delete from Rooms
where room_id = 9;

#query to inner join two tables
select Students.f_name, Students.l_name, Bookings.booking_id
from Students
inner join Bookings
on Students.student_id = Bookings.student_id;

#query to left join two tables 
select
Properties.property_id,
Properties.property_name,
Rooms.room_id,
Rooms.room_type
from Properties
left join Rooms
on Properties.property_id = Rooms.property_id;

#query to right join two tables
select
Rooms.room_id,
Rooms.room_type,
Bookings.booking_id
from Bookings
right join Rooms
on Bookings.room_id = Rooms.room_id;

#aggregate join functions
select
Rooms.room_id,
Rooms.room_type,
count(Bookings.booking_id) as total_bookings
from Rooms
left join Bookings
on Rooms.room_id = Bookings.room_id
group by Rooms.room_id, Rooms.room_type;

select
Bookings.booking_id,
avg(Payments.amount) as average_payment
from Bookings
inner join Payments
on Bookings.booking_id = Payments.booking_id
group by Bookings.booking_id;

select
Students.f_name,
Students.l_name,
Bookings.booking_id,
Bookings.booking_status
from Students
inner join Bookings
on Students.student_id = Bookings.student_id
where Bookings.booking_status = 'Pending';
