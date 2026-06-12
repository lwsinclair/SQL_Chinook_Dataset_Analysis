/* FINANCIAL ANALYSIS - Chinook Dataset
   Source: Individual Assignement - Noémie GAUTIER.sas
   LIBNAME chinook rewritten to WORK library with inline mock data.
   Date extraction pre-computed in autoexec DATA step for SQL compatibility. */

/* Evolution of sales per year and month */
PROC SQL;
Select inv_year as Year, inv_month as Month, sum(Total) as Sales
From work.chinook_invoices
Group BY inv_year, inv_month
Order By inv_year desc, inv_month desc;
QUIT;

/* Evolution of sales per year */
PROC SQL;
Select inv_year as Year, Sum(Total) as Sales
From work.chinook_invoices
Group by inv_year
Order by inv_year desc;
QUIT;

/* Average Number of tracks purchased per invoice */
PROC SQL;
Select Count(*) / Count(Distinct InvoiceId) as Number_of_tracks
From work.chinook_invoice_items;
QUIT;
