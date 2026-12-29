-- Create a database named `InstituteDB`
create database InstituteDB;
use InstituteDB;


-- Create a table named `Students` with the following columns:
-- StudentID (Primary Key)
-- StudentName (VARCHAR)
-- Age (INT)
-- Course (VARCHAR)
-- City (VARCHAR)
-- Fees (DECIMAL)
create table Students(
StudentID int Primary Key,
StudentName VARCHAR(30),
Age INT,
Course VARCHAR(20),
City VARCHAR(20),
Fees DECIMAL(10,2)
);


-- Insert one student record into the `Students` table.
insert into Students(Studentid, studentname, age, course, city, fees)
	value(101, "Atul", 27, "DA", "Pune", 30000);


-- Insert at least 10 student records into the `Students` table using a single INSERT query.
insert into Students(Studentid, studentname, age, course, city, fees)
         value(102, "Ishika Saini", 22, "DA", "Gurdaspur", 35000),
		 (103, "Nikhil Saini", 20, "DM", "Pathankot", 40000),
         (104, "Ridhima", 20, "Python", "Delhi", 20000),
         (105, "Yuvansh", 19, "JavaScript", "Ahmedabad", 40000),
         (106, "Lokesh", 20, "DA", "Delhi", 45000),
         (107, "Rudra", 28, "DM", "Gurdaspur", 35000),
         (108, "Priyank", 30, "Python", "Chandigarh", 40000),
         (109, "Vishal", 26, "DA", "Ahmedabad", 55000),
         (110, "Sanjay", 24, "Python", "Noida", 34000),
         (111, "Shiva", 30, "DM", "Mohali", 35000);


-- Display all student records using SELECT.
select * from Students;


-- Update the city of a student whose StudentID is 103.
update students set city="Gurdaspur" where studentid=103;


-- Increase the fees of all students belonging to the DA course by 10%.
UPDATE Students set Fees = Fees * 1.10 where Course = "DA";


-- Delete the student record whose StudentID is 105.
delete from students where studentid = 105;


-- Delete all student records belonging to the course named Python.
delete from students where Course = "Python";
