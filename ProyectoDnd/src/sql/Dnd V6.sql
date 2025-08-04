/*
Use master
Go
Drop Database Dnd
Go
Create Database Dnd
Go
*/
Use Dnd
Go

Create Table Clases (
    Id_Clase INT PRIMARY KEY Identity,
    Nombre NVARCHAR(20) NOT NULL UNIQUE,
	Descripcion Text,
	Tipo NVARCHAR(10) Check (Tipo in ('Marcial','Magica','Mixta')) Default 'Marcial',
	DadoDano int NOT NULL,
);


Create Table Subclases (
	Id_Subclase INT PRIMARY KEY Identity,
	Id_Clase Int NOT NULL,
	Nombre NNVARCHAR(50) NOT NULL UNIQUE,
	Descripcion Text
)

Create Table Razas (
	Id_Raza INT PRIMARY KEY Identity,
	NombreRaza NNVARCHAR(50) NOT NULL UNIQUE,
	--Variante NVARCHAR(50) Null,
	DescripcionRaza Text,
	TamanoRaza NVARCHAR(10) Check (TamanoRaza in ('Pequeno','Mediano','Grande','Enorme')) Default 'Mediano',
	VelocidadRaza int Default (30) ,
)

Create Table EstadisticasRaza (
	Id_EstadisticasRaza int Primary Key Identity,
	--TipoEstadisticas NVARCHAR(10) Check (TipoEstadisticas in ('Personaje','Raza','Clase')),
	Id_Raza int Not Null Unique,
	Fuerza Int,
	Destreza int,
	Constitucion int,
	Inteligencia int,
	Sabiduria int,
	Carisma int,
)

Create Table Competencias (
	Id_Competencia INT PRIMARY KEY Identity,
	NombreCompetencia NVARCHAR(50) NOT NULL UNIQUE,
	TipoCompetencia NVARCHAR(20) Check (TipoCompetencia in ('Herramienta','Arma','Armadura','Instrumento','Otro')) Default 'Arma',
	DescripcionCompetencia Text,
)

Create Table Personajes (
	Id_Personaje Int PRIMARY KEY Identity,
	NombrePersonaje NVARCHAR(30) Not Null UNIQUE,
	Nivel Int Default(1) Not Null,
	--VidaTotal int not null check (VidaTotal > 0),
	--VidaActual int Default (VidaTotal) ,
	Id_Clase Int Default(8) Not Null,
	Id_Subclase Int ,
	Id_Raza int Default(1) Not Null,
--	id_Estadisticas Int,
	BonusCompetencia Int Default(2),
)

Create Table EstadisticasPersonaje (
	Id_EstadisticasPersonaje int Primary Key Identity,
	--TipoEstadisticas NVARCHAR(10) Check (TipoEstadisticas in ('Personaje','Raza','Clase')),
	Id_Personaje int,
	Fuerza Int,
	Destreza int,
	Constitucion int,
	Inteligencia int,
	Sabiduria int,
	Carisma int,
)

Create Table Partidas (
	Id_Partida int Primary KEY Identity,
	Titulo NVARCHAR(50),
	FechaInicio Date
)

Create Table PersonajesPartida(
	Id_Partida int,
	Id_Personaje int
)

Create Table Enemigos (
	Id_Enemigo int Primary Key Identity,
	Nombre NVARCHAR(100) Not Null Unique,
	Tipo NVARCHAR(100),
	Descripcion NVARCHAR (200),
	VidaMax int,
	VidaAct int

)

CREATE TABLE Logins (
	Id_Login int Primary Key Identity,
	Usuario NVARCHAR(100) Not Null Unique,
	Acceso NVARCHAR (100) NOT NULL CHECK (Acceso in ('admin','jugador')) DEFAULT 'jugador',
	Password NVARCHAR (MAX) NOT NULL 
)



ALTER TABLE Subclases
ADD CONSTRAINT FK_Clase_Subclase FOREIGN KEY (ID_Clase) 
REFERENCES Clases(Id_Clase);

ALTER TABLE CompetenciasClase
ADD CONSTRAINT FK_Clase_CompetenciaClase FOREIGN KEY (ID_Clase) 
REFERENCES Clases(Id_Clase);
ALTER TABLE CompetenciasClase
ADD CONSTRAINT FK_Competencia_CompetenciaClase FOREIGN KEY (ID_Competencia) 
REFERENCES Competencias(Id_Competencia);

ALTER TABLE Personajes
ADD CONSTRAINT FK_Clase_Personaje FOREIGN KEY (ID_Clase)
REFERENCES Clases (Id_Clase);
ALTER TABLE Personajes
ADD CONSTRAINT FK_Subclase_Personaje FOREIGN KEY (ID_Subclase)
REFERENCES Subclases (Id_Subclase);
ALTER TABLE Personajes
ADD CONSTRAINT FK_Raza_Personaje FOREIGN KEY (ID_Raza)
REFERENCES Razas (Id_Raza);

ALTER TABLE AtributosClase
ADD CONSTRAINT FK_Clase_AtributoClase FOREIGN KEY (ID_Clase) 
REFERENCES Clases(Id_Clase);

ALTER TABLE AtributosSubclase
ADD CONSTRAINT FK_Subclase_AtributoSubclase FOREIGN KEY (ID_Subclase) 
REFERENCES Subclases(Id_Subclase);

ALTER TABLE AtributosRaza
ADD CONSTRAINT FK_Raza_AtributoRaza FOREIGN KEY (ID_Raza) 
REFERENCES Razas(Id_Raza);

ALTER TABLE EstadisticasPersonaje
ADD CONSTRAINT FK_Personaje_Estadisticas FOREIGN KEY (ID_Personaje) 
REFERENCES Personajes(Id_Personaje);

ALTER TABLE EstadisticasRaza
ADD CONSTRAINT FK_Raza_Estadisticas FOREIGN KEY (ID_Raza) 
REFERENCES Razas(Id_Raza);

GO

USE Dnd

--	Llenar Datos
--	Clases

INSERT INTO Usuarios (Nombre, Acceso)

INSERT INTO Clases ( Nombre, Descripcion, Tipo, DadoDano) VALUES
('Barbaro', 'Un guerrero feroz impulsado por la furia.', 'Marcial', 12),
('Bardo', 'Un musico y narrador con magia.', 'Mixta', 8),
('Brujo', 'Un mago que obtiene poder de un pacto oscuro.', 'Magica', 8),
('Clerigo', 'Un devoto con poderes divinos.', 'Magica', 8),
('Druida', 'Un guardian de la naturaleza con magia.', 'Magica', 8),
('Explorador', 'Un rastreador y combatiente agil.', 'Mixta', 10),
('Hechicero', 'Un lanzador de conjuros con magia innata.', 'Magica', 6),
('Guerrero', 'Un maestro de las armas y la tactica.', 'Marcial', 10),
('Monje', 'Un guerrero autodisciplinado con energia Ki.', 'Marcial', 8),
( 'Mago', 'Un estudioso de la magia arcana.', 'Magica', 6),
( 'Paladin', 'Un guerrero sagrado con magia divina.', 'Mixta', 10),
( 'Picaro', 'Un especialista en sigilo y precision.', 'Marcial', 8),
( 'Artifice', 'Un inventor y creador de magia.', 'Mixta', 8);

--	Subclases:

INSERT INTO Subclases ( Id_Clase, Nombre, Descripcion) VALUES
-- Barbaro
( 1, 'Berserker', 'Un guerrero impulsado por la furia, capaz de entrar en un estado de locura durante la batalla, ganando gran poder fisico.'),
( 1, 'Camino del Totem', 'Un guerrero que sigue el camino de un espiritu animal, obteniendo poderes especiales de su totem elegido.'),
-- Bardo
( 2, 'College of Lore', 'Un bardo erudito, experto en historia y magia arcana, que utiliza su conocimiento para influir en el mundo.'),
( 2, 'College of Valor', 'Un bardo guerrero, inspirado por la valentia, que incita a sus aliados a la accion y combate de manera valiente.'),
-- Brujo
( 3, 'El Pacto de la Llama Eterna', 'Un brujo que obtiene poder a traves de un pacto con una entidad elemental de fuego, dominando la magia destructiva.'),
( 3, 'El Pacto de la Sombras', 'Un brujo que hace un pacto con una entidad oscura, obteniendo poderes sobre la oscuridad y la manipulacion de la mente.'),
-- Clerigo
( 4, 'Dominio de la Luz', 'Un clerigo que se dedica a la lucha contra el mal, utilizando la luz y la sanacion para proteger a los inocentes.'),
( 4, 'Dominio de la Guerra', 'Un clerigo guerrero que mezcla sus poderes divinos con habilidades marciales para proteger a sus companeros en la batalla.'),
( 4, 'Dominio de la Vida', 'Un clerigo sanador, enfocado en curar y proteger a los heridos y necesitados.'),
-- Druida
( 5, 'Circulo de la Luna', 'Un druida con la habilidad de transformarse en poderosas bestias, tomando formas animales para afrontar cualquier desafio.'),
( 5, 'Circulo de la Tierra', 'Un druida profundamente conectado con la naturaleza, capaz de manipular la tierra y las criaturas de la tierra.'),
-- Explorador
( 6, 'Cazador', 'Un experto en la caza, el rastreo y el combate a distancia, capaz de usar diversas tacticas en la naturaleza.'),
( 6, 'Explorador de la Selva', 'Un explorador habil en moverse por la selva y en enfrentarse a los peligros que presenta el entorno selvatico.'),
-- Hechicero
( 7, 'Linaje draconico', 'Un hechicero que tiene sangre de dragon, obteniendo poderes especiales relacionados con los dragones.'),
( 7, 'Hechiceria salvaje', 'Un hechicero cuyo poder es erratico y descontrolado, con efectos magicos impredecibles pero poderosos.'),
--Guerrero
( 8, 'Maestro de Batalla', 'Un guerrero experto en tacticas de combate y habilidades marciales, que se adapta a cualquier situacion en la batalla.'),
( 8, 'Cruzado', 'Un guerrero dedicado al combate sagrado y a la lucha contra los enemigos de su causa.'),
-- Monje
( 9, 'Camino del Puno de Hierro', 'Un monje que perfecciona su cuerpo y su disciplina en combate cuerpo a cuerpo, volviendose una fuerza de la naturaleza.'),
( 9, 'Camino de la Sombra', 'Un monje entrenado en el sigilo y en el control de la energia espiritual, capaz de moverse en las sombras sin ser detectado.'),
-- Mago
( 10, 'Escuela de la Evocacion', 'Un mago que se especializa en la creacion y manipulacion de energia arcana para causar efectos destructivos.'),
( 10, 'Escuela de la Ilusion', 'Un mago experto en crear ilusiones y enganar a sus enemigos, confundiendolos y manipulando sus percepciones.'),
-- Paladin
(11, 'Juramento de Devocion', 'Un paladin que sigue el juramento de la devocion, buscando la pureza, la bondad y la justicia en todo lo que hace.'),
(11, 'Juramento de los Vengadores', 'Un paladin que busca venganza contra aquellos que han hecho dano a su causa o a sus seres queridos.'),
-- Picaro
( 12, 'Ladron', 'Un picaro experto en el sigilo y el robo, siempre en busca de la proxima gran oportunidad.'),
( 12, 'Asesino', 'Un picaro letal en el combate, entrenado en el arte de eliminar a sus enemigos rapidamente y sin ser detectado.'),
-- Artifice
( 13, 'Alquimista', 'Un artifice que usa la ciencia y la magia para crear pociones y elixires con propiedades extraordinarias.'),
( 13, 'Artifice de guerra', 'Un artifice enfocado en el uso de la ingenieria y la magia para construir poderosas maquinas de guerra.');

--	Razas
INSERT INTO Razas ( NombreRaza, DescripcionRaza, TamanoRaza, VelocidadRaza) VALUES
( 'Humano', 'Versatil y adaptable.', 'Mediano', 30),
( 'Elfo', 'agiles y longevos.', 'Mediano', 40),
( 'Enano', 'Resistentes y tenaces.', 'Mediano', 25),
( 'Mediano', 'Pequenos pero agiles.', 'Pequeno', 25),
( 'Draconido', 'Descendientes de dragones.', 'Mediano', 30),
( 'Gnomo', 'Pequenos y astutos.', 'Pequeno', 25),
( 'Semi-Orco', 'Fuerza bruta y ferocidad.', 'Grande', 30),
( 'Tiefling', 'De ascendencia infernal.', 'Mediano', 35),
( 'Semielfo', 'Agiles y versatiles', 'Mediano', 35)

INSERT INTO EstadisticasRaza (Id_Raza, Fuerza, Destreza, Constitucion, Inteligencia, Sabiduria, Carisma) VALUES
(1, 1, 1, 1, 1, 1, 1), -- Humanos: +1 en todo
(2, 0, 2, 0, 0, 1, 0), -- Elfos: +2 Destreza, +1 Sabiduria
(3, 0, 0, 2, 0, 0, 0), -- Enanos: +2 Constitucion
(4, 0, 2, 0, 0, 0, 0), -- Medianos: +2 Destreza
(5, 2, 0, 0, 0, 0, 1), -- Draconidos: +2 Fuerza, +1 Carisma
(6, 0, 0, 0, 2, 0, 0), -- Gnomos: +2 Inteligencia
(7, 2, 0, 1, 0, 0, 0), -- Semi-Orcos: +2 Fuerza, +1 Constitucion
(8, 0, 0, 0, 1, 0, 2), -- Tieflings: +1 Inteligencia, +2 Carisma
(9, 0, 2, 0, 0, 1, 0) -- Semielfos: +1 Destreza, +1 Sabiduria, +1 Inteligencia

-- Insertar personajes con Id_Personaje
INSERT INTO Personajes (NombrePersonaje, Nivel, Id_Clase, Id_Subclase, Id_Raza, BonusCompetencia) VALUES
('Tareen Stonelog', 3, 13, 27, 3, 2), -- Artifice, Artifice de guerra, raza Enano
('Phoebe Lyre', 3, 13, 27, 5, 2), -- Artifice, Herrero de guerra, raza Draconida
('Meliza', 2, 2, 4, 4, 1), -- Bardo, College of Valor, raza Humano
('Mico Loamir', 1, 5, 10, 8, 2), -- Druida, Circulo de la Tierra, raza Firbolg
('Lydia Blackthorn', 5, 8, 16, 6, 3), -- Guerrero, Maestro de Batalla, raza Semielfo
('Kaelen Dawnstrike', 4, 11, 22, 4, 2),  -- Paladin, Juramento de Devocion, Humano
('Zyra Nightwhisper', 5, 12, 25, 7, 3),  -- Picaro, Asesino, Elfo
('Thorin Ironfist', 3, 1, 1, 3, 2),      -- Barbaro, Berserker, Enano
('Selene Moonshadow', 5, 10, 21, 7, 3),  -- Mago, Ilusion, Elfo
( 'Vex Stormborn', 3, 7, 14, 6, 2),      -- Hechicero, Linaje draconico, Semielfo
( 'Garruk Bearheart', 4, 9, 18, 3, 2),   -- Monje, Puno de Hierro, Enano
( 'Eldrin Starfall', 2, 6, 12, 7, 1),    -- Explorador, Cazador, Elfo
( 'Mira Emberflare', 5, 3, 5, 6, 3),     -- Brujo, Pacto de la Llama Eterna, Semielfo
( 'Lyra Windwhisper', 4, 2, 3, 7, 2) ,    -- Bardo, College of Lore, Elfo
( 'Darius Ironwood', 3, 8, 16, 2, 2),    -- Guerrero, Maestro de Batalla, Mediano
( 'Roland Blackthorn', 3, 11, 23, 6, 2), -- Paladin, Vengadores, Semielfo
( 'Nalia Swiftblade', 2, 12, 24, 2, 1),  -- Picaro, Ladron, Mediano
( 'Korin Thunderfist', 4, 1, 2, 3, 2),   -- Barbaro, Camino del Totem, Enano
( 'Soren Duskrunner', 5, 9, 19, 7, 3),   -- Monje, Camino de la Sombra, Elfo
( 'Isolde Frostbane', 3, 4, 8, 5, 2);    -- Clerigo, Dominio de la Guerra, Tiefling


-- Insertar estadisticas para los personajes
INSERT INTO EstadisticasPersonaje (Id_Personaje, Fuerza, Destreza, Constitucion, Inteligencia, Sabiduria, Carisma) VALUES
(1, 14, 12, 13, 10, 15, 8),  -- Tareen 
(2, 10, 14, 12, 16, 11, 10), -- Phoebe Lyre
(3, 8, 14, 10, 14, 13, 16), -- Meliza
(4, 12, 14, 13, 10, 16, 9),  -- Mico Loamir
(5, 16, 14, 14, 10, 13, 12), -- Lydia Blackthorn
(6, 16, 12, 14, 10, 13, 15),  -- Kaelen Dawnstrike
(7, 10, 16, 12, 14, 11, 13),  -- Zyra Nightwhisper
(8, 17, 14, 15, 8, 10, 9),    -- Thorin Ironfist
(9, 8, 14, 12, 16, 10, 13),   -- Selene Moonshadow
(10, 9, 13, 11, 15, 14, 16),  -- Vex Stormborn
(11, 14, 16, 13, 10, 15, 8),  -- Garruk Bearheart
(12, 11, 15, 13, 12, 14, 10), -- Eldrin Starfall
(13, 8, 12, 11, 14, 10, 17),  -- Mira Emberflare
(14, 16, 12, 14, 10, 13, 11), -- Darius Ironwood
(15, 10, 14, 12, 16, 13, 14), -- Lyra Windwhisper
(16, 14, 10, 13, 8, 12, 16),  -- Roland Blackthorn
(17, 8, 16, 12, 14, 10, 13),  -- Nalia Swiftblade
(18, 17, 14, 15, 8, 12, 10),  -- Korin Thunderfist
(19, 12, 16, 14, 10, 15, 9),  -- Soren Duskrunner
(20, 14, 12, 13, 8, 16, 10);  -- Isolde Frostbane

Go

/*
SELECT * FROM Personajes;
SELECT * FROM EstadisticasPersonaje;

Select P.NombrePersonaje, P.Nivel, C.NombreClase, SC.NombreSubclase, R.NombreRaza
From Personajes P
INNER JOIN Clases C On C.Id_Clase=P.Id_Clase
Inner Join Subclases SC On SC.Id_Subclase = P.Id_Subclase
Inner Join Razas R On R.Id_Raza=P.Id_Raza 
*/




--Procesos Almacenados
Create Procedure PA_ComprobarClases
--Alter Procedure PA_ComprobarClases
AS
BEGIN
	DECLARE @MensajeError NVARCHAR(50)
	IF EXISTS (SELECT * FROM Clases)
	BEGIN 
		SELECT ('true')
	END
	ELSE
	BEGIN
		SET @MensajeError = 'Error: No existe ninguna clase todavia, cree una primero'
		SELECT ('false')
	END
END
EXEC PA_ComprobarClases
GO

Create Procedure PA_ComprobarRazas
--Alter Procedure PA_ComprobarRazas
AS
BEGIN
	DECLARE @MensajeError NVARCHAR(50)
	IF EXISTS (SELECT * FROM Razas)
	BEGIN 
		SELECT ('true')
	END
	ELSE
	BEGIN
		SET @MensajeError = 'Error: No existe ninguna raza todavia, cree una primero'
		SELECT ('false')
	END
END
GO

Create Procedure PA_ComprobarSubclases
--Alter Procedure PA_ComprobarSubclases
AS
BEGIN
	DECLARE @MensajeError NVARCHAR(50)
	IF EXISTS (SELECT * FROM Subclases)
	BEGIN 
		SELECT ('true')
	END
	ELSE
	BEGIN
		SET @MensajeError = 'Error: No existe ninguna subclase todavia, cree una primero'
		SELECT ('false')
	END
END