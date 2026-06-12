/* EMPLOYEE ANALYSIS - Chinook Dataset
   Source: Individual Assignement - Noémie GAUTIER.sas
   LIBNAME chinook rewritten to WORK library with inline mock data.
   Age/tenure pre-computed in autoexec DATA step. */

/* How many employees do we have? */
Proc SQL;
SELECT Count(*) as Nbr_of_employees
FROM work.chinook_employees;
QUIT;

/* Employees approaching retirement age (> 60 years old) */
Proc SQL;
SELECT EmployeeId, emp_age as age, emp_tenure as Active
FROM work.chinook_employees
WHERE emp_age > 60;
QUIT;

/* All employees with age and tenure */
Proc SQL;
SELECT EmployeeId, emp_age as age, emp_tenure as Active
FROM work.chinook_employees;
QUIT;

/* How many different roles? */
Proc SQL;
Select count(distinct Title) as nbr_of_roles
From work.chinook_employees;
QUIT;

/* Employee overview */
Proc SQL;
SELECT EmployeeId, FirstName, LastName, Title, emp_age as age, emp_tenure as Active
FROM work.chinook_employees;
QUIT;

/* How many sales does each salesperson have? */
Proc SQL;
Select E.EmployeeId, E.FirstName, E.LastName,
       sum(I.total) as total_sales_of_employees
From work.chinook_employees as E,
     work.chinook_invoices as I,
     work.chinook_customers as C
Where E.EmployeeId = C.SupportRepId
  AND C.CustomerId = I.CustomerId
Group by E.EmployeeId, E.FirstName, E.LastName
Order by total_sales_of_employees;
QUIT;

/* Which sales agent made the most sales in 2009? */
proc sql;
select C.SupportRepId, E.FirstName, E.LastName, Sum(I.Total) as Sales2009
from work.chinook_customers as C,
     work.chinook_invoices as I,
     work.chinook_employees as E
Where C.CustomerId = I.CustomerId
AND C.SupportRepId = E.EmployeeId
AND I.inv_year = 2009
Group By C.SupportRepId, E.FirstName, E.LastName
Order By Sales2009 desc;
quit;
