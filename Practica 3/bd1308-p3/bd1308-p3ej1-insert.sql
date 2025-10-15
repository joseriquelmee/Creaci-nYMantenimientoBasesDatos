/*
Asignatura: Bases de Datos 
Curso: 2023/24
Convocatoria: junio

Practica: P3. Definicion y Modificacion de Datos en SQL

Usuario de prácticas:bd1308
Alumnos:
    José Riquelme Flores
    Alfonso Giménez Matea

*/

-- EJERCICIO 1. Insertar filas en TODAS las tablas del esquema

-- Borrado de tablas, para ejecucion repetida

/* inserta aqui sentencias DELETE de las tablas
   en el orden inverso al de insercion
   Si surgen problemas con el ciclo referencial,
   solucionalo de igual modo que en la insercion
*/

-- departamentos 
-- columna "cuantos_profesores" a 0. Se actualiza al final

INSERT INTO departamento(siglas, nombre, cuantos_profesores) 
  VALUES('DIS', 'Informatica y Sistemas', 0);
INSERT INTO departamento(siglas, nombre, cuantos_profesores)
  VALUES('DITEC', 'Ingenieria y Tecnologia de Computadores', 0);
INSERT INTO departamento(siglas, nombre, cuantos_profesores)
  VALUES('DIIC', 'Ingenieria de la Informacion y las Comunicaciones',0);
INSERT INTO departamento(siglas, nombre, cuantos_profesores)
  VALUES('DMA', 'Matematicas',0);
INSERT INTO departamento(siglas, nombre, cuantos_profesores)
  VALUES('DFIS', 'Fisica', 0); 
INSERT INTO departamento(siglas, nombre, cuantos_profesores)
  VALUES('DOEF', 'Organizacion de Empresas y Finanzas', 0);
INSERT INTO departamento(siglas, nombre, cuantos_profesores)
  VALUES('DEME', 'Electromagnetismo y Electronica', 0);
INSERT INTO departamento(siglas, nombre, cuantos_profesores)
  VALUES('DEIO', 'Estadistica e Investigacion Operativa', 0);

ALTER TABLE profesor
    DISABLE CONSTRAINT prof_fk_asig;

-- profesores
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('12345678F', 'Florencio', 'floren@um.es', 'TEU', 'DIS', '1895', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('22222222S', 'Saturnino', 'satur@um.es', 'TU', 'DIS', '1888', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('11223344E', 'Eufemia', 'eufe@um.es', 'CU', 'DIIC', '1896', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('55566677A', 'Apolonia', 'apo@um.es', 'CEU', 'DMA', '1885', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('88899900V', 'Volantina', 'vola@um.es', 'AYD', 'DIS', '1903', 9);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('66778899L', 'Leocadia', 'leoc@um.es', 'ASO', 'DITEC', '1904', 9);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('33445566P', 'Patrocinio', 'patro@um.es', 'TEU', 'DIIC', '1901', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('55555555G', 'Gumersindo', 'gumer@um.es', 'TU', 'DITEC', '1893', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('77889900L', 'Leoncio', 'leon@um.es', 'CU', 'DMA', '1890', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('88990011P', 'Primulo', 'primu@um.es', 'TEU', 'DOEF', '1894', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('00112233N', 'Nicanora', 'nica@um.es', 'ASO', 'DEIO', '1576', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('33333333E', 'Eufrosia', 'eufro@um.es', 'TU', 'DIIC', '1896', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('44444444H', 'Hermenegildo', 'herme@um.es', 'TEU', 'DITEC', '1899', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('00011122A', 'Abundio', 'abun@um.es', 'AYD', 'DEIO', '1576', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('88899922A', 'Anacleudo', 'anac@um.es', 'ASO', 'DIS', '1903', 2);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('22334455B', 'Bonifacia', 'boni@um.es', 'TU', 'DIS', '1888', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('44455566I', 'Ilegarda', 'ile@um.es', 'CD', 'DEIO', '1891', 9 );
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('99900011T', 'Torcuato', 'torcu@um.es', 'CD', 'DEME', '1630', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('77788899V', 'Venancia', 'venan@um.es', 'AYD', 'DFIS', '1887', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('88899922F', 'Ferdinando', 'ferdi@um.es', 'AYD', 'DIS', '1903', 2);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('77788800M', 'Merisanto', 'meris@um.es', 'ASO', 'DEME', '1610', 2);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('11222333L', 'Leovigilda', 'leov@um.es', 'CU', 'DOEF', '1894', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('99001122T', 'Traciela', 'graci@um.es', 'TU', 'DITEC', '1898', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('99223344L', 'Lucanora', 'luca@um.es', 'AYD', 'DOEF', '1916', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('99112233B', 'Bernardina', 'berna@um.es', 'AYD', 'DOEF', '1894', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('55555555H', 'Honorata', 'hono@um.es', 'ASO', 'DIIC', '1902', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('33445566V', 'Venancino', 'vena@um.es', 'ASO', 'DIS', '1897', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('99334455R', 'Recaredo', 'reca@um.es', 'AYD', 'DOEF', '1916', 3); 
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('23456789G', 'Gerundina', 'geru@um.es', 'ASO', 'DIS', '1895', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('88899911A', 'Amarindo', 'amari@um.es', 'AYD', 'DIS', '1903', 3);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('44556677J', 'Jurendiano', 'jure@um.es', 'ASO', 'DIS', '1897', 2);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('00001111J', 'Jarandina', 'jara@um.es', 'TU', 'DFIS', '1620', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('99221100S', 'Segundino', 'segu@um.es', 'ASO', 'DITEC', '1600', 6);
INSERT INTO profesor (dni, nombre, email, categoria, departamento, asignatura, creditos)
  VALUES('00022233C', 'Calexico', 'calex@um.es', 'ASO', 'DMA', '1890', 6);

-- ASIGNATURAS 

-- DIS

INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1895', 'Algoritmos y Estructuras de Datos', 0, 'DIS', '12345678F', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1903', 'Bases de Datos', 2, 'DIS', '88899900V', '1895');
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1888', 'Introduccion a la Programacion', 1, 'DIS', '22222222S', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1897', 'Programacion Orientada a Objetos', 1, 'DIS', '33445566V', '1888');

--DIIC
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1896', 'Automatas y Lenguajes Formales', 1, 'DIIC', '11223344E', '1888' );
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1901','Programacion Concurrente y Distribuida', 2, 'DIIC', '33445566P', '1888');
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1902', 'Compiladores', 2, 'DIIC', '55555555H', '1888');

--DITEC
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1898', 'Introduccion a los Sistemas Operativos', 1, 'DITEC', '99001122T', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1600', 'Introduccion a la Informatica', 1, 'DITEC', '99221100S', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1904', 'Redes de Comunicaciones', 2, 'DITEC', '66778899L', '1898');
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1893', 'Estructura y Tecnologia de Computadores', 2, 'DITEC', '55555555G', '1600');
  INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1899', 'Estructura de Computadores II', 1, 'DITEC', '44444444H', '1893');

--DMA
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1885', 'Algebra y Matematica Discreta', 1, 'DMA', '55566677A', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1890', 'Calculo', 2, 'DMA', '77889900L', NULL);

-- DEME
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1610', 'Electronica Analogica', 1, 'DEME', '77788800M', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1630', 'Electronica Digital', 2, 'DEME', '99900011T', '1610');
  
-- DFIS
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1887', 'Fundamentos Fisicos de la Informatica', 1, 'DFIS', '77788899V', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1620', 'Fisica aplicada a la Informatica', 2, 'DFIS', '00001111J', '1893');

-- DEIO
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1576', 'Elementos de Probabilidad y Estadistica',1,'DEIO', '00022233C', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1891', 'Estadistica Computacional', 2, 'DEIO', '44455566I', '1576');

-- DOEF
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1894', 'Gest de Organizaciones y Habilidades Profesionales', 2, 'DOEF', '11222333L', NULL);
INSERT INTO asignatura (codigo, nombre, cuatrimestre, departamento, coordinador, prerrequisito)
  VALUES ('1916', 'Destrezas Profesionales de la Ing Informatica', 0, 'DOEF', '99334455R', NULL);


ALTER TABLE profesor
    ENABLE CONSTRAINT prof_fk_asig;

-- aulas
-- columna "puestos_examen" inicializada a 0. Se calcula al final

INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('A.01', 'Aula Magna', 150, 0, 'Aulario Norte');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('A01', 'Aula Principal', 210, 0, 'Aulario Blanco');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('C.01', 'Aula Conferencias', 180, 0, 'Aulario Norte');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('A.02', NULL, 60, 0, 'Aulario Norte');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('A02', NULL, 50, 0, 'Aulario Blanco');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('0.02', 'Salon de Grados', 100, 0, 'FIUM');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('B.01', NULL, 120, 0, 'Aulario Norte');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('B01', 'Sala de Estudio 1', 50, 0, 'Aulario Blanco');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('2.02', NULL, 90, 0, 'FIUM');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('2.01', NULL, 90, 0, 'FIUM');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('A.03', NULL, 100, 0, 'Aulario Norte');
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('B.02', NULL, 40, 0, 'Aulario Norte');  
INSERT INTO aula (codigo, nombre, capacidad, puestos_examen, centro) 
  VALUES ('B.04', NULL, 30, 0, 'Aulario Norte');

-- Examenes
  -- curso 2021/22
    -- convocatoria JULIO
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1899', '2021/22', 'Julio', TO_DATE('01/7/2022 9:30','DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1893', '2021/22', 'Julio', TO_DATE('01/7/2022 16:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1885', '2021/22', 'Julio', TO_DATE('02/07/2022 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1896', '2021/22', 'Julio', TO_DATE('03/07/2022 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1895', '2021/22', 'Julio', TO_DATE('04/07/2022 16:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1904', '2021/22', 'Julio', TO_DATE('05/07/2022 15:30',' DD/MM/YYYY HH24:MI'), 210);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1916', '2021/22', 'Julio', TO_DATE('07/07/2022 16:00',' DD/MM/YYYY HH24:MI'), 60);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1888', '2021/22', 'Julio', TO_DATE('08/07/2022 9:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1903', '2021/22', 'Julio', TO_DATE('09/07/2022 9:30',' DD/MM/YYYY HH24:MI'), 240);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1901', '2021/22', 'Julio', TO_DATE('10/07/2022 16:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1898', '2021/22', 'Julio', TO_DATE('11/07/2022 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1897', '2021/22', 'Julio', TO_DATE('12/07/2022 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1902', '2021/22', 'Julio', TO_DATE('14/07/2022 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1890', '2021/22', 'Julio', TO_DATE('14/07/2022 15:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1891', '2021/22', 'Julio', TO_DATE('15/07/2022 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1887', '2021/22', 'Julio', TO_DATE('02/07/2022 16:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1600', '2021/22', 'Julio', TO_DATE('06/07/2022 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1610', '2021/22', 'Julio', TO_DATE('03/07/2022 17:00',' DD/MM/YYYY HH24:MI'), 120);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1630', '2021/22', 'Julio', TO_DATE('04/07/2022 10:15',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1620', '2021/22', 'Julio', TO_DATE('05/07/2022 09:30',' DD/MM/YYYY HH24:MI'), 120); 
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1576', '2021/22', 'Julio', TO_DATE('06/07/2022 15:45',' DD/MM/YYYY HH24:MI'), 120);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1894', '2021/22', 'Julio', TO_DATE('07/07/2022 10:30',' DD/MM/YYYY HH24:MI'), 180); 
  
  -- curso 2022/23
    -- convocatoria ENERO
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1899', '2022/23', 'Enero', TO_DATE('01/01/2023 9:30','DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1893', '2022/23', 'Enero', TO_DATE('01/01/2023 16:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1885', '2022/23', 'Enero', TO_DATE('02/01/2023 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1896', '2022/23', 'Enero', TO_DATE('03/01/2023 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1895', '2022/23', 'Enero', TO_DATE('04/01/2023 16:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1904', '2022/23', 'Enero', TO_DATE('05/01/2023 15:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1916', '2022/23', 'Enero', TO_DATE('07/01/2023 16:00',' DD/MM/YYYY HH24:MI'), 60);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1888', '2022/23', 'Enero', TO_DATE('08/01/2023 9:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1903', '2022/23', 'Enero', TO_DATE('09/01/2023 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1901', '2022/23', 'Enero', TO_DATE('10/01/2023 16:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1898', '2022/23', 'Enero', TO_DATE('11/01/2023 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1897', '2022/23', 'Enero', TO_DATE('12/01/2023 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1902', '2022/23', 'Enero', TO_DATE('14/01/2023 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1890', '2022/23', 'Enero', TO_DATE('14/01/2023 15:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1891', '2022/23', 'Enero', TO_DATE('15/01/2023 9:30',' DD/MM/YYYY HH24:MI'), 150);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1887', '2022/23', 'Enero', TO_DATE('16/01/2023 16:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1600', '2022/23', 'Enero', TO_DATE('06/01/2023 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1610', '2022/23', 'Enero', TO_DATE('03/01/2023 17:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1630', '2022/23', 'Enero', TO_DATE('04/01/2023 10:15',' DD/MM/YYYY HH24:MI'), 90);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1620', '2022/23', 'Enero', TO_DATE('05/01/2023 09:30',' DD/MM/YYYY HH24:MI'), 130); 
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1576', '2022/23', 'Enero', TO_DATE('06/01/2023 15:45',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1894', '2022/23', 'Enero', TO_DATE('07/01/2023 10:30',' DD/MM/YYYY HH24:MI'), 60); 
    
    -- convocatoria JUNIO
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1899', '2022/23', 'Junio', TO_DATE('27/05/2023 9:30','DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1893', '2022/23', 'Junio', TO_DATE('27/05/2023 16:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1885', '2022/23', 'Junio', TO_DATE('28/05/2023 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1896', '2022/23', 'Junio', TO_DATE('29/05/2023 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1895', '2022/23', 'Junio', TO_DATE('30/05/2023 16:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1904', '2022/23', 'Junio', TO_DATE('31/05/2023 15:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1916', '2022/23', 'Junio', TO_DATE('07/06/2023 16:00',' DD/MM/YYYY HH24:MI'), 75);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1888', '2022/23', 'Junio', TO_DATE('08/06/2023 9:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1903', '2022/23', 'Junio', TO_DATE('09/06/2023 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1901', '2022/23', 'Junio', TO_DATE('10/06/2023 16:00',' DD/MM/YYYY HH24:MI'), 150);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1898', '2022/23', 'Junio', TO_DATE('11/06/2023 10:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1897', '2022/23', 'Junio', TO_DATE('11/06/2023 16:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1902', '2022/23', 'Junio', TO_DATE('12/06/2023 9:30',' DD/MM/YYYY HH24:MI'), 240);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1890', '2022/23', 'Junio', TO_DATE('12/06/2023 15:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1891', '2022/23', 'Junio', TO_DATE('13/06/2023 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1887', '2022/23', 'Junio', TO_DATE('13/06/2023 16:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1600', '2022/23', 'Junio', TO_DATE('06/06/2023 9:30',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1610', '2022/23', 'Junio', TO_DATE('03/06/2023 17:00',' DD/MM/YYYY HH24:MI'), 180);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1630', '2022/23', 'Junio', TO_DATE('04/06/2023 10:15',' DD/MM/YYYY HH24:MI'), 90);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1620', '2022/23', 'Junio', TO_DATE('05/06/2023 09:30',' DD/MM/YYYY HH24:MI'), 120); 
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1576', '2022/23', 'Junio', TO_DATE('06/06/2023 15:45',' DD/MM/YYYY HH24:MI'), 120);
INSERT INTO examen (asignatura, curso, convocatoria, fecha_hora, duracion)
  VALUES ('1894', '2022/23', 'Junio', TO_DATE('07/06/2023 10:30',' DD/MM/YYYY HH24:MI'), 90); 


-- Asignacion de aulas a examenes
-- Julio 2021/22
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('0.02', '1899', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.02', '1899', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1893', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1885', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1896', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1895', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.01', '1904', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.02', '1904', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1600', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('C.01', '1916', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1888', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1888', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1888', '2021/22', 'Julio');  
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1903', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1903', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1901', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1898', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1897', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1897', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1897', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1902', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1902', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('C.01', '1890', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('0.02', '1891', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1887', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('C.01', '1600', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1620', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1576', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1894', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1630', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1630', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.02', '1610', '2021/22', 'Julio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.01', '1610', '2021/22', 'Julio');
  
-- Enero curso 2022/23
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1899', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1893', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1885', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('C.01', '1896', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('B.01', '1895', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1904', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1904', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1600', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1600', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1916', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1888', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1888', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1888', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.02', '1903', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('0.02', '1901', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1898', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A.01', '1897', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A.02', '1897', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A.03', '1897', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B.01', '1897', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1902', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1902', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('C.01', '1890', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('B.01', '1890', '2022/23', 'Enero');  
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('B.01', '1891', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1887', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1887', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('B.01', '1600', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1630', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.02', '1576', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('0.02', '1894', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1610', '2022/23', 'Enero');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1620', '2022/23', 'Enero'); 

-- Junio curso 2022/23
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1899', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A02', '1893', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('B.01', '1885', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1896', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1895', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1895', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('C.01', '1904', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('B.01', '1904', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1904', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1904', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1600', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1916', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A02', '1888', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A.01', '1903', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A.02', '1903', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A.03', '1903', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B.01', '1903', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.02', '1901', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'B01', '1898', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('0.02', '1897', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('C.01', '1902', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1902', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('B.01', '1902', '2022/23', 'Junio');  
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1890', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1890', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1890', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ( 'A01', '1891', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.01', '1887', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('2.02', '1600', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1894', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1576', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1576', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1620', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.02', '1630', '2022/23', 'Junio');
INSERT INTO aula_examen (aula, asignatura, curso, convocatoria)
  VALUES ('A.03', '1610', '2022/23', 'Junio');


-- Vigilancias de examen
-- 2021/22 Julio
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99221100S', '1899', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('66778899L', '1899', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555G', '1899', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44444444H', '1899', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44444444H', '1893', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77889900L', '1885', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('11223344E', '1896', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('12345678F', '1895', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555G', '1904', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99221100S', '1904', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99221100S', '1600', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99001122T', '1600', '2021/22', 'Julio');  
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99223344L', '1916', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88990011P', '1916', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22222222S', '1888', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44556677J', '1888', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899911A', '1888', '2021/22', 'Julio');  
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899900V', '1903', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899911A', '1903', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33445566P', '1901', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99001122T', '1898', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22334455B', '1897', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899900V', '1897', '2021/22', 'Julio'); 
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899911A', '1897', '2021/22', 'Julio'); 
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33333333E', '1902', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555H', '1902', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55566677A', '1890', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44455566I', '1891', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77788899V', '1887', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77788800M', '1610', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99900011T', '1610', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00001111J', '1620', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('11222333L', '1894', '2021/22', 'Julio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99900011T', '1630', '2021/22', 'Julio');  
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77788800M', '1630', '2021/22', 'Julio');  
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00011122A', '1576', '2021/22', 'Julio');

-- 2022/23 Enero
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('66778899L', '1899', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44444444H', '1893', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77889900L', '1885', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('11223344E', '1896', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('12345678F', '1895', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555G', '1904', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('66778899L', '1904', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44444444H', '1600', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555G', '1600', '2022/23', 'Enero'); 
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99221100S', '1600', '2022/23', 'Enero'); 
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88990011P', '1916', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22222222S', '1888', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22334455B', '1888', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899911A', '1888', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899900V', '1903', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33445566P', '1901', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99001122T', '1898', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22334455B', '1897', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899911A', '1897', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44556677J', '1897', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33445566V', '1897', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555H', '1902', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33333333E', '1902', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55566677A', '1890', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00022233C', '1890', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44455566I', '1891', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00001111J', '1887', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77788899V', '1887', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99900011T', '1610', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00001111J', '1620', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('11222333L', '1894', '2022/23', 'Enero');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99900011T', '1630', '2022/23', 'Enero');  
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00011122A', '1576', '2022/23', 'Enero');  

-- 2022/23 Junio
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('66778899L', '1899', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44444444H', '1893', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77889900L', '1885', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('11223344E', '1896', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('12345678F', '1895', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22334455B', '1895', '2022/23', 'Junio'); 
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555G', '1904', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('66778899L', '1904', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99221100S', '1904', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99001122T', '1904', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99221100S', '1600', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99001122T', '1600', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88990011P', '1916', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22222222S', '1888', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899900V', '1903', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('12345678F', '1903', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22222222S', '1903', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('88899922F', '1903', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33445566P', '1901', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99001122T', '1898', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('22334455B', '1897', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33333333E', '1902', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55555555H', '1902', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('33445566P', '1902', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('55566677A', '1890', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('77889900L', '1890', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00022233C', '1890', '2022/23', 'Junio'); 
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44455566I', '1891', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00001111J', '1887', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99900011T', '1610', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00001111J', '1620', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('11222333L', '1894', '2022/23', 'Junio');
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('99900011T', '1630', '2022/23', 'Junio');  
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('00011122A', '1576', '2022/23', 'Junio');  
INSERT INTO vigilancia (profesor, asignatura, curso, convocatoria)
  VALUES ('44455566I', '1576', '2022/23', 'Junio');    

-- telefonos de profesores
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('00001111J', 111111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('00001111J', 111111112);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('00001111J', 111111113);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('00011122A', 222222222);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('00022233C', 333333333);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('00112233N', 444444444);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('11222333L', 555555555);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('11223344E', 666666666);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('12345678F', 777777771);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('12345678F', 777777772);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('22222222S', 888888888);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('22334455B', 999999999);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('23456789G', 211111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('33333333E', 311111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('33445566P', 411111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('33445566V', 511111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('44444444H', 611111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('44455566I', 711111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('44556677J', 811111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('55555555G', 911111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('55555555H', 221111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('55555555H', 221111112);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('55555555H', 221111113);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('55555555H', 221111114);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('55566677A', 331111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('66778899L', 441111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('77788800M', 551111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('77788899V', 661111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('77889900L', 771111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('88899900V', 881111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('88899911A', 991111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('88899922A', 222111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('88899922F', 333111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('88990011P', 444111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('99001122T', 555111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('99112233B', 666111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('99221100S', 777111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('99223344L', 888111111);
INSERT INTO telefono_profesor(profesor, telefono)
  VALUES ('99334455R', 999111111);
COMMIT;
-- columnas calculadas
-- numero de profesores por departamento
UPDATE DEPARTAMENTO
  SET cuantos_profesores= (SELECT COUNT(*)
                           FROM PROFESOR
                           WHERE departamento=siglas);
-- puestos examen= mitad de la capacidad, sin decimales
UPDATE AULA
  SET puestos_examen= TRUNC(capacidad/2, 0);