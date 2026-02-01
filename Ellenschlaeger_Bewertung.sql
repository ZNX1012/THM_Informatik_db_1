/* Datenbanksysteme, THM Sommersemester 2021, Burkhardt Renz
   Hausübung 1
   Bitte geben Sie in dieser Datei die SQL-Anweisungen ein,
   die die jeweilige Frage beantworten.
   Speichern Sie diese Datei unter dem Namen "hs2021.sql"
   und laden Sie sie als Lösung in Moodle hoch.
*/   

/* Bitte eingeben:
             Name: Ellenschläger
	        Vorname: Sergej
	 Matrikelnummer: 5284232
*/	 

delete from Punkte; -- nicht ändern 

/* (a) (2 Pkt) Wie lautet der Titel des Moduls mit der ModulNr ’CS1020’?
*/

select titel from Modul
	where ModulNr = 'CS1020';

insert into Punkte values ('a', 2); -- nicht ändern

/* (b) (2 Pkt) Wieviele Dozenten gibt es an der Hochschule?
*/
   
select count(*) as "Anzahl der Dozenten" from Dozent;

insert into Punkte values ('b', 2); -- nicht ändern
	
/* (c) (3 Pkt) Ermitteln Sie alle Angaben zu Dozenten mit den Vorlesungen,
               die sie machen.
*/

select DozNr, DozName, VNr, Jahr, Semester, ModulNr from Dozent
	join Vorlesung using(DozNr);

insert into Punkte values ('c', 3); -- nicht ändern

/* (d) (5 Pkt) Machen Sie eine Liste aller Dozenten (DozNr, DozName) 
               mit der Anzahl ihrer Vorlesungen. Dabei sollen auch die 
               Dozenten vorkommen, die keine Vorlesungen machen.
*/
  
select DozNr, DozName, count(VNr) as "Anzahl ihrer Vorlesungen" 
	from Dozent left outer join Vorlesung using(DozNr)
	group by DozNr, DozName;
	
insert into Punkte values ('d', 5); -- nicht ändern

/* (e) (4 Pkt) Machen Sie eine Liste aller Dozenten (DozNr, DozName), 
               die der Student mit der MatrikelNr 123456 in den Vorlesungen 
               trifft, die er besucht.
*/

select DozNr, DozName from Dozent 
	join Vorlesung using(DozNr)
	join Teilnahme using(VNr)
	where MatrikelNr = 123456;


-- distinct wäre hier angebracht

insert into Punkte values ('e', 4); -- nicht ändern

/* (f) (5 Pkt) Gibt es ein Modul, das im gleichen Semester von zwei 
               verschiedenen Dozenten angeboten wird? 
               Wenn ja, geben Sie ModulNr und Titel aus.
*/

select ModulNr, Titel from Modul
	join Vorlesung A using(ModulNr)
	join Vorlesung B using(ModulNr)
	where A.semester = B.semester and A.ModulNr = B.ModulNr 
		and not(A.DozNr = B.DozNr)
	group by ModulNr;

-- das Jahr muss auch berücksichtig werden
-- distinct wäre hier besser als group by
	
insert into Punkte values ('f', 5); -- nicht ändern

/* (g) (4 Pkt) Geben Sie alle Angaben zu den Vorlesungen aus, 
               an denen weniger als 6 Studierende teilnehmen. 
               Bitte beachten Sie, dass es auch sein könnte, dass 
               gar niemand an einer Vorlesung teilnimmt.
*/

select VNr, Jahr, Semester, ModulNr, DozNr from Vorlesung
	left outer join Teilnahme using(VNr)
	group by VNr
	having count(MatrikelNr) < 6;

-- hier besser count(*)
	
insert into Punkte values ('g', 4); -- nicht ändern

/* (h) (3 Pkt) Geben Sie MatrikelNr und SName aller Studierenden an,
               die ein Modul belegt haben, in dessen Titel die 
               Zeichenfolge Datenbank vorkommt.
*/

select MatrikelNr, SName from Student
	join Teilnahme using(MatrikelNr)
	join Vorlesung using(VNr)
	join Modul using(ModulNr)
	where Titel like '%Datenbank%';

-- distinct ist hier angebracht
	
insert into Punkte values ('h', 3); -- nicht ändern

/* (i) (5 Pkt) Im Wintersemester 2021 wird das Modul ’CS1020’ vom 
               Dozenten mit der DozNr 5 angeboten. Ergänzen Sie die 
               Datenbank entsprechend. Ermitteln Sie als VNr für die 
               neue Vorlesung eine Zahl die größer ist als alle bisher 
               vergebenen VNr. 
*/

insert into Vorlesung(VNr, Jahr, Semester, ModulNr, DozNr)
	values ((select max(VNr) from Vorlesung)+1, 2021, 'w', 'CS1020', 5);

insert into Punkte values ('i', 5); -- nicht ändern


select * from Punkte;
select sum(punkte) from Punkte; -- maximal 33, bestanden mit 17 nicht ändern

-- Gesamt: 33