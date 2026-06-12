options obs=100;

/* Chinook Invoices - mock data matching real Chinook schema.
   InvoiceDate stored as SAS datetime. Year/Month pre-computed for SQL. */
data work.chinook_invoices;
  infile datalines dsd missover;
  input InvoiceId CustomerId InvoiceDate :datetime20.
        BillingCountry :$30. Total;
  format InvoiceDate datetime20.;
  inv_year  = year(datepart(InvoiceDate));
  inv_month = month(datepart(InvoiceDate));
  datalines;
1,2,01JAN2009:00:00:00,Germany,1.98
2,4,02JAN2009:00:00:00,Norway,3.96
3,8,03JAN2009:00:00:00,Belgium,5.94
4,14,06JAN2009:00:00:00,Canada,8.91
5,23,11JAN2009:00:00:00,USA,13.86
6,37,19JAN2009:00:00:00,Germany,0.99
7,38,01FEB2009:00:00:00,Germany,1.98
8,40,01FEB2009:00:00:00,France,1.98
9,42,02FEB2009:00:00:00,France,3.96
10,46,03FEB2009:00:00:00,Ireland,5.94
11,52,11FEB2009:00:00:00,United Kingdom,8.91
12,2,11FEB2009:00:00:00,Germany,13.86
13,4,04MAR2009:00:00:00,Norway,0.99
14,8,04MAR2009:00:00:00,Belgium,1.98
15,14,07MAR2009:00:00:00,Canada,3.96
16,23,01APR2010:00:00:00,USA,5.94
17,37,04APR2010:00:00:00,Germany,8.91
18,38,13APR2010:00:00:00,Germany,13.86
19,40,21APR2010:00:00:00,France,0.99
20,42,01MAY2010:00:00:00,France,1.98
21,46,03MAY2010:00:00:00,Ireland,3.96
22,52,06MAY2010:00:00:00,United Kingdom,5.94
23,2,14MAY2010:00:00:00,Germany,8.91
24,4,22MAY2010:00:00:00,Norway,13.86
25,8,01JUN2011:00:00:00,Belgium,0.99
26,14,01JUN2011:00:00:00,Canada,1.98
27,23,02JUN2011:00:00:00,USA,3.96
28,37,03JUL2011:00:00:00,Germany,5.94
29,38,11JUL2011:00:00:00,Germany,8.91
30,40,20JUL2011:00:00:00,France,13.86
;
run;

/* Chinook Invoice_Items - mock data */
data work.chinook_invoice_items;
  infile datalines dsd missover;
  input InvoiceLineId InvoiceId TrackId UnitPrice Quantity;
  datalines;
1,1,2,0.99,1
2,1,4,0.99,1
3,2,6,0.99,1
4,2,8,0.99,1
5,2,10,0.99,1
6,2,12,0.99,1
7,3,16,0.99,1
8,3,20,0.99,1
9,3,24,0.99,1
10,3,28,0.99,1
11,3,32,0.99,1
12,3,36,0.99,1
13,4,42,0.99,1
14,4,48,0.99,1
15,4,54,0.99,1
16,4,60,0.99,1
17,4,66,0.99,1
18,4,72,0.99,1
19,4,78,0.99,1
20,4,84,0.99,1
21,4,90,0.99,1
22,5,98,0.99,1
23,5,106,0.99,1
24,5,114,0.99,1
25,5,122,0.99,1
26,5,130,0.99,1
27,5,138,0.99,1
28,5,146,0.99,1
29,5,154,0.99,1
30,5,162,0.99,1
31,5,170,0.99,1
32,5,178,0.99,1
33,5,186,0.99,1
34,5,194,0.99,1
35,6,202,0.99,1
36,7,2,0.99,1
37,7,4,0.99,1
38,8,6,0.99,1
39,8,8,0.99,1
40,9,10,0.99,1
41,9,12,0.99,1
42,9,16,0.99,1
43,9,20,0.99,1
44,10,24,0.99,1
45,10,28,0.99,1
46,10,32,0.99,1
47,10,36,0.99,1
48,10,42,0.99,1
49,10,48,0.99,1
50,11,54,0.99,1
;
run;
