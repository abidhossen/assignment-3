**Welcome to Intrinsic Vehicle Rental System**

Here the database is intrinsic_vehicle_rental_system. In which we have three tables users, vehicles and bookings.Each table contains it's own data sets.

**Query 1: Retriving Booking information with customer name and vehicle name**

For the solution for this problem **INNER JOIN** is used with the bookings table. The bookings table contains foreign key of users table and vehicles table. From the bookings table the user_id and vehicle_id is being matched with the orginal users and vehicles table. Then using **INNER JOIN** is combining the info of all three corresponding tables. Then using select query the required data is being fetched from those tables. 

**Query 2: Retriving all the vehicles which are never booked**

To resolve this problem of retriving all vehicles which are never booked **NOT EXISTS** property of sql is used. At first all vehicles from the vehicles tables are being selected using SELECT * (All) command. Then from those vehicles which are not present in the bookings table is being filtered using the **WHERE NOT EXISTS** properties. SELECT 1 will check the existence and doesn't return all the columns.

**Query 3: Retrive all available vehicle of a specific type**

Here we have to retrive all available vehicles so for solving this problem all vehicles is being fetched from the vehicles table using SELECT *(all) command then a single row query **WHERE** is used to check the perenthesis type and status to filter out the result.

**Query 4: Total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings**

Here we have to count the total number of bookings for each vehicle therefore firstly both the bookings and vehicles tables are being joined using the **INNER JOIN** and the foreign key vehicle_id in the bookings table. Then grouping out the vehicles using vehicle name from the joined table and using **COUNT(*)** to count the total bookings of a vehicle. Then using **HAVING** clause
to check the count which are greater than two.
