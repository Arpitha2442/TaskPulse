-- =============================================
-- 1. CREATE DATABASE
-- =============================================
CREATE DATABASE TaskPulseDB;
GO

USE TaskPulseDB;
GO

-- =============================================
-- 2. CREATE TABLES
-- =============================================

-- Table 1: Users (Team Members)
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Role NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL
);

-- Table 2: Sprints
CREATE TABLE Sprints (
    SprintID INT IDENTITY(1,1) PRIMARY KEY,
    SprintName NVARCHAR(50) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Status NVARCHAR(20) CHECK (Status IN ('Completed', 'Active', 'Planned')) NOT NULL
);

-- Table 3: Tasks (Bugs & Features)
CREATE TABLE Tasks (
    TaskID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    TaskType NVARCHAR(20) CHECK (TaskType IN ('Feature', 'Bug', 'Improvement')) NOT NULL,
    Priority NVARCHAR(20) CHECK (Priority IN ('High', 'Medium', 'Low')) NOT NULL,
    Status NVARCHAR(20) CHECK (Status IN ('To Do', 'In Progress', 'Done')) NOT NULL,
    AssignedTo INT FOREIGN KEY REFERENCES Users(UserID),
    SprintID INT FOREIGN KEY REFERENCES Sprints(SprintID),
    EstimatedHours DECIMAL(5,2) NOT NULL,
    ActualHours DECIMAL(5,2) DEFAULT 0,
    DueDate DATE NOT NULL
);
GO

-- =============================================
-- 3. INSERT SAMPLE DATA
-- =============================================

-- Insert 5 Team Members
INSERT INTO Users (FullName, Role, Email) VALUES
('Aarav Sharma', 'Backend Developer', 'aarav.sharma@taskpulse.com'),
('Priya Nair', 'Frontend Developer', 'priya.nair@taskpulse.com'),
('Rohan Verma', 'QA Engineer', 'rohan.verma@taskpulse.com'),
('Meera Krishnan', 'Data Analyst', 'meera.krishnan@taskpulse.com'),
('Kabir Das', 'Scrum Master', 'kabir.das@taskpulse.com');

-- Insert 3 Sprints
INSERT INTO Sprints (SprintName, StartDate, EndDate, Status) VALUES
('Sprint 1 - Core Setup', '2026-11-01', '2026-11-14', 'Completed'),
('Sprint 2 - Reporting', '2026-11-15', '2026-11-28', 'Completed'),
('Sprint 3 - Polish & Fixes', '2026-12-01', '2026-12-14', 'Active');

-- Insert 25 Realistic Tasks across Sprints
INSERT INTO Tasks (Title, TaskType, Priority, Status, AssignedTo, SprintID, EstimatedHours, ActualHours, DueDate) VALUES
-- Sprint 1 Tasks (Mostly Done)
('Set up SQL Server database schema', 'Feature', 'High', 'Done', 1, 1, 6.0, 5.5, '2026-11-04'),
('Create ASP.NET Core MVC project skeleton', 'Feature', 'High', 'Done', 1, 1, 4.0, 4.0, '2026-11-05'),
('Design main navigation bar and layout', 'Feature', 'Medium', 'Done', 2, 1, 5.0, 6.5, '2026-11-07'),
('Fix login page CSS alignment on mobile', 'Bug', 'Low', 'Done', 2, 1, 2.0, 1.5, '2026-11-08'),
('Implement Create Task form', 'Feature', 'High', 'Done', 1, 1, 8.0, 9.0, '2026-11-10'),
('Write test cases for Task creation', 'Improvement', 'Medium', 'Done', 3, 1, 4.0, 4.0, '2026-11-11'),
('Fix null reference error on empty title', 'Bug', 'High', 'Done', 1, 1, 3.0, 4.5, '2026-11-12'),
('Configure Jira board and workflow rules', 'Improvement', 'Low', 'Done', 5, 1, 3.0, 2.5, '2026-11-13'),

-- Sprint 2 Tasks (Mix of Done and 1 Carried Over)
('Build Edit and Delete Task views', 'Feature', 'High', 'Done', 2, 2, 7.0, 8.0, '2026-11-18'),
('Add Sprint dropdown filter on Task list', 'Feature', 'Medium', 'Done', 2, 2, 5.0, 5.0, '2026-11-20'),
('Fix duplicate task submission on double-click', 'Bug', 'High', 'Done', 1, 2, 3.0, 5.5, '2026-11-21'),
('Create SQL views for Power BI reporting', 'Feature', 'High', 'Done', 4, 2, 6.0, 5.0, '2026-11-22'),
('Export weekly task report to Excel CSV', 'Feature', 'Medium', 'Done', 4, 2, 4.0, 3.5, '2026-11-24'),
('Regression testing for CRUD operations', 'Improvement', 'High', 'Done', 3, 2, 6.0, 7.0, '2026-11-26'),
('Fix date format mismatch in SQL export', 'Bug', 'Medium', 'Done', 4, 2, 2.5, 3.0, '2026-11-27'),
('Optimize slow query on Tasks dashboard', 'Improvement', 'High', 'In Progress', 1, 2, 5.0, 6.5, '2026-11-28'),

-- Sprint 3 Tasks (Active Sprint - Mix of Done, In Progress, To Do)
('Build Power BI Sprint Velocity chart', 'Feature', 'High', 'Done', 4, 3, 6.0, 5.5, '2026-12-04'),
('Fix broken link in Confluence PRD doc', 'Bug', 'Low', 'Done', 5, 3, 1.0, 1.0, '2026-12-05'),
('Add Priority color badges in UI', 'Improvement', 'Medium', 'In Progress', 2, 3, 4.0, 3.0, '2026-12-07'),
('Fix crash when deleting an assigned user', 'Bug', 'High', 'In Progress', 1, 3, 4.0, 5.0, '2026-12-08'),
('Create Excel Pivot Table template for managers', 'Feature', 'Medium', 'In Progress', 4, 3, 3.5, 2.0, '2026-12-09'),
('Test Power BI slicers with empty sprints', 'Improvement', 'Low', 'To Do', 3, 3, 2.0, 0.0, '2026-12-11'),
('Fix pagination bug on Tasks table', 'Bug', 'Medium', 'To Do', 2, 3, 3.0, 0.0, '2026-12-12'),
('Add email notification for overdue tasks', 'Feature', 'Low', 'To Do', 1, 3, 8.0, 0.0, '2026-12-13'),
('Prepare final Sprint 3 review presentation', 'Improvement', 'Medium', 'To Do', 5, 3, 3.0, 0.0, '2026-12-14');
GO