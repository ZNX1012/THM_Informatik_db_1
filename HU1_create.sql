create table Modul(
	ModulNr		char(6) primary key,
	Titel		varchar(60) not null
);

create table Dozent(
	DozNr		int primary key,
	DozName		varchar(20) not null
);

create table Vorlesung(
	VNr			int primary key,
	Jahr		int not null,
	Semester 	char(1) check(Semester in('w', 's')),
	ModulNr 	char(6) not null references Modul,
	DozNr		int not null references Dozent
);

create table Student(
	MatrikelNr	int primary key,
	SName		varchar(20) not null
);

create table Teilnahme(
	MatrikelNr 	int references Student,
	VNr			int references Vorlesung,
	primary key(MatrikelNr, VNr)
);