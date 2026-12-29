# TaskPulse — Agile Task Management & Analytics Platform

An end-to-end full-stack and business intelligence portfolio project connecting a normalized **SQL Server** database to an **ASP.NET Core MVC (.NET 10)** CRUD web application, an **Excel** variance report, a live **Power BI** executive dashboard, and **Jira/Confluence** Agile documentation.

---

## Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Database** | SQL Server Express, T-SQL, SSMS (Normalized 3-table relational schema) |
| **Web Application** | ASP.NET Core MVC (.NET 10), C#, Entity Framework Core, Razor Views, Bootstrap |
| **Spreadsheet Reporting** | Microsoft Excel (SQL `LEFT JOIN` export, Tables, Variance & Overdue formulas, Pivot Tables, Slicers) |
| **Business Intelligence** | Power BI Desktop (SQL Server Import mode, Star-style relationships, 5 custom DAX measures) |
| **Agile & Documentation** | Jira Cloud (Scrum board & sprint tracking), Confluence (Product Requirements Document) |

---

## Architecture & Data Model

All applications read from a single source of truth (`TaskPulseDB`) consisting of three relational tables enforced with primary keys, foreign keys, and `CHECK` constraints:

* **`Users`** (`UserID`, `FullName`, `Role`, `Email`) — 5 cross-functional team members
* **`Sprints`** (`SprintID`, `SprintName`, `StartDate`, `EndDate`, `Status`) — 3 delivery sprints
* **`Tasks`** (`TaskID`, `Title`, `TaskType`, `Priority`, `Status`, `AssignedTo`, `SprintID`, `EstimatedHours`, `ActualHours`, `DueDate`) — 25 seeded work items

---

## Key Features & Deliverables

### 1. ASP.NET Core MVC Web App (`TaskPulseWeb/`)
* Full **Create, Read, Update, and Delete (CRUD)** workflow backed by Entity Framework Core (`AppDbContext`).
* Relational `.Include()` queries display assigned team member names and sprint names instead of raw foreign-key IDs.
* Form dropdowns align directly with SQL `CHECK` constraints (`Feature`/`Bug`/`Improvement`, `High`/`Medium`/`Low`, `To Do`/`In Progress`/`Done`) to prevent invalid database writes.

![TaskPulse Web App](screenshots/webapp-tasks.png)

### 2. Power BI Executive Dashboard (`analytics/TaskPulse_Dashboard.pbix`)
* Connected directly to `localhost\SQLEXPRESS` (`TaskPulseDB`) with verified one-to-many relationships (`Users` → `Tasks`, `Sprints` → `Tasks`).
* **5 Custom DAX Measures:** `Total Tasks`, `Completed Tasks`, `Completion Rate %`, `Total Bugs`, and `Overdue Bugs`.
* **Baseline KPI Snapshot:** **25** Total Tasks · **17** Completed · **68.0%** Completion Rate · **7** Total Bugs · **2** Overdue Bugs.
* Interactive **Sprint** and **Priority** slicers cross-filter Sprint Velocity, Task Status breakdown, and Team Workload (Estimated vs. Actual Hours).

![Power BI Dashboard](screenshots/powerbi-dashboard.png)

### 3. Excel Variance & Workload Report (`analytics/TaskPulse_Excel_Report.xlsx`)
* Populated via a multi-table SQL `LEFT JOIN` query.
* Custom dynamic formulas calculate **`HoursVariance`** (flagging active overruns while excluding unstarted `To Do` tasks) and **`IsOverdue`** status.
* Dedicated **`Analytics`** tab with two Pivot Tables, a Clustered Column chart, and cross-connected `SprintName` and `TaskType` slicers.

![Excel Analytics Report](screenshots/excel-analytics.png)

### 4. Agile Delivery (Jira & Confluence)
* Authored a structured **Product Requirements Document (PRD)** in Confluence defining scope, schema, and baseline success metrics.
* Managed end-to-end delivery across a 10-item **Jira Scrum board**, including logged bug fixes for EF Core routing and local HTTPS/HTTP launch configuration.

![Jira Scrum Board](screenshots/jira-board.png)

---

## How to Run Locally

1. **Database:** Open `database/01_Create_TaskPulseDB.sql` in SSMS connected to `localhost\SQLEXPRESS` and execute (**F5**).
2. **Web App:** Open `TaskPulseWeb/TaskPulseWeb.sln` in Visual Studio, switch the launch profile to **`http`**, and press **`Ctrl + F5`**. Navigate to `http://localhost:5246/Tasks`.
3. **Power BI:** Open `analytics/TaskPulse_Dashboard.pbix` in Power BI Desktop and click **Refresh** to pull live records from your local `TaskPulseDB`.