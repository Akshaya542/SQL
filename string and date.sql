use college_db;

-- 1. display the first names of all students in capital letters.
select upper(first_name) from students;

-- 2. display the last names of all students in small letters.
select lower(last_name) from students;

-- 3. display the full name of every student with the heading full name.
select concat(first_name, ' ', last_name) as `full name` from students;

-- 4. display each student's first name along with the number of letters in it.
select first_name, length(first_name) as name_length from students;

-- 5. display the first three letters of each student's first name.
select left(first_name, 3) from students;

-- 6. display each student's initials with the heading initials.
select concat(left(first_name, 1), left(last_name, 1)) as initials from students;

-- 7. display the first names of students whose first name has more than 6 letters.
select first_name from students where length(first_name) > 6;

-- 8. display a student code using the first four letters of the department followed by the student id.
select concat(upper(left(department, 4)), student_id) as `student code` from students;

-- 9. display the text after removing extra spaces and its length before and after removing spaces.
select trim('   route academy   ') as clean_text, length('   route academy   ') as length_before, length(trim('   route academy   ')) as length_after;

-- 10. display each student's first name along with the year of birth.
select first_name, year(date_of_birth) as birth_year from students;

-- 11. display each student's first name along with the month of birth as a number.
select first_name, month(date_of_birth) as birth_month from students;

-- 12. display the first name and date of birth of students born in march.
select first_name, date_of_birth from students where month(date_of_birth) = 3;

-- 13. display each student's date of birth in the form 12-03-2004.
select date_format(date_of_birth, '%d-%m-%y') as formatted_date from students;

-- 14. display each student's date of birth in the form 12 march 2004.
select date_format(date_of_birth, '%d %m %y') as formatted_date from students;

-- 15. display each student's first name along with the number of days from date of birth to 1 january 2026.
select first_name, datediff('2026-01-01', date_of_birth) as number_of_days from students;

-- 16. display the number of students born in each year.
select year(date_of_birth) as birth_year, count(*) as total_students from students group by year(date_of_birth) order by birth_year;

-- 17. display the departments that have at least 5 students born in 2004, along with the number of students.
select department, count(*) as total_students from students where year(date_of_birth) = 2004 group by department having count(*) >= 5;