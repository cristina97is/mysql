-- Задача 3
-- Найти сотрудников с ролью менеджера, у которых есть подчиненные,
-- и посчитать общее количество подчиненных с учетом всех уровней вложенности
WITH RECURSIVE hierarchy AS (
    SELECT
        e.EmployeeID AS manager_id,
        e.EmployeeID AS employee_id
    FROM Employees e
    JOIN Roles r ON r.RoleID = e.RoleID
    WHERE r.RoleName = 'Менеджер'

    UNION ALL

    SELECT
        h.manager_id,
        e.EmployeeID
    FROM hierarchy h
    JOIN Employees e ON e.ManagerID = h.employee_id
),
sub_count AS (
    SELECT
        manager_id,
        COUNT(*) - 1 AS TotalSubordinates
    FROM hierarchy
    GROUP BY manager_id
    HAVING COUNT(*) - 1 > 0
),
task_agg AS (
    SELECT
        t.AssignedTo AS EmployeeID,
        GROUP_CONCAT(t.TaskName ORDER BY t.TaskName SEPARATOR ', ') AS TaskNames
    FROM Tasks t
    GROUP BY t.AssignedTo
),
project_agg AS (
    SELECT
        e.EmployeeID,
        GROUP_CONCAT(DISTINCT p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ') AS ProjectNames
    FROM Employees e
    LEFT JOIN Projects p ON p.DepartmentID = e.DepartmentID
    GROUP BY e.EmployeeID
)
SELECT
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pa.ProjectNames,
    ta.TaskNames,
    sc.TotalSubordinates
FROM sub_count sc
JOIN Employees e ON e.EmployeeID = sc.manager_id
JOIN Roles r ON r.RoleID = e.RoleID
LEFT JOIN Departments d ON d.DepartmentID = e.DepartmentID
LEFT JOIN project_agg pa ON pa.EmployeeID = e.EmployeeID
LEFT JOIN task_agg ta ON ta.EmployeeID = e.EmployeeID
WHERE r.RoleName = 'Менеджер'
ORDER BY e.Name ASC;
