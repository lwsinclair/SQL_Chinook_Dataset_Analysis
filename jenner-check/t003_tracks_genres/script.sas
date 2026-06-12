/* INTERNAL BUSINESS PROCESSES - Tracks, Genres, Media Types
   Source: Individual Assignement - Noémie GAUTIER.sas
   LIBNAME chinook rewritten to WORK library with inline mock data. */

/* Tracks that are bought most to least */
PROC SQL;
select T.Name, T.Composer, T.TrackId, Sum(I.Quantity) as Items_sold
from work.chinook_invoice_items as I, work.chinook_tracks as T
Where T.TrackId = I.TrackId
Group by T.Name, T.Composer, T.TrackId
Order By Items_sold desc;
QUIT;

/* Genres that are bought most to least */
PROC SQL;
select G.Name, T.GenreId, Sum(I.Quantity) as Items_sold
from work.chinook_invoice_items as I,
     work.chinook_tracks as T,
     work.chinook_genres as G
Where T.TrackId = I.TrackId
AND G.GenreId = T.GenreId
Group by G.Name, T.GenreId
Order By Items_sold desc;
QUIT;

/* Media types that are bought most to least */
PROC SQL;
select M.Name, T.MediaTypeId, Sum(I.Quantity) as Items_sold
from work.chinook_invoice_items as I,
     work.chinook_tracks as T,
     work.chinook_media_types as M
Where T.TrackId = I.TrackId
AND M.MediaTypeId = T.MediatypeId
Group by M.Name, T.MediaTypeId
Order By Items_sold desc;
QUIT;

/* Tracks that have no sales (left join with null check) */
proc sql;
select T.TrackId, T.AlbumId, T.GenreId, T.Composer, T.Bytes, IT.Quantity
   from work.chinook_tracks as T
        left join
        work.chinook_invoice_items as IT
        on T.TrackId=IT.TrackId
   where IT.InvoiceId is missing
   Order by T.Bytes desc, T.TrackId, T.AlbumId, T.GenreId, T.Composer, IT.Quantity;
quit;
