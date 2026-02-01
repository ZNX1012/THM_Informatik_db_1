INSERT INTO Modul (ModulNr, Titel)
	VALUES 	('CS1020', 'Datenbanksysteme'),
			('CS1021', 'Softwareechnik'),
			('CS1018', 'Konzepte Systemnaher Programmierung'),
			('MN1009', 'Lineare Algebra'),
			('MN1017', 'Statistik und Datenanalyse');

INSERT INTO Dozent (DozNr, DozName)
	VALUES	(11260, 'Rudolf'),
			(18673, 'Altmaier'),
			(13370, 'Leet'),
			(04040, 'Nothing')
			(5, 'Brink');

INSERT INTO Vorlesung (VNr, Jahr, Semester, ModulNr, DozNr)
	VALUES	(1, 2020, 's', 'CS1020', 11260),
			(2, 2020, 'w', 'CS1021', 13370),
			(3, 2019, 'w', 'CS1018', 11260),
			(4, 2019, 's', 'MN1009', 18673),
			(5, 2018, 'w', 'MN1017', 13370),
			(6, 2018, 's', 'MN1017', 11260),
			(7, 2017, 'w', 'CS1018', 11260),
			(8, 2017, 'w', 'CS1018', 13370);

INSERT INTO Student (MatrikelNr, SName)
	VALUES 	(123456, 'Pastorius'),
			(654321, 'Amos'),
			(111111, 'Potter'),
			(123654, 'Scheuer'),
			(654123, 'Meier'),
			(987456, 'Merkel');

INSERT INTO Teilnahme (MatrikelNr, VNr)
	VALUES	(123456, 1),
			(654321, 1),
			(111111, 3),
			(123654, 1),
			(654123, 5),
			(987456, 1),
			(123456, 2),
			(654321, 2),
			(111111, 2),
			(123654, 2),
			(654123, 2),
			(987456, 2);