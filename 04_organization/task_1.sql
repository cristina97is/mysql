-- Задача 1
-- Рекурсивно получить Ивана Иванова и всех его подчиненных,
-- затем вывести отдел, роль, проекты и назначенные задачи
WITH RECURSIVE emp_tree AS (
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    WHERE e.EmployeeID = 1

    UNION ALL

    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    JOIN emp_tree et ON e.ManagerID = et.EmployeeID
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
    et.EmployeeID,
    et.Name AS EmployeeName,
    et.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pa.ProjectNames,
    ta.TaskNames
FROM emp_tree et
LEFT JOIN Departments d ON d.DepartmentID = et.DepartmentID
LEFT JOIN Roles r ON r.RoleID = et.RoleID
LEFT JOIN project_agg pa ON pa.EmployeeID = et.EmployeeID
LEFT JOIN task_agg ta ON ta.EmployeeID = et.EmployeeID
ORDER BY et.Name ASC;
