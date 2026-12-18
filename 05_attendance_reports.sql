SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    COUNT(a.attendance_id) AS total_days,
    SUM(a.status = 'Present') AS present_days,
    SUM(a.status = 'Absent') AS absent_days,
    SUM(a.status = 'Leave') AS leave_days
FROM employees e
LEFT JOIN attendance a
    ON e.employee_id = a.employee_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name
ORDER BY e.employee_id;