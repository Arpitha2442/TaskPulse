USE TaskPulseDB;
GO

SELECT
    t.TaskID,
    t.Title,
    t.TaskType,
    t.Priority,
    t.Status,
    ISNULL(u.FullName, 'Unassigned') AS AssignedTo,
    ISNULL(u.Role, 'N/A') AS Role,
    ISNULL(s.SprintName, 'No Sprint') AS SprintName,
    t.EstimatedHours,
    ISNULL(t.ActualHours, 0) AS ActualHours,
    t.DueDate
FROM Tasks t
LEFT JOIN Users u ON t.AssignedTo = u.UserID
LEFT JOIN Sprints s ON t.SprintID = s.SprintID
ORDER BY t.TaskID;