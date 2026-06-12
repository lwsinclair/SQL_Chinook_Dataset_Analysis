/* CUSTOMER ANALYSIS - Chinook Dataset
   Source: Individual Assignement - Noémie GAUTIER.sas
   LIBNAME chinook rewritten to WORK library with inline mock data. */

/* How many customers do we have? */
PROC SQL;
Select Count(*) as Nbr_of_customers
From work.chinook_customers;
QUIT;

/* How many customers are clients (have invoices)? */
PROC SQL;
Select Distinct Count(Distinct CustomerId) as Nbr_of_clients
From work.chinook_invoices;
QUIT;

/* Number of customers and number of clients together */
PROC SQL;
Select Count(Distinct C.CustomerId) as Nbr_of_customers,
       Count(Distinct I.CustomerId) as Nbr_of_clients
From work.chinook_customers as C, work.chinook_invoices as I
Where C.CustomerId = I.CustomerId;
QUIT;

/* RFM Analysis: Recency, Frequency, Monetary value per customer */
PROC SQL;
select C.CustomerId,
       max(InvoiceDate) as Recency format=Datetime.,
       Count(I.InvoiceId) as Frequency,
       Avg(I.Total) as Monetary_value Format=8.2
from work.chinook_customers as c,
     work.chinook_invoices as I
where C.customerid = I.customerid
group by C.CustomerId;
QUIT;

/* Where are our customers and what is our biggest market? */
PROC SQL;
Select Distinct BillingCountry,
       Count(Distinct CustomerId) as Nbr_of_Customers,
       Sum(Total) as Sales_per_Country
From work.chinook_invoices
Group By BillingCountry
Order by Sales_per_Country desc;
QUIT;

/* Total amount spent by USA customers vs. non-USA
   (using CASE WHEN + JOIN; group by expression directly) */
proc sql;
select CASE WHEN C.country = "USA" THEN "USA" ELSE "Non-USA" END as location,
       Sum(I.Total) as Total_Amount
    FROM work.chinook_customers as C INNER JOIN work.chinook_invoices as I
    ON C.customerId = I.customerId
    GROUP BY CASE WHEN C.country = "USA" THEN "USA" ELSE "Non-USA" END;
quit;
