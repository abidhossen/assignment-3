-- Query 1
-- Retriving Booking information with customer name and vehicle name
select 
  b.booking_id,
  u.name as customer_name, 
  v.name as vehicle_name, 
  b.start_date,
  b.end_date,
  b.status 
from bookings as b
inner join users as u on u.user_id=b.user_id
inner join vehicles as v on v.vehicle_id=b.vehicle_id;

-- Query 2
-- Retriving all the vehicles which are never booked
select 
  *
from vehicles as v
where not exists (
  select 1 from bookings as b
  where b.vehicle_id=v.vehicle_id
)

-- Query 3
-- Retrive all available vehicle of a specific type
select * from vehicles where type = 'car' and status = 'available'

--Query 4
--Total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.
select v.name as vehicle_name, count(*) as total_bookings 
from bookings as b inner join vehicles as v on v.vehicle_id=b.vehicle_id
group by v.name having count(*)>2 
