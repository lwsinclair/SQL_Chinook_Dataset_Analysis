options obs=100;

/* Chinook Employees - mock data */
data work.chinook_employees;
  infile datalines dsd missover;
  input EmployeeId LastName :$30. FirstName :$20. Title :$40.
        ReportsTo BirthDate :datetime20. HireDate :datetime20.
        Address :$50. City :$30. State :$10. Country :$30.
        PostalCode :$10. Phone :$20. Fax :$20. Email :$50.;
  format BirthDate datetime20. HireDate datetime20.;
  emp_age    = round(yrdif(datepart(BirthDate), today()));
  emp_tenure = round(yrdif(datepart(HireDate),  today()));
  datalines;
1,Adams,Andrew,General Manager,.,18JAN1962:00:00:00,23AUG2002:00:00:00,11120 Jasper Ave NW,Edmonton,AB,Canada,T5K 2N1,+1 (780) 428-9482,+1 (780) 428-3457,andrew@chinookcorp.com
2,Edwards,Nancy,Sales Manager,1,08FEB1958:00:00:00,01MAY2002:00:00:00,825 8 Ave SW,Calgary,AB,Canada,T2P 2T3,+1 (403) 262-3443,+1 (403) 262-3322,nancy@chinookcorp.com
3,Peacock,Jane,Sales Support Agent,2,19SEP1973:00:00:00,01APR2002:00:00:00,1111 6 Ave SW,Calgary,AB,Canada,T2P 5M5,+1 (403) 262-3443,+1 (403) 262-6712,jane@chinookcorp.com
4,Park,Margaret,Sales Support Agent,2,30SEP1947:00:00:00,17MAY2003:00:00:00,683 10 Street SW,Calgary,AB,Canada,T2P 5G3,+1 (403) 263-4423,+1 (403) 263-4289,margaret@chinookcorp.com
5,Johnson,Steve,Sales Support Agent,2,08MAR1965:00:00:00,17OCT2003:00:00:00,7727B 41 Ave,Calgary,AB,Canada,T3B 1Y7,1 (780) 836-9987,1 (780) 836-9543,steve@chinookcorp.com
6,Mitchell,Michael,IT Manager,1,27APR1973:00:00:00,17OCT2003:00:00:00,5827 Bowness Road NW,Calgary,AB,Canada,T3B 0C5,+1 (403) 246-9887,+1 (403) 246-9899,michael@chinookcorp.com
7,King,Robert,IT Staff,6,16JAN1970:00:00:00,02JAN2004:00:00:00,590 Columbia Boulevard West,Lethbridge,AB,Canada,T1K 5N8,+1 (403) 456-9986,+1 (403) 456-8485,robert@chinookcorp.com
8,Callahan,Laura,IT Staff,6,09JAN1968:00:00:00,05MAR2004:00:00:00,923 7 ST NW,Lethbridge,AB,Canada,T1H 1Y8,+1 (403) 467-3351,+1 (403) 467-8772,laura@chinookcorp.com
;
run;

/* Chinook Customers with SupportRepId */
data work.chinook_customers;
  infile datalines dsd missover;
  input CustomerId FirstName :$20. LastName :$20. Country :$30. SupportRepId;
  datalines;
1,Luís,Gonçalves,Brazil,3
2,Leonie,Köhler,Germany,5
3,François,Tremblay,Canada,3
4,Bjørn,Hansen,Norway,4
5,František,Wichterlová,Czech Republic,4
6,Helena,Holý,Czech Republic,5
7,Astrid,Gruber,Austria,5
8,Daan,Peeters,Belgium,4
9,Kara,Nielsen,Denmark,4
10,Eduardo,Martins,Brazil,4
11,Alexandre,Rocha,Brazil,5
12,Roberto,Almeida,Brazil,3
13,Fernanda,Ramos,Brazil,4
14,Mark,Philips,Canada,5
23,John,Gordon,USA,4
37,Fynn,Zimmermann,Germany,3
38,Niklas,Schröder,Germany,3
40,Dominique,Lefebvre,France,4
42,Wyatt,Girard,France,3
46,Hugh,O'Reilly,Ireland,3
52,Emma,Jones,United Kingdom,3
;
run;

/* Chinook Invoices with SupportRepId linkable via Customers */
data work.chinook_invoices;
  infile datalines dsd missover;
  input InvoiceId CustomerId InvoiceDate :datetime20.
        BillingCountry :$30. Total;
  format InvoiceDate datetime20.;
  inv_year = year(datepart(InvoiceDate));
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
