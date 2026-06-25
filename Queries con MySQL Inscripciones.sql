USE mydb;



INSERT INTO estudiantes (nombre, edad) VALUES
('Gojo', 21),
('Howl', 23),
('Toji', 20),
('Sesshomaru', 25),
('Higuruma', 22);


INSERT INTO cursos (nombre, duracion) VALUES
('Programación en Java', '40 horas'),
('Bases de Datos MySQL', '30 horas'),
('Desarrollo Web con Frontend', '50 horas'),
('Introducción a Spring Boot', '25 horas');

INSERT INTO inscripciones (id_estudiante, id_curso) VALUES
(1, 2), (1, 4), 
(2, 1), (2, 2), 
(3, 1), (3, 3), 
(4, 3), (4, 4); 



SELECT 
    e.nombre AS estudiante, 
    c.nombre AS curso
FROM estudiantes e
INNER JOIN inscripciones i ON e.id = i.id_estudiante
INNER JOIN cursos c ON i.id_curso = c.id;


SELECT 
    e.id, 
    e.nombre, 
    e.edad
FROM estudiantes e
INNER JOIN inscripciones i ON e.id = i.id_estudiante
INNER JOIN cursos c ON i.id_curso = c.id
WHERE c.nombre = 'Bases de Datos MySQL';


SELECT 
    c.id, 
    c.nombre AS curso, 
    c.duracion
FROM cursos c
INNER JOIN inscripciones i ON c.id = i.id_curso
INNER JOIN estudiantes e ON i.id_estudiante = e.id
WHERE e.nombre = 'Gojo';



SELECT 
    c.nombre AS curso, 
    COUNT(i.id_estudiante) AS total_estudiantes
FROM cursos c
LEFT JOIN inscripciones i ON c.id = i.id_curso
GROUP BY c.id, c.nombre;


SELECT 
    e.id, 
    e.nombre, 
    e.edad
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL;