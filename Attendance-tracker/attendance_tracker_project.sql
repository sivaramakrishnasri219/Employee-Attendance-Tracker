CREATE database attendancedb;
use attendancedb;
CREATE TABLE Employee (
    EmpID INT AUTO_INCREMENT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    Email VARCHAR(100) UNIQUE
);

select *from employee;
CREATE TABLE Attendance (
    AttendanceID INT AUTO_INCREMENT PRIMARY KEY,
    EmpID INT,
    WorkDate DATE,
    LoginTime DATETIME,
    LogoutTime DATETIME,
    WorkHours DECIMAL(5,2),
    Status VARCHAR(20),
    UNIQUE(EmpID, WorkDate),
    FOREIGN KEY (EmpID) REFERENCES Employee(EmpID)
);