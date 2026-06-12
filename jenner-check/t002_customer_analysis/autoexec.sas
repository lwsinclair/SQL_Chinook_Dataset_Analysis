options obs=100;

/* Chinook Customers - mock data */
data work.chinook_customers;
  infile datalines dsd missover;
  input CustomerId FirstName :$20. LastName :$20. Company :$40.
        Address :$50. City :$30. State :$10. Country :$30.
        PostalCode :$15. Phone :$20. Fax :$20. Email :$50.
        SupportRepId;
  datalines;
1,Luís,Gonçalves,Embraer - Empresa Brasileira de Aeronáutica S.A.,Av. Brigadeiro Faria Lima 2170,São José dos Campos,SP,Brazil,12227-000,+55 (12) 3923-5555,+55 (12) 3923-5566,luisg@embraer.com.br,3
2,Leonie,Köhler,,Theodor-Heuss-Straße 34,Stuttgart,,Germany,70174,+49 0711 2842222,,leonekohler@surfeu.de,5
3,François,Tremblay,,1498 rue Bélanger,Montréal,QC,Canada,H2G 1A7,+1 (514) 721-4711,,ftremblay@gmail.com,3
4,Bjørn,Hansen,,Ullevålsveien 14,Oslo,,Norway,0171,+47 22 44 22 22,,bjorn.hansen@yahoo.no,4
5,František,Wichterlová,JetBrains s.r.o.,Klanova 9/506,Prague,,Czech Republic,14700,+420 2 4172 5555,+420 2 4172 5555,frantisekw@jetbrains.com,4
6,Helena,Holý,,Rilská 3174/6,Prague,,Czech Republic,14300,+420 2 4177 0449,,hholy@gmail.com,5
7,Astrid,Gruber,,Rotenturmstraße 4 8,Vienna,,Austria,1010,+43 01 5134505,,astrid.gruber@apple.at,5
8,Daan,Peeters,,Grétrystraat 63,Brussels,,Belgium,1000,+32 02 219 03 03,,daan.peeters@apple.be,4
9,Kara,Nielsen,,Sønder Boulevard 51,Copenhagen,,Denmark,1720,+453 3331 9991,,kara.nielsen@jubii.dk,4
10,Eduardo,Martins,Woodstock Discos,Rua Dr. Falcão Filho 155,São Paulo,SP,Brazil,01007-010,+55 (11) 3033-5446,+55 (11) 3033-4564,eduardo@woodstock.com.br,4
11,Alexandre,Rocha,Banco do Brasil S.A.,Av. Paulista 2022,São Paulo,SP,Brazil,01310-200,+55 (11) 3055-3278,+55 (11) 3055-8131,alero@uol.com.br,5
12,Roberto,Almeida,Riotur,Praça Pio X 119,Rio de Janeiro,RJ,Brazil,20040-020,+55 (21) 2271-7000,+55 (21) 2271-7070,roberto.almeida@riotur.gov.br,3
13,Fernanda,Ramos,,Qe 7 Bloco G 56,Brasília,DF,Brazil,71020-677,+55 (61) 3363-5547,+55 (61) 3363-7855,fernadaramos4@uol.com.br,4
14,Mark,Philips,Telus,8210 111 ST NW,Edmonton,AB,Canada,T6G 2C7,+1 (780) 434-4554,+1 (780) 434-5565,mphilips12@shaw.ca,5
23,John,Gordon,,69 Salem Street,Boston,MA,USA,2113,+1 (617) 522-1333,,johngordon22@yahoo.com,4
37,Fynn,Zimmermann,,Berger Straße 10,Frankfurt,,Germany,60316,+49 069 40598889,,fzimmermann@yahoo.de,3
38,Niklas,Schröder,,Barbarossastraße 19,Berlin,,Germany,10779,+49 030 26550import,,nschroder@surfeu.de,3
40,Dominique,Lefebvre,,8, Rue Hanovre,Paris,,France,75002,+33 01 47 42 71 10,,dominiquelefebvre@gmail.com,4
42,Wyatt,Girard,,9, Place Louis Barthou,Bordeaux,,France,33000,+33 05 56 96 96 96,,wyatt.girard@yahoo.fr,3
46,Hugh,O''Reilly,,3 Chatham Street,Dublin,Dublin,Ireland,,+353 01 6792424,,hughoreilly@apple.ie,3
52,Emma,Jones,,202 Hoxton Street,London,,United Kingdom,N1 5LH,+44 020 7707 0707,,emma_jones@hotmail.com,3
;
run;

/* Chinook Invoices - mock data with date info pre-computed */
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
