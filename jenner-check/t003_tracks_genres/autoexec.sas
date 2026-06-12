options obs=100;

/* Chinook Tracks - mock data */
data work.chinook_tracks;
  infile datalines dsd missover;
  input TrackId Name :$100. AlbumId MediaTypeId GenreId
        Composer :$100. Milliseconds Bytes UnitPrice;
  datalines;
1,For Those About To Rock (We Salute You),1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,343719,11170334,0.99
2,Balls to the Wall,2,2,1,,342562,5510424,0.99
3,Fast As a Shark,3,2,1,F. Baltes/ S. Kaufman/ U. Dirkschneider & W. Hoffman,230619,3990994,0.99
4,Restless and Wild,3,2,1,F. Baltes/ R.A. Smith-Diesel/ S. Kaufman/ U. Dirkschneider & W. Hoffman,252051,4331779,0.99
5,Princess of the Dawn,3,2,1,Deaffy & R.A. Smith-Diesel,375418,6290521,0.99
6,Put The Finger On You,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,205662,6713451,0.99
7,Let's Get It Up,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,233926,7636561,0.99
8,Inject The Venom,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,210834,6852860,0.99
9,Snowballed,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,203102,6599424,0.99
10,Evil Walks,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,263497,8611245,0.99
11,C.O.D.,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,199836,6566314,0.99
12,Breaking The Rules,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,263288,8596840,0.99
16,Dog Eat Dog,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,215196,7032162,0.99
20,Night Of The Long Knives,1,1,1,Angus Young/ Malcolm Young/ Brian Johnson,205688,6706347,0.99
24,Go Down,4,1,1,Young/ Scott/ Young/ Johnson/ Williams,331180,10847611,0.99
28,Dog Eat Dog,4,1,1,Young/ Young/ Johnson,215196,7032162,0.99
32,The Jack,4,1,1,Young/ Young/ Scott,354328,11565139,0.99
36,Dirty Deeds Done Dirt Cheap,4,1,1,Young/ Young/ Scott,297639,9740244,0.99
42,Go Down,5,1,1,Young/ Scott/ Young/ Johnson/ Williams,331180,10847611,0.99
48,Shoot to Thrill,5,1,1,Young/ Young/ Johnson,203102,6599424,0.99
54,Girlschool,5,1,1,Young/ Young/ Scott,354328,11565139,0.99
60,Hell Ain't a Bad Place to Be,5,1,1,Young/ Young/ Johnson,203102,6599424,0.99
66,Sin City,5,1,1,Young/ Young/ Scott,215196,7032162,0.99
72,What Do You Do for Money Honey,5,1,1,Young/ Young/ Johnson,203102,6599424,0.99
78,Gone Shootin',5,1,1,Young/ Young/ Scott,263288,8596840,0.99
84,Get It Hot,5,1,1,Young/ Young/ Johnson,175344,5714424,0.99
90,If You Want Blood (You've Got It),5,1,1,Young/ Young/ Scott,238800,7799866,0.99
98,Overdose,5,1,1,Young/ Young/ Scott,354328,11565139,0.99
106,Night Prowler,5,1,1,Young/ Young/ Scott,399638,13029569,0.99
114,Touch Too Much,5,1,1,Young/ Young/ Johnson,220147,7179257,0.99
122,She's Got Balls,5,1,1,Young/ Young/ Scott,257250,8421342,0.99
130,School Days,5,1,1,Young/ Young/ Scott,211375,6906545,0.99
138,Rock 'n' Roll Damnation,5,1,1,Young/ Young/ Scott,215196,7032162,0.99
146,Beating Around the Bush,5,1,1,Young/ Young/ Johnson,215196,7032162,0.99
154,Shot Down in Flames,5,1,1,Young/ Young/ Johnson,203102,6599424,0.99
162,Whole Lotta Rosie,5,1,1,Young/ Young/ Scott,323001,10544590,0.99
170,Walk All Over You,5,1,1,Young/ Young/ Johnson,295680,9651279,0.99
178,T.N.T.,5,1,1,Young/ Young/ Scott,215196,7032162,0.99
186,Squealer,5,1,1,Young/ Young/ Scott,323001,10544590,0.99
194,Love Hungry Man,5,1,1,Young/ Young/ Johnson,295680,9651279,0.99
202,Problem Child,5,1,1,Young/ Young/ Scott,325041,10617116,0.99
;
run;

/* Chinook Genres - mock data */
data work.chinook_genres;
  infile datalines dsd missover;
  input GenreId Name :$30.;
  datalines;
1,Rock
2,Jazz
3,Metal
4,Alternative & Punk
5,Rock And Roll
6,Blues
7,Latin
8,Reggae
9,Pop
10,Soundtrack
;
run;

/* Chinook Media_Types - mock data */
data work.chinook_media_types;
  infile datalines dsd missover;
  input MediaTypeId Name :$50.;
  datalines;
1,MPEG audio file
2,Protected AAC audio file
3,Protected MPEG-4 video file
4,Purchased AAC audio file
5,AAC audio file
;
run;

/* Chinook Playlists - mock data */
data work.chinook_playlists;
  infile datalines dsd missover;
  input PlaylistId Name :$50.;
  datalines;
1,Music
2,Movies
3,TV Shows
4,Audiobooks
5,90s Music
6,Audiobooks
7,Movies
8,Music
9,Music Videos
10,TV Shows
11,Brazilian Music
12,Classical
13,Classical 101 - Deep Cuts
14,Classical 101 - Next Steps
15,Classical 101 - The Basics
16,Grunge
17,Heavy Metal Classic
18,On-The-Go 1
;
run;

/* Chinook Playlist_Track - mock data */
data work.chinook_playlist_track;
  infile datalines dsd missover;
  input PlaylistId TrackId;
  datalines;
1,1
1,2
1,3
1,6
1,7
1,8
1,10
1,11
1,12
8,1
8,6
8,7
17,1
17,2
17,3
17,6
1,16
1,20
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
