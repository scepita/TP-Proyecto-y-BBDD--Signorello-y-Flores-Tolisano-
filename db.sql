CREATE DATABASE IF NOT EXISTS asistencia;
USE asistencia;

DROP TABLE IF EXISTS asistencia;
DROP TABLE IF EXISTS curso_materia;
DROP TABLE IF EXISTS alumnos;
DROP TABLE IF EXISTS materias;
DROP TABLE IF EXISTS cursos;

CREATE TABLE cursos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);

CREATE TABLE materias (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);

CREATE TABLE alumnos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  apellido VARCHAR(100),
  curso_id INT,
  FOREIGN KEY (curso_id) REFERENCES cursos(id)
);

CREATE TABLE curso_materia (
  curso_id INT,
  materia_id INT,
  PRIMARY KEY (curso_id, materia_id),
  FOREIGN KEY (curso_id) REFERENCES cursos(id),
  FOREIGN KEY (materia_id) REFERENCES materias(id)
);

CREATE TABLE asistencia (
  id INT AUTO_INCREMENT PRIMARY KEY,
  alumno_id INT,
  curso_id INT,
  materia_id INT, 
  estado ENUM('P', 'A', 'T', 'RA', 'AP') NOT NULL,
  fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (alumno_id) REFERENCES alumnos(id),
  FOREIGN KEY (curso_id) REFERENCES cursos(id),
  FOREIGN KEY (materia_id) REFERENCES materias(id)
);

INSERT INTO cursos (nombre) VALUES
('1° 1ª'), ('1° 2ª'), ('2° 1ª'), ('2° 2ª'),
('3° 1ª'), ('3° 2ª'), ('4° 1ª'), ('4° 2ª');

INSERT INTO materias (nombre) VALUES
('Matemáticas'),
('Lengua y Literatura'),
('Historia'),
('Geografía'),
('Educación Física'),
('Inglés'),
('Programación I'),
('Base de Datos'),
('Redes y Conectividad'),
('Sistemas Operativos'),
('Arquitectura de Computadoras'),
('Lógica Computacional'),
('Diseño Web'),
('Seguridad Informática');

INSERT INTO curso_materia (curso_id, materia_id)
SELECT c.id, m.id FROM cursos c JOIN materias m;

-- CURSO ID 1
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Agustina', 'Balent', 1), ('Guillermina', 'Bonavera', 1), ('Sebastián', 'Signorello', 1), ('Caín', 'Flores', 1), ('Juan Ignacio', 'Findaly', 1),
('Matías', 'Romano', 1), ('Sofía', 'Kimura', 1), ('Tomás', 'Mamani', 1), ('Thomas', 'Quispe', 1), ('Alejo', 'Takeda', 1),
('Mauro', 'Inoue', 1), ('Lucía', 'Chávez', 1), ('Valentino', 'Santoro', 1), ('Julieta', 'Morimoto', 1), ('Lautaro', 'Rossi', 1),
('Camila', 'De Luca', 1), ('Nicolás', 'Quispe Mamani', 1), ('Bianca', 'Taguchi', 1), ('Franco', 'Romero', 1), ('Renzo', 'Fernández', 1),
('Isabella', 'Lee', 1), ('Facundo', 'Román', 1), ('Emma', 'Del Valle', 1), ('Bautista', 'Hirano', 1), ('Milagros', 'Matsuda', 1),
('Benjamín', 'Morales', 1), ('Tiziano', 'Villarreal', 1), ('Catalina', 'Hwang', 1), ('Lucas', 'De Souza', 1), ('Malena', 'Bae', 1),
('Bruno', 'Park', 1), ('Valeria', 'Quinteros', 1), ('Ignacio', 'Sato', 1), ('Elena', 'Moreno', 1), ('Ramiro', 'Yamamoto', 1);

-- CURSO ID 2
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Agustín', 'Rossi', 2), ('Sofía', 'Taguchi', 2), ('Mauro', 'Kwon', 2), ('Lucía', 'Almada', 2), ('Benjamín', 'Romano', 2),
('Camila', 'Santillán', 2), ('Diego', 'Quispe', 2), ('Emma', 'Takeda', 2), ('Federico', 'Mamani', 2), ('Gala', 'Hirano', 2),
('Hernán', 'Bianchi', 2), ('Inés', 'Yoon', 2), ('Julián', 'Martínez', 2), ('Kiara', 'Kawaguchi', 2), ('Lautaro', 'Fernández', 2),
('Martina', 'De Luca', 2), ('Nicolás', 'Watanabe', 2), ('Olivia', 'Ramos', 2), ('Pedro', 'Morimoto', 2), ('Quimey', 'Kobayashi', 2),
('Ramiro', 'Mamani', 2), ('Sara', 'Romero', 2), ('Tomás', 'Pérez', 2), ('Ulises', 'Quispe', 2), ('Valen', 'Morales', 2),
('Wanda', 'Lee', 2), ('Xavier', 'Takeda', 2), ('Yara', 'Castro', 2), ('Zaira', 'Yamamoto', 2), ('Alan', 'Basso', 2),
('Bautista', 'Delgado', 2), ('Carla', 'Kimura', 2), ('Damián', 'Hwang', 2), ('Elena', 'De Souza', 2), ('Facundo', 'Tanaka', 2);

-- CURSO ID 3
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Giuliano', 'Morales', 3), ('Helena', 'Chávez', 3), ('Ismael', 'Hirano', 3), ('Julieta', 'Taguchi', 3), ('Kevin', 'Bonavera', 3),
('Leandro', 'Inoue', 3), ('Milena', 'Kwon', 3), ('Nahuel', 'Romero', 3), ('Ornella', 'Mamani', 3), ('Patricio', 'Bae', 3),
('Queralt', 'Yoon', 3), ('Ramona', 'Kimura', 3), ('Simón', 'Romano', 3), ('Tadeo', 'Takeda', 3), ('Uma', 'Quispe', 3),
('Vicente', 'Del Valle', 3), ('Wendy', 'Matsuda', 3), ('Xavi', 'Román', 3), ('Yamila', 'Kawaguchi', 3), ('Zoe', 'Hwang', 3),
('Adrián', 'Bianchi', 3), ('Bárbara', 'Santoro', 3), ('Cristian', 'Morimoto', 3), ('Daniela', 'Quispe Mamani', 3), ('Ezequiel', 'Taguchi', 3),
('Florencia', 'Lee', 3), ('Gino', 'Watanabe', 3), ('Helena', 'Rossi', 3), ('Iván', 'Romero', 3), ('Jano', 'De Souza', 3);

-- CURSO ID 4
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Karla', 'Kimura', 4), ('Lucio', 'Morales', 4), ('Mora', 'Chávez', 4), ('Nicolás', 'Park', 4), ('Olivia', 'Romano', 4),
('Pablo', 'Hwang', 4), ('Quimey', 'Takeda', 4), ('Romina', 'Bonavera', 4), ('Santiago', 'Taguchi', 4), ('Tiziana', 'Yoon', 4),
('Ulises', 'Rossi', 4), ('Valeria', 'Santoro', 4), ('Walter', 'Mamani', 4), ('Ximena', 'Lee', 4), ('Yago', 'De Souza', 4),
('Zaira', 'Bianchi', 4), ('Alan', 'Romero', 4), ('Brenda', 'Kobayashi', 4), ('Ciro', 'Morimoto', 4), ('Diana', 'Tanaka', 4),
('Emanuel', 'Rossi', 4), ('Flor', 'Matsuda', 4), ('Gonzalo', 'Hirano', 4), ('Helena', 'Román', 4), ('Iván', 'Kimura', 4),
('Jazmín', 'Takeda', 4), ('Kevin', 'Quispe', 4), ('Lucía', 'Bae', 4), ('Matías', 'Yamamoto', 4), ('Nerea', 'Romano', 4);

-- CURSO ID 5
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Oscar', 'Taguchi', 5), ('Pilar', 'Morales', 5), ('Quimey', 'Kimura', 5), ('Ramiro', 'Rossi', 5), ('Sofía', 'Lee', 5),
('Tomás', 'Romero', 5), ('Ulises', 'Santoro', 5), ('Valentina', 'Mamani', 5), ('Walter', 'Takeda', 5), ('Ximena', 'Román', 5),
('Yara', 'Chávez', 5), ('Zoe', 'Kwon', 5), ('Agustina', 'Del Valle', 5), ('Benjamín', 'De Souza', 5), ('Camila', 'Yoon', 5),
('Delfina', 'Quispe', 5), ('Emilia', 'Park', 5), ('Franco', 'Tanaka', 5), ('Gala', 'Morimoto', 5), ('Héctor', 'Bonavera', 5),
('Isabela', 'Kawaguchi', 5), ('Julián', 'Ramos', 5), ('Kiara', 'Morales', 5), ('Lautaro', 'Romero', 5), ('Martina', 'Yamamoto', 5),
('Nicolás', 'Takeda', 5), ('Olivia', 'Bianchi', 5), ('Pablo', 'Hirano', 5), ('Ramona', 'Quispe Mamani', 5), ('Sara', 'Romano', 5);

-- CURSO ID 6
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Tadeo', 'Kwon', 6), ('Ulises', 'Lee', 6), ('Valen', 'Hirano', 6), ('Walter', 'Kimura', 6), ('Ximena', 'Román', 6),
('Yara', 'Takeda', 6), ('Zoe', 'Quispe', 6), ('Alan', 'Morimoto', 6), ('Belén', 'Taguchi', 6), ('Ciro', 'Romero', 6),
('Danna', 'Mamani', 6), ('Ezequiel', 'Santoro', 6), ('Florencia', 'Bonavera', 6), ('Gonzalo', 'Yamamoto', 6), ('Helena', 'Lee', 6),
('Iván', 'Romero', 6), ('Julieta', 'De Souza', 6), ('Kevin', 'Kawaguchi', 6), ('Lucía', 'Park', 6), ('Martín', 'Chávez', 6),
('Nerea', 'Inoue', 6), ('Oscar', 'Morimoto', 6), ('Pilar', 'Yoon', 6), ('Quimey', 'Takeda', 6), ('Ramiro', 'Rossi', 6),
('Santiago', 'Romano', 6), ('Tiziana', 'Morales', 6), ('Ulises', 'Taguchi', 6), ('Valeria', 'Tanaka', 6), ('Walter', 'Quispe', 6);

-- CURSO ID 7
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Xavi', 'Mamani', 7), ('Yago', 'Takeda', 7), ('Zaira', 'Román', 7), ('Agustín', 'Kimura', 7), ('Bárbara', 'Park', 7),
('Camilo', 'Romero', 7), ('Delfina', 'Lee', 7), ('Elías', 'Kawaguchi', 7), ('Fiona', 'Romano', 7), ('Gonzalo', 'Chávez', 7),
('Helena', 'Bonavera', 7), ('Iván', 'De Souza', 7), ('Jazmín', 'Morimoto', 7), ('Kevin', 'Rossi', 7), ('Lara', 'Hirano', 7),
('Matías', 'Santoro', 7), ('Nerea', 'Matsuda', 7), ('Oscar', 'Kwon', 7), ('Pilar', 'Bae', 7), ('Quimey', 'Romero', 7),
('Rocío', 'Taguchi', 7), ('Santino', 'Takeda', 7), ('Tiziana', 'Román', 7), ('Ulises', 'Mamani', 7), ('Valentina', 'Morales', 7),
('Walter', 'Romero', 7), ('Ximena', 'Kimura', 7), ('Yara', 'Yoon', 7), ('Zoe', 'Park', 7), ('Agustina', 'Hwang', 7);

-- CURSO ID 8
INSERT INTO alumnos (nombre, apellido, curso_id) VALUES
('Benjamín', 'Morimoto', 8), ('Camila', 'Santoro', 8), ('Delfina', 'Lee', 8), ('Ezequiel', 'Takeda', 8), ('Franco', 'Romero', 8),
('Gala', 'Chávez', 8), ('Hugo', 'Mamani', 8), ('Isabella', 'Yoon', 8), ('Julián', 'Taguchi', 8), ('Kiara', 'De Souza', 8),
('Lautaro', 'Kimura', 8), ('Martina', 'Morales', 8), ('Nicolás', 'Bae', 8), ('Olivia', 'Román', 8), ('Pablo', 'Rossi', 8),
('Ramona', 'Kawaguchi', 8), ('Sara', 'Hirano', 8), ('Tadeo', 'Romero', 8), ('Uma', 'Tanaka', 8), ('Vicente', 'Inoue', 8),
('Wanda', 'Morimoto', 8), ('Xavi', 'Romano', 8), ('Yamila', 'Quispe', 8), ('Zoe', 'Takeda', 8), ('Agustina', 'Del Valle', 8),
('Guillermina', 'Kimura', 8), ('Sebastián', 'Bonavera', 8), ('Caín', 'Park', 8), ('Juan Ignacio', 'Mamani', 8), ('Matías', 'Romero', 8);
