----------------------------------
--TASK(9)
----------------------------------
DROP TRIGGER IF EXISTS trg_AfterInsert_Employees;
GO

DROP PROCEDURE IF EXISTS GetAllEmployees;
DROP PROCEDURE IF EXISTS GetHighSalaryEmployees;
DROP PROCEDURE IF EXISTS AddEmployee;
GO

DROP TABLE IF EXISTS EmployeeLog;
DROP TABLE IF EXISTS Employees;
GO

CREATE TABLE Employees (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Salary DECIMAL(10,2)
);
GO


CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT * FROM Employees;
END
GO

CREATE PROCEDURE GetHighSalaryEmployees
    @MinSalary DECIMAL(10,2)
AS
BEGIN
    SELECT * FROM Employees
    WHERE Salary > @MinSalary;
END
GO

CREATE PROCEDURE AddEmployee
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Salary DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Employees (FirstName, LastName, Salary)
    VALUES (@FirstName, @LastName, @Salary);
END
GO

CREATE TABLE EmployeeLog (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId INT,
    Action NVARCHAR(50),
    ActionDate DATETIME DEFAULT GETDATE()
);
GO

CREATE TRIGGER trg_AfterInsert_Employees
ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeLog (EmployeeId, Action, ActionDate)
    SELECT Id, 'Insert', GETDATE()
    FROM inserted;
END
GO


-- ==========================================
--(Test Data)
-- ==========================================
EXEC AddEmployee @FirstName = 'Ahmed',  @LastName = 'Mostafa', @Salary = 8000;
EXEC AddEmployee @FirstName = 'Sara',   @LastName = 'Ali',     @Salary = 12000;
EXEC AddEmployee @FirstName = 'Omar',   @LastName = 'Hassan',  @Salary = 5500;
EXEC AddEmployee @FirstName = 'Mona',   @LastName = 'Youssef', @Salary = 15000;
EXEC AddEmployee @FirstName = 'Khaled', @LastName = 'Ibrahim', @Salary = 9500;
GO


EXEC GetAllEmployees;

EXEC GetHighSalaryEmployees @MinSalary = 8000;


SELECT * FROM EmployeeLog;