select p.project_id, round(avg(e.experience_years * 1.0), 2) as average_years from Project as p join Employee as e on p. employee_id = e.employee_id group by p.project_id;
-- sql server, postgres, mysql
-- only sql server really need to *1.0 since it will drop the decimals otherwise