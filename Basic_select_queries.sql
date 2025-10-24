-- task 3: writing basic select queries
-- objective: extract data from one or more tables

--  create a sample table
create table students (
    student_id int primary key,
    student_name varchar(20),
    course text,
    marks int,
    city text
);

-- insert sample data

insert into students (student_id, student_name, course, marks, city) values
(1, 'uday kiran', 'data analyst', 85, 'hyd'),
(2, 'priya', 'computer science', 78, 'Kbhp'),
(3, 'rahul', 'machine learning', 92, 'Jntu'),
(4, 'sneha reddy', 'data science', 88, 'hyderabad'),
(5, 'neha patel', 'cyber security', 73, 'delhi'),
(6, 'arjun mehta', 'computer science', 90, 'mumbai');

--  select all columns
select * from students;

--  select specific columns

select student_name, course, marks from students;

-- where condition

select * from students
where course = 'data science';

--  using and / or conditions

select * from students
where course = 'computer science' and city = 'mumbai';

select * from students
where course = 'data science' or city = 'delhi';

-- like operator (pattern search)

select * from students
where student_name like 'u%';  -- names starting with 'u'

--  between operator (range search)

select * from students
where marks between 80 and 90;

--  order by for sorting results

select * from students
order by marks desc;

-- rder by for sorting results in acceding to descinding
select * from students
order by marks;

-- limit for restricting number of rows

select * from students
order by marks desc
limit 2;


