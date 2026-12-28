select * from customers;
select * from services;
select * from vehicles;

-- Q1. Show the service ID, registration number and service type for all services done on Bikes.
select s.service_id,v.reg_no,s.service_type from services s left join vehicles v on s.vehicle_id= v.vehicle_id where v.vehicle_type='Bike';
use vehicle_service_data;
-- Q2. Show the service ID, service date and the month name of the service date for every service.
select service_id,service_date,month(service_date) from services;
-- Q3. Show each customer's name and email. Where the email is missing, show "No Email".
select customer_name,ifnull(email,'No Email') as email from customers;
-- Q4. List the services of type "Oil Change" or "Tyre Replacement". Show service ID, service type and service date, with the oldest first.
select service_id,service_type,service_date from services where service_type='Oil Change' or 'Tyre Replacement' order by service_date asc;
-- Q5. Find the total labour cost for each service type.
select service_type,sum(labour_cost) from services group by service_type;