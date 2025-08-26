//questao 1
CREATE DATABASE Escola;
GO

USE Escola;
GO


CREATE TABLE Alunos (
    IdAluno INT PRIMARY KEY,
    Nome VARCHAR(100),
    DataNascimento DATE
);

CREATE TABLE Notas (
    IdNota INT PRIMARY KEY,
    IdAluno INT,
    Disciplina VARCHAR(100),
    Nota DECIMAL(5,2),
    FOREIGN KEY (IdAluno) REFERENCES Alunos(IdAluno)
);


INSERT INTO Alunos (IdAluno, Nome, DataNascimento) VALUES
(1, 'João Silva', '2005-04-15'),
(2, 'Maria Oliveira', '2006-08-21'),
(3, 'Carlos Pereira', '2005-12-30'),
(4, 'Ana Costa', '2006-01-10');


INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES
(1, 1, 'Matemática', 8.5),
(2, 1, 'Português', 7.0),
(3, 2, 'Matemática', 9.0),
(4, 2, 'Português', 8.0),
(5, 3, 'Matemática', 6.5),
(6, 3, 'Português', 5.5);

SELECT A.IdAluno, A.Nome, N.Disciplina, N.Nota
FROM Alunos A
LEFT JOIN Notas N ON A.IdAluno = N.IdAluno
ORDER BY A.Nome, N.Disciplina;

SELECT Disciplina, AVG(Nota) AS MediaNotas
FROM Notas
GROUP BY Disciplina
ORDER BY Disciplina;

SELECT A.IdAluno, A.Nome, AVG(N.Nota) AS MediaAluno
FROM Alunos A
JOIN Notas N ON A.IdAluno = N.IdAluno
GROUP BY A.IdAluno, A.Nome
HAVING AVG(N.Nota) > 7
ORDER BY MediaAluno DESC;

SELECT A.IdAluno, A.Nome
FROM Alunos A
LEFT JOIN Notas N ON A.IdAluno = N.IdAluno
WHERE N.IdNota IS NULL;

























//questao 2

CREATE DATABASE Cinema;
GO

USE Cinema;
GO


CREATE TABLE Filmes (
    IdFilme INT PRIMARY KEY,
    Titulo VARCHAR(100),
    Genero VARCHAR(50),
    Ano INT
);


CREATE TABLE Sessoes (
    IdSessao INT PRIMARY KEY,
    IdFilme INT,
    Data DATE,
    Hora TIME,
    FOREIGN KEY (IdFilme) REFERENCES Filmes(IdFilme)
);

INSERT INTO Filmes (IdFilme, Titulo, Genero, Ano) VALUES
(1, 'Missão Impossível', 'Ação', 2023),
(2, 'Vingadores: Ultimato', 'Ação', 2019),
(3, 'O Poderoso Chefão', 'Drama', 1972),
(4, 'Top Gun: Maverick', 'Ação', 2022),
(5, 'Coringa', 'Drama', 2019);

INSERT INTO Sessoes (IdSessao, IdFilme, Data, Hora) VALUES
(1, 1, '2025-08-20', '19:00'),
(2, 1, '2025-08-21', '21:00'),
(3, 2, '2025-08-19', '18:00'),
(4, 3, '2025-08-22', '20:00'),
(5, 4, '2025-08-23', '22:00');

SELECT *
FROM Filmes
WHERE Genero = 'Ação';

SELECT S.IdSessao, F.Titulo, F.Ano, S.Data, S.Hora
FROM Sessoes S
JOIN Filmes F ON S.IdFilme = F.IdFilme
WHERE F.Ano > 2020
ORDER BY S.Data, S.Hora;

SELECT F.Titulo, COUNT(S.IdSessao) AS TotalSessoes
FROM Filmes F
LEFT JOIN Sessoes S ON F.IdFilme = S.IdFilme
GROUP BY F.Titulo
ORDER BY TotalSessoes DESC;

SELECT F.Titulo, S.Data, S.Hora
FROM Sessoes S
JOIN Filmes F ON S.IdFilme = F.IdFilme
ORDER BY S.Data, S.Hora;
























//questao 3
CREATE DATABASE Hospital;
GO


USE Hospital;
GO


CREATE TABLE Pacientes (
    IdPaciente INT PRIMARY KEY,
    Nome VARCHAR(100),
    DataNascimento DATE
);


CREATE TABLE Consultas (
    IdConsulta INT PRIMARY KEY,
    IdPaciente INT,
    DataConsulta DATE,
    Medico VARCHAR(100),
    FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente)
);


INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES
(1, 'João da Silva', '1980-01-15'),
(2, 'Maria Oliveira', '1975-09-22'),
(3, 'Carlos Santos', '1990-03-10'),
(4, 'Ana Costa', '1965-07-30'); 


INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES
(1, 1, '2025-08-10', 'Dr. José'),
(2, 2, '2025-08-10', 'Dr. Ana'),
(3, 3, '2025-08-11', 'Dr. José'),
(4, 1, '2025-08-12', 'Dr. Ana');


PRINT '1. Pacientes atendidos por Dr. José:';
SELECT DISTINCT P.IdPaciente, P.Nome, C.Medico
FROM Pacientes P
JOIN Consultas C ON P.IdPaciente = C.IdPaciente
WHERE C.Medico = 'Dr. José'
ORDER BY P.Nome;


PRINT '2. Total de consultas por dia:';
SELECT DataConsulta, COUNT(*) AS TotalConsultas
FROM Consultas
GROUP BY DataConsulta
ORDER BY DataConsulta;


PRINT '3. Pacientes sem nenhuma consulta:';
SELECT P.IdPaciente, P.Nome
FROM Pacientes P
LEFT JOIN Consultas C ON P.IdPaciente = C.IdPaciente
WHERE C.IdConsulta IS NULL;


PRINT '4. Paciente mais velho:';
SELECT TOP 1 IdPaciente, Nome, DataNascimento
FROM Pacientes
ORDER BY DataNascimento ASC;




//Questao 4


CREATE TABLE Albuns (
    IdAlbum INT PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100),
    Artista NVARCHAR(100),
    AnoLancamento INT
);

CREATE TABLE Musicas (
    IdMusica INT PRIMARY KEY IDENTITY(1,1),
    IdAlbum INT FOREIGN KEY REFERENCES Albuns(IdAlbum),
    Titulo NVARCHAR(100),
    DuracaoSegundos INT
);



INSERT INTO Albuns (Nome, Artista, AnoLancamento) VALUES
('Thriller', 'Michael Jackson', 1982),
('Back in Black', 'AC/DC', 1980),
('Abbey Road', 'The Beatles', 1969);

INSERT INTO Musicas (IdAlbum, Titulo, DuracaoSegundos) VALUES
(1, 'Wanna Be Startin\' Somethin\'', 362),
(1, 'Thriller', 357),
(1, 'Beat It', 258),
(2, 'Hells Bells', 312),
(2, 'Back in Black', 255),
(3, 'Come Together', 259),
(3, 'Something', 182),
(3, 'Here Comes the Sun', 185);



SELECT 
    M.IdMusica,
    M.Titulo,
    M.DuracaoSegundos
FROM 
    Musicas M
JOIN 
    Albuns A ON M.IdAlbum = A.IdAlbum
WHERE 
    A.Nome = 'Thriller'; 



SELECT 
    A.Artista,
    COUNT(M.IdMusica) AS TotalMusicas
FROM 
    Albuns A
JOIN 
    Musicas M ON A.IdAlbum = M.IdAlbum
GROUP BY 
    A.Artista
ORDER BY 
    TotalMusicas DESC;



SELECT TOP 1
    A.Nome AS NomeAlbum,
    A.Artista,
    SUM(M.DuracaoSegundos) AS DuracaoTotal
FROM 
    Albuns A
JOIN 
    Musicas M ON A.IdAlbum = M.IdAlbum
GROUP BY 
    A.Nome, A.Artista
ORDER BY 
    DuracaoTotal DESC;



SELECT 
    IdMusica,
    Titulo,
    DuracaoSegundos
FROM 
    Musicas
WHERE 
    DuracaoSegundos > 300;


 







//questao 5


CREATE TABLE Motoristas (
    IdMotorista INT PRIMARY KEY,
    Nome NVARCHAR(100),
    CNH NVARCHAR(50)
);

CREATE TABLE Viagens (
    IdViagem INT PRIMARY KEY,
    IdMotorista INT,
    Origem NVARCHAR(100),
    Destino NVARCHAR(100),
    Data DATE,
    DistanciaKm FLOAT,
    FOREIGN KEY (IdMotorista) REFERENCES Motoristas(IdMotorista)
);


INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES
(1, 'João Silva', '123456789'),
(2, 'Maria Santos', '987654321'),
(3, 'Carlos Pereira', '456789123');

INSERT INTO Viagens (IdViagem, IdMotorista, Origem, Destino, Data, DistanciaKm) VALUES
(1, 1, 'São Paulo', 'Rio de Janeiro', '2024-01-10', 430),
(2, 1, 'Rio de Janeiro', 'Belo Horizonte', '2024-01-15', 520),
(3, 2, 'Curitiba', 'Porto Alegre', '2024-01-20', 440),
(4, 2, 'Porto Alegre', 'Florianópolis', '2024-01-22', 300);


SELECT IdViagem, Origem, Destino, Data, DistanciaKm
FROM Viagens
WHERE IdMotorista = 1;


SELECT m.Nome, ISNULL(SUM(v.DistanciaKm), 0) AS DistanciaTotal
FROM Motoristas m
LEFT JOIN Viagens v ON m.IdMotorista = v.IdMotorista
GROUP BY m.Nome;

SELECT IdViagem, IdMotorista, Origem, Destino, Data, DistanciaKm
FROM Viagens
WHERE DistanciaKm > 500;


SELECT m.IdMotorista, m.Nome, m.CNH
FROM Motoristas m
LEFT JOIN Viagens v ON m.IdMotorista = v.IdMotorista
WHERE v.IdViagem IS NULL;













