
CREATE SCHEMA Project1;
 
USE Project1;
 
CREATE TABLE Student (
StudentId INT NOT NULL,
    StudentFirstName varchar(50) NOT NULL,
    StudentLastName varchar(50) NOT NULL,
    StudentAddressStreet varchar(100) NOT NULL,
    StudentAddressCity varchar(100) NOT NULL,
    StudentAddressState varchar(100) NOT NULL,
    StudentAddressZipcode varchar(100) NOT NULL,
    StudentAddressBorough varchar(100) NOT NULL,
    StudentEmail varchar(50) NOT NULL,
    StudentPhone varchar(20) NOT NULL,
    StudentGuardianFirstName varchar(50) NOT NULL,
    StudentGuardianLastName varchar(50) NOT NULL,
    StudentSchool INT NOT NULL,
    PRIMARY KEY(StudentId)
);
 
CREATE TABLE School (
SchoolId INT NOT NULL,
SchoolName varchar(50) NOT NULL,
SchoolAddressStreet varchar(100) NOT NULL,
SchoolAddressCity varchar(100) NOT NULL,
SchoolAddressState varchar(100) NOT NULL,
SchoolAddressZipcode varchar(100) NOT NULL,
SchoolAddressBorough varchar(100) NOT NULL,
PRIMARY KEY (SchoolId)
);
 
ALTER TABLE Student
ADD CONSTRAINT FK_StSchool FOREIGN KEY (StudentSchool)
    REFERENCES School(SchoolId);
    
CREATE TABLE Device (
DeviceId INT NOT NULL,
    DeviceName varchar(50) NOT NULL,
    DeviceType varchar(50) NOT NULL,
    DeviceMacAddress varchar(50) NOT NULL UNIQUE,
    DeviceMemory varchar(50) NOT NULL,
    DeviceStorage varchar(50) NOT NULL,
    PRIMARY KEY(DeviceId)
);
 
CREATE TABLE DeviceRecord (
StudentId INT NOT NULL,
    DeviceId INT NOT NULL,
    SchoolId INT NOT NULL,
    AssignDate DATE NOT NULL,
    ReturnDate DATE,
CONSTRAINT FK_StId FOREIGN KEY (StudentId)
    REFERENCES Student(StudentId),
    CONSTRAINT FK_DeId FOREIGN KEY (DeviceId)
    REFERENCES Device(DeviceId),
    CONSTRAINT FK_ScId FOREIGN KEY (SchoolId)
    REFERENCES School(SchoolId)
);
 
INSERT INTO School (SchoolId, SchoolName, SchoolAddressStreet, SchoolAddressCity, SchoolAddressState, SchoolAddressZipcode, SchoolAddressBorough) VALUES 
(1, 'Thomas A. Edison High School', '165-65 84th Ave', 'Queens', 'NY', '11432', 'Queens'),
(2, 'Francis Lewis High School', '58-20 Utopia Pkwy', 'Queens', 'NY', '11365', 'Queens'),
(3, 'Forest Hills High School', '67-01 110th St', 'Queens', 'NY', '11375', 'Queens'),
(4, 'Townsend Harris High School', '149-11 Melbourne Ave', 'Queens', 'NY', '11367', 'Queens'),
(5, 'John Bowne High School', '63-25 Main St', 'Queens', 'NY', '11367', 'Queens'),
(6, 'The Bronx High School of Science', '75 W 205th St', 'Bronx', 'NY', '10468', 'Bronx'),
(7, 'Brooklyn Technical High School', '29 Fort Greene Pl', 'Brooklyn', 'NY', '11217', 'Brooklyn'),
(8, 'Stuyvesant High School', '345 Chambers St', 'Manhattan', 'NY', '10282', 'Manhattan');
 
SELECT * FROM School;
 
INSERT INTO Student (StudentId, StudentFirstName, StudentLastName, StudentAddressStreet, StudentAddressCity, StudentAddressState, StudentAddressZipcode, StudentAddressBorough, StudentEmail, StudentPhone, StudentGuardianFirstName, StudentGuardianLastName, StudentSchool) VALUES
(1, 'John', 'Doen', '123 Main St', 'Flushing', 'NY', '11222', 'Queens', 'john@yahoo.com', '555-1234', 'Alice', 'Doe', 1),
(2, 'Jane', 'Mithai', '456 Elm St', 'Jamaica', 'NY', '11430', 'Queens', 'jane@yahoo.com', '555-5678', 'Bob', 'Smith', 2),
(3, 'Michael', 'John', '789 Oak St', 'Ozone Park', 'NY', '11444', 'Queens', 'michael@gmail.com', '555-9876', 'Emily', 'Johnson', 3),
(4, 'Emily', 'Brown', '321 Maple St', 'Jamaica', 'NY', '11435', 'Queens', 'emily@outlook.com', '555-4321', 'David', 'Brown', 4),
(5, 'Sarah', 'Ali', '654 Birch St', 'Flatbush', 'NY', '11433', 'Queens', 'sarah@hotmail.com', '555-8765', 'Karen', 'Wilson', 5),
(6, 'Robert', 'Moses', '987 Pine St', 'Sternberg', 'NY', '11543', 'Bronx', 'robert@gmail.com', '555-2345', 'Mary', 'Lee', 6),
(7, 'Jennifer', 'Atkinson', '246 Cedar St', 'Greenville', 'NY', '12330', 'Brooklyn', 'jennifer@aol.com', '555-6543', 'Carlos', 'Martinez', 7),
(8, 'Danielle', 'Anderson', '135 Redwood St', 'Harlem', 'NY', '10220', 'Manhattan', 'daniel@yahoo.com', '555-3456', 'Linda', 'Anderson', 8),
(9, 'Jessica', 'Garcia', '864 Sequoia St', 'East Village', 'NY', '12502', 'Brooklyn', 'jessica@hotmail.com', '555-7890', 'Jose', 'Garcia', 7),
(10, 'William', 'Morris', '543 Magnolia St', 'Orange', 'NY', '11540', 'Bronx', 'william@aol.com', '555-2109', 'Susan', 'Harris', 6),
(11, 'Ava', 'Clara', '789 Pineapple St', 'Hollis', 'NY', '11424', 'Queens', 'ava@icloud.com', '555-9876', 'Kevin', 'Clark', 5),
(12, 'Ethan', 'Walkerman', '321 Banana St', 'Richmond Hill', 'NY', '11437', 'Queens', 'ethan@yahoo.com', '555-4321', 'Laura', 'Walker', 4),
(13, 'Olivia', 'Lo', '654 Orange St', 'Far Rockway', 'NY', '11420', 'Queens', 'olivia@gmail.com', '555-8765', 'Richard', 'Lopez', 3),
(14, 'Noah', 'Ram', '987 Cherry St', 'Floral Park', 'NY', '11422', 'Queens', 'noah@gmail.com', '555-2345', 'Sandra', 'Moore', 4),
(15, 'Sophia', 'Taylor', '246 Grape St', 'Fresh Meadow', 'NY', '11456', 'Queens', 'sophia@yahoo.com', '555-6543', 'John', 'Taylor', 5),
(16, 'Mason', 'King', '135 Lemon St', 'Parchester', 'NY', '11578', 'Bronx',  'mason@aol.com', '555-3456', 'Nancy', 'King', 6),
(17, 'Liam', 'Gonzalez', '864 Lime St', 'Old Village', 'NY', '18229', 'Brooklyn', 'liam@aol.com', '555-7890', 'Patrick', 'Gonzalez', 7),
(18, 'Isabella', 'Hall', '543 Strawberry St', 'Grenwich', 'NY', '12674', 'Manhattan', 'isabella@yahoo.com', '555-2109', 'Pamela', 'Hall', 8),
(19, 'James', 'Young', '789 Blueberry St', 'New Town', 'NY', '12009', 'Brooklyn', 'james@gmail.com', '555-9876', 'Timothy', 'Young', 7),
(20, 'Aladin', 'Adam', '321 Raspberry St', 'Midtown', 'NY', '10023', 'Manhattan', 'grace@gmail.com', '555-4321', 'Rebecca', 'Adams', 8);
 
SELECT * FROM Student;
 
INSERT INTO Device (DeviceId, DeviceName, DeviceType, DeviceMacAddress, DeviceMemory, DeviceStorage)  VALUES
(1, 'Macbook', 'Laptop', '00:1A:2B:3C:4D:5E', '8GB', '256GB SSD'),
(2, 'iPad 9th Gen', 'iPad', '11:22:33:44:55:66', '6GB', '128GB'),
(3, 'Dell', 'Laptop', '12:34:56:78:90:Al', '16GB', '512GB SSD'),
(4, 'iPad Air', 'iPad', 'AB:CD:EF:12:34:56', '8GB', '256GB'),
(5, 'Chromebook', 'Laptop', '12:AB:34:CD:56:EF', '4GB', '128GB SSD'),
(6, 'iPad Pro', 'iPad', '99:88:77:66:55:44', '16GB', '512GB'),
(7, 'Macbook Air', 'Laptop', '11:22:33:44:55:67', '8GB', '256GB SSD'),
(8, 'iPad Mini 5', 'iPad', '12:34:56:78:90:Ag', '4GB', '64GB'),
(9, 'Macbook Pro 13in', 'Laptop', '11:22:33:44:55:668', '8GB', '256GB SSD'),
(10, 'iPad Mini 6', 'iPad', 'DE:AD:BE:EF:CA:FE', '6GB', '128GB'),
(11, 'Macbook', 'Laptop', '12:34:56:78:90:Af', '4GB', '64GB'),
(12, 'iPad Pro 11in', 'iPad', 'EF:CD:AB:90:78:56', '6GB', '128GB'),
(13, 'Macbook Pro 15in', 'Laptop', '11:22:33:44:55:69', '8GB', '256GB SSD'),
(14, 'iPad Pro 13in', 'iPad', '12:34:56:78:90:Ae', '4GB', '64GB'),
(15, 'Acer', 'Laptop', '11:22:33:44:55:70', '8GB', '256GB SSD'),
(16, 'iPad Air 3', 'iPad', 'DE:AD:BE:EF:CA:Fl', '6GB', '128GB'),
(17, 'Asus', 'Laptop', '12:34:56:78:90:Ad', '4GB', '64GB'),
(18, 'iPad 10th Gen', 'iPad', 'EF:CD:AB:90:78:57', '6GB', '128GB'),
(19, 'Samsung', 'Laptop', '11:22:33:44:55:71', '8GB', '256GB SSD'),
(20, 'iPad Air 2', 'iPad', '12:34:56:78:90:Ac', '4GB', '64GB'),
(21, 'Galaxybook', 'Laptop', '12:AB:34:CD:56:Eg', '4GB', '128GB SSD'),
(22, 'iPad', 'iPad', 'CA:FE:BA:BE:DE:AD', '6GB', '128GB');
 
SELECT * FROM Device;
 
INSERT INTO DeviceRecord (StudentId, DeviceId, SchoolId, AssignDate, ReturnDate) VALUES
(1, 11, 1, '2023-03-14', '2023-06-25'),
(2, 12, 2, '2023-02-19', '2023-06-25'),
(3, 13, 3, '2023-01-12','2023-03-20'),
(4, 14, 4, '2023-04-19','2023-09-12'),
(5, 15, 5, '2023-04-19','2023-09-12'),
(6, 16, 6, '2023-04-19','2023-09-12'),
(7, 17, 7, '2023-04-19','2023-09-12'),
(8, 18, 8, '2023-02-19', NULL),
(9, 19, 7, '2023-04-12','2023-09-12'),
(10, 22, 6, '2023-04-14','2023-09-18'),
(11, 1, 5, '2023-03-19','2023-09-12'),
(12, 2, 4, '2023-02-18', NULL),
(13, 3, 3, '2023-04-19','2023-09-16'),
(14, 4, 4, '2023-04-16','2023-09-15'),
(15, 5, 5, '2023-04-18','2023-09-14'),
(16, 6, 6, '2023-04-12','2023-09-13'),
(17, 7, 7, '2023-04-12','2023-09-11'),
(19, 10, 7, '2023-04-14','2023-09-11');
 
SELECT * FROM DeviceRecord;
 

-- 1. Identify all devices assigned to students at John Bowne High School. Display the student name and device type.
-- John Bowne High School (SchoolId = 5)
SELECT S.StudentFirstName AS 'First Name', S.StudentLastName AS 'Last Name', D.DeviceType AS 'Device Type'
FROM Student AS S
INNER JOIN DeviceRecord AS DR
ON S.StudentId = DR.StudentId
INNER JOIN Device AS D
ON DR.DeviceId = D.DeviceId
WHERE DR.SchoolId = 5;



-- 2. Identify the number of devices assigned by school. Display 2 columns:
-- school name and number of devices. Sort by school name. Utilize a
-- function to answer this question.
SELECT SC.SchoolName AS 'School Name', COUNT(DR.DeviceId) AS 'Number of Devices'
FROM DeviceRecord AS DR
INNER JOIN School AS SC
ON DR.SchoolId = SC.SchoolId
GROUP BY DR.SchoolId
ORDER BY SC.SchoolName;




-- 3. Identify devices assigned to student John Doen. Display the student name,
-- school and device name and assigned date.
SELECT S.StudentFirstName AS 'First Name', S.StudentLastName AS 'Last Name',
D.DeviceName AS 'Device Name', SC.SchoolName AS 'School', DR.AssignDate AS 'Assigned Date'
FROM Student AS S
INNER JOIN School AS SC
ON S.StudentSchool = SC.SchoolId
INNER JOIN DeviceRecord AS DR
ON S.StudentId = DR.StudentId
INNER JOIN Device AS D
ON DR.DeviceId = D.DeviceId
WHERE S.StudentFirstName = 'John' AND S.StudentLastName = 'Doen';




 
-- 4. Identify students without devices. Display the student name and
-- email. Use a nested select to answer this question.
SELECT S.StudentFirstName AS 'First Name', S.StudentLastName AS 'Last Name', S.StudentEmail AS 'Email'
FROM Student AS S
LEFT JOIN DeviceRecord AS DR
ON S.StudentId = DR.StudentId
WHERE DR.DeviceId IS NULL;




 
-- 5. Identify devices that were not returned. Display the student name and
-- device type.
SELECT S.StudentFirstName AS 'First Name', S.StudentLastName AS 'Last Name', D.DeviceType AS 'Device Type'
FROM Student AS S
INNER JOIN DeviceRecord AS DR
ON S.StudentId = DR.StudentId
INNER JOIN Device AS D
ON DR.DeviceId = D.DeviceId
WHERE DR.ReturnDate IS NULL;




 
-- 6. Identify the total number of students by borough. Display 1 row for
-- each borough. Use a function to answer this question.
SELECT S.StudentAddressBorough AS 'Borough', COUNT(S.StudentAddressBorough) AS 'Total Number of Students by Borough'
FROM Student AS S
GROUP BY S.StudentAddressBorough;


 



-- 7. Display the structure of ALL tables using SQL Describe.
DESCRIBE Student;

DESCRIBE School;

DESCRIBE Device;





DESCRIBE DeviceRecord;

 
-- 8. Display the version of MySQL
SELECT VERSION();
