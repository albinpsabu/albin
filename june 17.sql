-- MySQL String functions 
-- ------------------------
-- 1. CONCAT() : to concatenate two or more strings 
Select concat(lastname,' - ',firstname) as fullname 
from employees;

-- CONCATWS : to concatenate two or more strings with a seperator
Select concat_ws(' - ',lastname,firstname) as fullname 
from employees;

-- instr : to check if a substring is presetn in main string 
-- will return back the position of the substring
select instr("Hello world",'world'); -- return 7 

-- length/char_length : to check the length of the string 
select length("Hello Worldഎ "); -- 11 the byte length 
select char_length('Hello Worldഎ '); -- 11 the char length
-- english chars have mainly 1 byte and 1 char
-- for unicode  eg: japanese, malayalam they take more 
-- than 1 byte to store one char. then the length differ.

-- left : returns the specified no. of chars from left 
select left('Hello world',5); -- Returns Hello : 5 char from left

-- substring: works like left but with offset 
select substring('Hello world',5); -- o world, count from 5th char 

-- lower() : fro lower case, upper() for upper case 
select lower('Hello world'); -- hello world
select upper('Hello world'); -- HELLO WORLD

-- trim(), rtrim(), ltrim() : to trim spaces
select trim(' Hello world ');
select rtrim('0Hello world ');
select ltrim(' Hello world');

-- replace() : replace with search and replace a substring with another 
SELECT REPLACE('hello world', 'hello', 'hi'); -- hi world

update employees set employeename = replace(employeename, 'Batman','Antman');
-- updates the table employees, the field employeename
-- check each employee  name, check if it is/contains 'Batman' 
-- if yes, replace it with 'antman', else do nothing

-- -------------------------------
-- MYSQL DATE FUNCTIONS
-- ----------------------------------
-- curdate() : will return todays date
select curdate() as today; -- 2026-06-17

-- now() will return both date and time 
select now() as dateandtime; -- 2026-06-17 11:52:35

-- datediff() will calculate the difference between dates
select datediff('2026-06-17','2026-06-07'); -- 10 

-- date_sub() will subtract a specified interval from a date 
select date_sub('2026-06-17', interval 2 day); -- 2026-06-15
select date_sub('2026-06-17 11:52:52', interval 2 hour); -- 2026-06-17 09:52:52

-- date formatting : to get date in specified format
select date_format('2026/06/17','%y-%m-%d') new_date; -- 26-06-17
select date_format('2026/06/17','%Y-%m-%d') new_date; -- 2026-06-17
select date_format('2026/06/17','%Y-%M-%D') new_date; -- 2026-June-17th

select date_format('2026/06/17','%a,%D,%b,%y') new_date; 
-- Wed,17th,Jun,26
select date_format('2026/06/17','%W,%D,%M,%Y') new_date; 
-- Wednesday,17th,June,2026

-- DATE EXTRACTION : Extract part of date eg: day, month ,year etc
select year('2026/06/17') as current_year; -- 2026
select month('2026/06/17') as current_month; -- 6
select day('2026/06/17') as current_day; -- 17
select week('2026/06/17') as current_week; -- 24 (24th week after 2026 started)
select weekday('2026/06/17') as current_day_of_week; -- 2 (second day of the week staring from monday)
-- can also be used in the format '2026-06-17'


-- mathematical fnctions in SQL
-- ---------------------------------------------------
-- SQRT functions
SELECT SQRT(25) as result;
SELECT pow(2,25) as result;
SELECT ABS(-25) as result;
SELECT LOG(25) as result;
SELECT CEIL(25.543) as result;
SELECT floor(25.657) as result;
SELECT Sign(-25) as result;


 
