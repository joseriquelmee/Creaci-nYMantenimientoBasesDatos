
-- EJERCICIO1
--1. [F] Nombres, teléfonos y salarios de los monitores que cobran más de 1200€ (nombre, telefono,
--salario).
SELECT nombre  NOMBRE, telefono TELEFONO, salario SALARIO
FROM MONITOR
WHERE salario > 1200;
--EJERCICIO4
--4. [F] Sesiones que tienen lugar los s�bados por la ma�ana (entre las 9 y las 11:30h) o los lunes en cualquier
--horario, ordenado por d�a y hora (actividad_id, diasemana, hora).

SELECT actividad_id, diasemana, hora
FROM SESION
WHERE  (diasemana = 'S' AND hora BETWEEN 9 AND 11.30) OR (diasemana = 'L');
--EJERCICIO 9
--9. [F] Sesiones de los viernes correspondientes a las actividades cuyos identificadores son ‘A02’,
--‘A05’, ‘A09’ y ‘A19’ (actividad_id, hora, monitor_id). Ordenado por monitor.
SELECT A.actividad_id ACTIVIDAD_ID, hora HORA, monitor_id MONITOR_I
FROM SESION S JOIN ACTIVIDAD A ON S.actividad_id = A.actividad_id
WHERE A.actividad_id IN('A02','A05','A09','A19') AND (diasemana = 'V');
--EJERCICIO 10
--10. [F] Instalaciones en las que se ubican actividades de nivel de intensidad muy bajo y bajo, es
--decir de nivel 1 y 2. Sin duplicados. Ordenado ascendentemente (instalacion_id).

SELECT DISTINCT A.instalacion_id INSTALACION_ID
FROM ACTIVIDAD A JOIN INSTALACION I ON A.instalacion_id = I.instalacion_id
WHERE nivel < 3
ORDER BY A.instalacion_id ASC;

--EJERCICIO 11
--11. [F] Metros cuadrados de las instalaciones dedicadas a las actividades ‘Pilates’ y/o a
--‘Balonmano’, indicando el nombre de la instalación y el de la actividad (nombre_actividad,
--nombre_instalacion, m2).

SELECT A.nombre  NOMBRE_ACTIVIDAD, I.nombre NOMBRE_INSTALACION, m2 M2
FROM ACTIVIDAD A JOIN INSTALACION I ON A.instalacion_id = I.instalacion_id
WHERE A.nombre IN ('Pilates','Balonmano');


--EJERCICIO 12
--12. [F] Nombres de los monitores que los viernes por la tarde (después de las 15h) imparten
--sesiones de las actividades cuyos identificadores son ‘A02’, ‘A05’, ‘A09’ y ‘A19’

SELECT ACTIVIDAD_ID, HORA, M.NOMBRE NOMBRE_MONITOR
FROM SESION S JOIN MONITOR M ON S.monitor_id = M.dni
WHERE S.HORA > 15 AND S.actividad_id IN ('A02','A05','A09','A19') AND diasemana = 'V'
ORDER BY HORA;

--(actividad_id, hora, nombre_monitor). Ordenado por hora de inicio.
--EJERCICIO 13
--13. [F] Actividades que se desarrollan al aire libre. (nombre_actividad, precio, nivel,
--nombre_instalacion). Ordenado por nombre de actividad.

SELECT A.nombre NOMBRE_ACTIVIDAD, PRECIO, NIVEL, I.nombre NOMBRE_INSTALACION
FROM ACTIVIDAD A JOIN INSTALACION I ON  A.instalacion_id = I.instalacion_id
WHERE tipo = 'Exterior'
ORDER BY A.NOMBRE;

--EJERCICIO14
--14. [F] Monitores que imparten sesiones a las 19h o m�s tarde de alguna actividad de nivel alto o
--muy alto. Sin repeticiones. (nombre_monitor, nombre_actividad).
SELECT DISTINCT M.nombre nombre_monitor, A.nombre nombre_actividad
FROM (SESION S JOIN MONITOR M  ON S.monitor_id = M.dni)
            JOIN ACTIVIDAD A ON S.actividad_id = A.actividad_id
WHERE (hora >= 19.00) AND (nivel = 4 OR nivel = 5);

--EJERCICIO 16
--16. [F/M] Mostrar el nombre de cada monitor junto con el nombre de cada actividad en la que es
--especialista. (nombre_monitor, nombre_actividad). Ordenado por nombre de monitor.
SELECT M.nombre NOMBRE_MONITOR, A.NOMBRE NOMBRE_ACTIVIDAD
FROM ESPECIALISTA E JOIN MONITOR M ON E.monitor_id = M.dni
                    JOIN ACTIVIDAD A ON E.actividad_id = A.ACTIVIDAD_ID
ORDER BY M.NOMBRE;

--EJERCICIO 15
--15. [F/M] Para las sesiones programadas para viernes y sábados, mostrar el tipo de instalación
--donde tienen lugar (exterior o interior), el nombre de la actividad, su nivel y el día de la
--semana en el que se desarrollan. Mostrar los datos ordenados por día de la semana y de mayor
--a menor intensidad. (tipo, nombre_actividad, nivel, diasemana).

SELECT TIPO, A.NOMBRE NOMBRE_ACTIVIDAD, NIVEL, DIASEMANA
FROM SESION S JOIN ACTIVIDAD A ON S.actividad_id = A.actividad_id
              JOIN INSTALACION S ON A.instalacion_id = S.instalacion_id
WHERE diasemana IN('V','S')
ORDER BY diasemana, nivel DESC;

--EJERCICIO17
--17. [M] Tipo de las instalaciones dedicadas a las actividades ‘Yoga’, ‘Body combat‘ y ‘Hapkido‘,
--indicando el nombre de la instalación y el del responsable de la actividad
--(nombre_instalacion, tipo, nombre_monitor). Ordenado por nombre de instalación.

SELECT I.nombre NOMBRE_INSTALACION, TIPO, M.NOMBRE NOMBRE_MONITOR 
FROM ACTIVIDAD A JOIN INSTALACION I ON A.instalacion_id = I.instalacion_id
                 JOIN MONITOR M ON responsable = dni
WHERE A.NOMBRE IN ('Yoga','Body combat','Hapkido')
ORDER BY I.NOMBRE;

--EJERCICIO 18
--18. [M] Listar las sesiones que tienen lugar los lunes y miércoles, junto con el nombre de la
--actividad y el de su monitor. (diasemana, hora, nombre_actividad, nombre_monitor),
--ordenado por día, hora y actividad

SELECT DIASEMANA, HORA, A.NOMBRE NOMBRE_ACTIVIDAD, M.NOMBRE NOMBRE_MONITOR
FROM SESION S JOIN ACTIVIDAD A ON S.actividad_id = A.actividad_id
              JOIN MONITOR M ON S.monitor_id = M.dni
WHERE diasemana IN('L','X')
ORDER BY DIASEMANA, HORA, A.NOMBRE;

--EJERCICIO19
--19. [M] Sesiones programadas para la monitora llamada �Belinda�, indicando tambi�n el nombre
--de la actividad y el nombre del responsable de la actividad (diasemana, hora,
--nombre_actividad, nombre_responsable).

SELECT diasemana, hora, R.nombre nombre_responsable, A.nombre nombre_actividad
FROM SESION S JOIN ACTIVIDAD A ON S.actividad_id = A.actividad_id
              JOIN MONITOR M ON (S.monitor_id = M.dni)
              JOIN MONITOR R ON (A.responsable = R.dni)
WHERE M.nombre = 'Belinda';


--EJERCICIO20
--20. [M] Listado de actividades y sus monitores responsables. Se debe mostrar todos los monitores
--existentes en la base de datos. Para cada monitor que no sea responsable de ninguna actividad,
--se debe mostrar 3 guiones en la columna correspondiente a la actividad. (nombre_actividad,
--nombre_responsable). Ordenado por nombre de monitor


SELECT COALESCE(A.nombre,'---') nombre_actividad, M.nombre nombre_responsable
FROM ACTIVIDAD A RIGHT JOIN  MONITOR M ON A.responsable = M.dni
ORDER BY M.nombre;

--EJERCICIO 21
--21. [M] Instalaciones y actividades, mostrando todas las instalaciones existentes. Para cada
--instalación que no se use para ninguna actividad, se debe mostrar 4 guiones en la columna
--correspondiente a la actividad (nombre_instalacion, nombre_actividad). Ordenado por
--nombre de instalación

SELECT I.NOMBRE NOMBRE_INSTALACION, COALESCE(A.NOMBRE, '----') NOMBRE_ACTIVIDAD
FROM ACTIVIDAD A RIGHT JOIN INSTALACION I ON A.instalacion_id = I.instalacion_id
ORDER BY I.nombre;

--EJERCICIO 22
--22. [M] Monitores que imparten sesiones de actividades pero no son responsables de ninguna
--(monitor_id). Hay que usar operadores de conjuntos.

SELECT M.dni MONITOR_ID
FROM MONITOR M
WHERE M.dni IN(SELECT S.monitor_id
               FROM SESION S)
MINUS

SELECT M.DNI MONITOR_ID
FROM MONITOR M
WHERE M.dni IN(SELECT A.RESPONSABLE
                   FROM ACTIVIDAD A 
                   WHERE A.RESPONSABLE = M.DNI);

--EJERCICIO 23 ¿?
--23. [M] Monitores responsables de actividades con nivel de intensidad 5 y que además son especialistas
--en actividades de nivel 2 (responsable). Hay que usar operadores de conjuntos.

SELECT M.DNI RESPONSABLE
FROM MONITOR M
WHERE M.dni IN(SELECT A.RESPONSABLE
               FROM ACTIVIDAD A 
               WHERE A.NIVEL = 5)


INTERSECT

SELECT M.DNI RESPONSABLE
FROM MONITOR M
WHERE M.DNI IN (SELECT E.monitor_id
                FROM ESPECIALISTA E
                WHERE E.actividad_id IN(SELECT A.actividad_id
                                        FROM ACTIVIDAD A
                                        WHERE A.NIVEL = 2));

--EJERCICIO 24
--24. [M] Actividades que se desarrollan en instalaciones de tipo exterior y que tienen programada alguna
--sesión los viernes (actividad_id). Hay que usar operadores de conjuntos.

SELECT A.ACTIVIDAD_ID
FROM ACTIVIDAD A 
WHERE A.INSTALACION_ID IN(SELECT I.INSTALACION_ID
                        FROM INSTALACION I
                        WHERE I.tipo = 'Exterior')
INTERSECT

SELECT A.ACTIVIDAD_ID
FROM ACTIVIDAD A
WHERE A.ACTIVIDAD_ID IN(SELECT S.ACTIVIDAD_ID
                        FROM SESION S
                        WHERE S.DIASEMANA IN('V'));

--EJERCICIO 25 
--25. [M] Monitores contratados hace mas de 12 años tales que imparten al menos una sesión y todas sus
--sesiones sean por la tarde a partir de las 16h. (dni). Hay que usar operadores de conjuntos.


SELECT DNI
FROM MONITOR M
WHERE M.DNI IN (SELECT MONITOR_ID
                FROM SESION S)
      AND EXTRACT(YEAR FROM FCONTRATO) < 2012
      AND DNI NOT IN(SELECT MONITOR_ID
                 FROM SESION S
                 WHERE HORA < 16);

--EJERCICIO 26
--26. [F] Instalaciones no utilizadas para ninguna actividad. (instalacion_id, nombre, tipo).

SELECT I.INSTALACION_ID, NOMBRE, TIPO
FROM INSTALACION I
WHERE NOT EXISTS(SELECT *
                 FROM ACTIVIDAD A
                 WHERE A.INSTALACION_ID = I.INSTALACION_ID);

--EJERCICIO 27
--27. [F] Monitores no responsables de ninguna actividad, mostrando su fecha de contrato con el mes en
--letras minúsculas y el año con cuatro dígitos. (dni, nombre, fcontrato). Ordenado por fecha de
--contrato.

SELECT dni, nombre, TO_CHAR(fcontrato, 'dd-Month-yyyy')  
FROM MONITOR M
WHERE NOT EXISTS(SELECT *
                 FROM ACTIVIDAD A
                 WHERE A.RESPONSABLE = M.DNI);

--EJERCICIO 28
--28. [F/M] Monitores responsables de alguna actividad de hasta nivel 3 que se desarrolle en una
--instalación de entre 50 y 200m2 (dni, nombre).

SELECT M.dni, M.nombre
FROM MONITOR M
WHERE M.DNI IN(SELECT A.RESPONSABLE
               FROM ACTIVIDAD A
               WHERE A.NIVEL <= 3 AND A.INSTALACION_ID IN(SELECT I.INSTALACION_ID
                                                          FROM INSTALACION I


--EJERCICIO 29                                                          WHERE I.m2 BETWEEN 50 AND 200));
--29. [F/M] Nombre de los monitores que imparten sesiones los martes por la tarde, a partir de las 4pm,
--de alguna actividad de nivel alto o muy alto. (nombre).

SELECT M.NOMBRE
FROM MONITOR M
WHERE M.DNI IN(SELECT S.MONITOR_ID
               FROM SESION S
               WHERE DIASEMANA = 'M' AND S.HORA > 16 AND S.ACTIVIDAD_ID IN(SELECT A.ACTIVIDAD_ID

--EJERCICIO 30
--30. [M] Nombre y tipo de las instalaciones en las que sólo se desarrollan actividades de nivel de
--intensidad muy bajo y bajo, es decir de nivel 1 y 2 (nombre, tipo). No deben aparecer las
--instalaciones que nunca se usen para ninguna actividad.

SELECT I.NOMBRE, TIPO
FROM INSTALACION I
WHERE I.INSTALACION_ID IN(SELECT A.INSTALACION_ID
                          FROM ACTIVIDAD A
                          WHERE A.NIVEL IN(1,2))
MINUS

SELECT I.NOMBRE, TIPO
FROM INSTALACION I
WHERE I.INSTALACION_ID IN(SELECT A.INSTALACION_ID
                          FROM ACTIVIDAD A
                          WHERE A.NIVEL > 2);
--EJERCICIO 31
--31. [M] Obtener nombre y fecha de contrato de cada monitor que imparte sesiones de actividades de las
--que no es especialista. Es una consulta de detección de errores en los datos. (nombre, fcontrato).

SELECT M.NOMBRE, FCONTRATO
FROM MONITOR M 
WHERE M.DNI IN(SELECT S.MONITOR_ID
                   FROM SESION S
                   WHERE (S.MONITOR_ID, S.ACTIVIDAD_ID) NOT IN (SELECT E.MONITOR_ID, E.ACTIVIDAD_ID
                                                         FROM ESPECIALISTA E ));
--EJERCICIO33
--33. [M] Monitores que son responsables de alguna actividad organizada en una instalación de más de
--500 m2, indicando el nombre de dicha actividad. (nombre_monitor, nombre_actividad). Ordenado
--por nombre del monitor
SELECT M.NOMBRE NOMBRE_MONITOR, A.NOMBRE NOMBRE_ACTIVIDAD
FROM MONITOR M JOIN ACTIVIDAD A ON M.DNI = A.RESPONSABLE
WHERE A.INSTALACION_ID IN(SELECT INSTALACION_ID
                          FROM INSTALACION I
                          WHERE M2 > 500)
ORDER BY M.NOMBRE;

--EJERCICIO 34 
--34. [M/D] Nombre de las instalaciones utilizadas para alguna actividad de nivel 3 cuyo responsable sea
--un monitor contratado antes de 2018 y tenga alguna sesión los sábados.

SELECT I.NOMBRE
FROM INSTALACION I
WHERE I.INSTALACION_ID IN(SELECT A.INSTALACION_ID
                          FROM ACTIVIDAD A
                          WHERE A.NIVEL = 3 AND A.RESPONSABLE IN(SELECT M.DNI
                                                                 FROM MONITOR M
                                                                 WHERE EXTRACT(YEAR FROM FCONTRATO)< 2018 AND M.DNI IN(SELECT S.MONITOR_ID
                                                                                                                       FROM SESION S
                                                                                                                       WHERE S.DIASEMANA =  'S')));

--EJERCICIO 35
--35. [F] Media del número de sesiones que imparten los monitores, redondeado a un decimal
--(numero_medio_sesiones).

SELECT AVG(COUNT(*)) NUMERO_MEDIO_SESIONES
FROM MONITOR M JOIN SESION S ON M.DNI = S.MONITOR_ID
GROUP BY M.NOMBRE;

--EJERCICIO 36
--36. [F] Datos de los monitores que cobran el menor salario (nombre, fcontrato, salario).

SELECT NOMBRE, FCONTRATO, SALARIO
FROM MONITOR M
WHERE SALARIO = (SELECT MIN(SALARIO)
                 FROM MONITOR);

--EJERCICIO 37
37. [F] Para cada actividad, indicar cuántos monitores son especialistas en ella. (actividad_id,
cuantos_monitores). Ordenado por actividad.

SELECT A.ACTIVIDAD_ID, COUNT(*)
FROM ACTIVIDAD A JOIN ESPECIALISTA E ON A.ACTIVIDAD_ID = E.ACTIVIDAD_ID
GROUP BY A.ACTIVIDAD_ID;
--EJERCICIO 38
--38. [F] Mostrar cuántas sesiones se realizan en cada día de la semana. (diasemana,
--cuantas_sesiones). Ordenado de más a menos número de sesiones.

SELECT DIASEMANA, COUNT(*) CUANTAS_SESIONES
FROM SESION
GROUP BY DIASEMANA
ORDER BY CUANTAS_SESIONES DESC;

--EJERCICIO 39
--39. [F] Cuántas sesiones hay programadas en cada hora de inicio por las mañanas hasta las 13:30 (hora,
--cuantas_sesiones). Ordenado por hora.

SELECT HORA, COUNT(*) CUANTAS_SESIONES
FROM SESION
GROUP BY HORA
HAVING HORA < 13.30
ORDER BY HORA ASC;

--EJERCICIO 40
--40. [F] Cuántas sesiones dirige cada monitor en cada día de la semana (monitor_id, diasemana,
--cuantas_sesiones). Ordenado por monitor.

SELECT MONITOR_ID, DIASEMANA, COUNT(*) CUANTAS_SESIONES
FROM SESION
GROUP BY MONITOR_ID, DIASEMANA
ORDER BY MONITOR_ID ASC;

--EJERCICIO 41
--41. [F] Mostrar cuántas actividades se realizan en cada instalación (instalacion_id,
--cuantas_actividades), ordenado por instalación.

SELECT INSTALACION_ID, COUNT(*) CUANTAS_ACTIVIDADES
FROM ACTIVIDAD 
GROUP BY INSTALACION_ID
ORDER BY INSTALACION_ID;

--EJERCICIO 42
--42. [F/M] Para cada monitor cuyo salario esté entre 950 y 1500€, mostrar cuántas sesiones imparte a la
--semana (monitor_id, cuantas_sesiones).

SELECT MONITOR_ID, COUNT(*) CUANTAS_SESIONES
FROM SESION S
WHERE MONITOR_ID IN(SELECT DNI
                    FROM MONITOR
                    WHERE SALARIO BETWEEN 950 AND 1500)
GROUP BY MONITOR_ID;

--EJERCICIO 43
--43. [F/M] Dni y nombre de cada monitor y cuántas sesiones imparte. Ordenado por nombre (dni,
--nombre, cuantas_sesiones). No tener en cuenta los monitores que no imparten sesiones.

SELECT DNI, NOMBRE, COUNT(*) CUANTAS_SESIONES
FROM MONITOR M JOIN SESION S ON M.DNI = S.MONITOR_ID
GROUP BY M.DNI, NOMBRE
ORDER BY NOMBRE;

--EJERCICIO 44
--44. [F/M] Cuántas sesiones se imparten de cada actividad. Ordenado por identificador de actividad
--(actividad_id, nombre, cuantas_sesiones). No tener en cuenta actividades de las que no se
--imparten sesiones.

SELECT S.ACTIVIDAD_ID, A.NOMBRE, COUNT(*)
FROM SESION S JOIN ACTIVIDAD A ON S.ACTIVIDAD_ID = A.ACTIVIDAD_ID
GROUP BY S.ACTIVIDAD_ID, A.NOMBRE;

--EJERCICIO 45
--45. [F/M] Mostrar las instalaciones que sólo se utilizan para una actividad (instalacion_id).
--Ampliación: obtener el nombre, tipo y superficie de dichas instalaciones (nombre, tipo, m2).

SELECT INSTALACION_ID INSTALACION_ID
FROM INSTALACION I
WHERE I.INSTALACION_ID IN(SELECT A.INSTALACION_ID
                          FROM ACTIVIDAD A
                          GROUP BY INSTALACION_ID
                          HAVING COUNT(*) = 1);

-- EJERCICIO 46                                                                          FROM ACTIVIDAD A
--46. [M] Actividades cuyo responsable se llama Auspicia y tienen más de 2 sesiones semanales,
--ordenado alfabéticamente por nombre (nombre, nivel, precio).
                                                                        WHERE A.NIVEL > 3));
SELECT A.NOMBRE, A.NIVEL, A.PRECIO
FROM ACTIVIDAD A
WHERE A.RESPONSABLE IN(SELECT M.DNI
                       FROM MONITOR M
                       WHERE M.NOMBRE = 'Auspicia')
      AND A.ACTIVIDAD_ID IN(SELECT S.ACTIVIDAD_ID
                            FROM SESION S
                            GROUP BY S.ACTIVIDAD_ID
                            HAVING COUNT(*) > 2)
ORDER BY A.NOMBRE, NIVEL, PRECIO;

--EJERCICIO 47
--47. [M] Obtener los monitores que dirijan más de 6 sesiones semanales (nombre, fcontrato).
--Ordenado por nombre.

SELECT M.NOMBRE, FCONTRATO
FROM MONITOR M
WHERE M.DNI IN(SELECT S.MONITOR_ID
               FROM SESION S
               GROUP BY MONITOR_ID
               HAVING COUNT(*) > 6)
ORDER BY M.NOMBRE;

--EJERCICIO 48
--48. [M] Días de la semana en los que se ha programado más de 3 sesiones al aire libre (diasemana).

SELECT S.DIASEMANA
FROM SESION S
WHERE S.ACTIVIDAD_ID IN(SELECT A.ACTIVIDAD_ID
                        FROM ACTIVIDAD A
                        WHERE A.INSTALACION_ID IN(SELECT INSTALACION_ID
                                                  FROM INSTALACION I
                                                  WHERE I.TIPO = 'Exterior'))
GROUP BY DIASEMANA
HAVING COUNT(*) > 3;

--EJERCICIO 49
--49. [M] Para cada monitor mostrar cuántas sesiones imparte, de forma que aquellos que no imparten
--ninguna sesión muestren un 0. Ordenado por dni del monitor. (dni, nombre, cuantas_sesiones).
SELECT M.DNI, M.NOMBRE, COALESCE(COUNT(S.ACTIVIDAD_ID),0) CUANTAS_SESIONES
FROM MONITOR M LEFT JOIN SESION S ON M.DNI = S.MONITOR_ID
GROUP BY M.DNI, M.NOMBRE
ORDER BY M.DNI;

--EJERCICIO 50
--50. [M] Para cada monitor, indicar en cuántas actividades es especialista, mostrando un 0 para aquellos
--monitores que no sean especialistas en ninguna actividad. Ordenado por la columna calculada (dni,
--nombre, cuantas_actividades).

SELECT M.DNI DNI, M.NOMBRE, COALESCE(COUNT(*),0) CUANTAS_ACTIVIDADES
FROM MONITOR M LEFT JOIN ESPECIALISTA E ON M.DNI = E.MONITOR_ID
GROUP BY M.DNI, M.NOMBRE
ORDER BY CUANTAS_ACTIVIDADES;


--EJERCICIO 51
--51. [M] Mostrar cuántas actividades se realizan en cada instalación. En el resultado deben aparecer todas
--las instalaciones, mostrando un 0 en la columna cuantas_actividades para aquellas en las que no
--se realice ninguna actividad. (instalacion_id, cuantas_actividades), ordenado por instalación

SELECT I.INSTALACION_ID, COALESCE(COUNT(A.INSTALACION_ID),0) CUANTAS_ACTIVIDADES
FROM INSTALACION I LEFT JOIN ACTIVIDAD A ON I.INSTALACION_ID = A.INSTALACION_ID
GROUP BY I.INSTALACION_ID
ORDER BY I.INSTALACION_ID;

--EJERCICIO 52
--52. [M/D] Cuántas sesiones imparte cada monitor de cada una de las actividades de las que es
--responsable (responsable, actividad_id, cuantas_sesiones).

SELECT RESPONSABLE, A.ACTIVIDAD_ID, COUNT(*)
FROM ACTIVIDAD A JOIN SESION S ON A.ACTIVIDAD_ID = S.ACTIVIDAD_ID
                 JOIN MONITOR M ON A.RESPONSABLE = M.DNI
WHERE M.DNI = S.MONITOR_ID
GROUP BY A.RESPONSABLE, A.ACTIVIDAD_ID;

--EJERCICIO 53
--53. [M/D] Para cada actividad realizada en una instalación interior, mostrar el nombre de la actividad,
--el identificador de su responsable, y cuántas sesiones de esa actividad tiene programadas ese
--monitor (nombre, responsable, cuantas_sesiones).

SELECT A.NOMBRE, A.RESPONSABLE, COUNT(*)
FROM ACTIVIDAD A JOIN SESION S ON A.ACTIVIDAD_ID = S.ACTIVIDAD_ID
WHERE A.INSTALACION_ID IN (SELECT INSTALACION_ID
                           FROM INSTALACION I
                           WHERE I.TIPO = 'Interior')
                        AND A.RESPONSABLE = S.MONITOR_ID
GROUP BY A.NOMBRE, RESPONSABLE;

--EJERCICIO 54
--54. [M] Actividad con más especialistas (actividad_id).

SELECT ACTIVIDAD_ID
FROM ESPECIALISTA E
GROUP BY E.ACTIVIDAD_ID
HAVING COUNT(*) = (SELECT MAX(COUNT(*))
                   FROM ESPECIALISTA E
                   GROUP BY ACTIVIDAD_ID);

--EJERCICIO 55
--55. [M] Actividades con más sesiones programadas, indicando cuántas son (actividad_id,
--cuantas_sesiones).

SELECT S.ACTIVIDAD_ID ACT, COUNT(*) CUANTAS_ACTIVIDADES
FROM SESION S
GROUP BY S.ACTIVIDAD_ID
HAVING COUNT(*) = (SELECT MAX(COUNT(*))
                   FROM SESION S
                   GROUP BY S.ACTIVIDAD_ID);


--EJERCICIO 56
--56. [M] Monitores que menos sesiones imparten (dni, nombre, salario).

SELECT DNI, NOMBRE, SALARIO
FROM MONITOR M JOIN SESION S ON M.DNI = S.MONITOR_ID
GROUP BY DNI, M.NOMBRE, SALARIO
HAVING COUNT(*) = (SELECT MIN(COUNT(*))
                   FROM SESION S
                   GROUP BY MONITOR_ID);

--EJERCICIO 57
--57. [M] Instalaciones que más se usan para realizar actividades (instalacion_id, nombre, m2).

SELECT I.INSTALACION_ID, I.NOMBRE, M2
FROM INSTALACION I JOIN ACTIVIDAD A ON I.INSTALACION_ID = A.INSTALACION_ID
GROUP BY I.INSTALACION_ID,I.NOMBRE, M2
HAVING COUNT(*) = (SELECT MAX(COUNT(*))
                   FROM ACTIVIDAD A
                   GROUP BY INSTALACION_ID);

--EJERCICIO 58
--58. [M] Nombre y precio de las actividades que menos sesiones tienen programadas (nombre,
--precio). Ordenado por nombre.

SELECT A.NOMBRE, PRECIO
FROM ACTIVIDAD A JOIN SESION S ON A.ACTIVIDAD_ID = S.ACTIVIDAD_ID
GROUP BY A.NOMBRE, PRECIO
HAVING COUNT(*) = (SELECT MIN(COUNT(*))
                   FROM SESION S
                   GROUP BY ACTIVIDAD_ID)
ORDER BY A.NOMBRE;


--EJERCICIO 59
--59. [M/D] Actividades cuyo responsable es el monitor con más antigüedad en el Centro y con más
--de 2 sesiones semanales, en orden alfabético por su nombre (nombre, nivel, precio).
 
SELECT A.NOMBRE, NIVEL, PRECIO
FROM ACTIVIDAD A JOIN MONITOR M ON A.RESPONSABLE = M.DNI
WHERE FCONTRATO IN (SELECT MIN(FCONTRATO)
                                        FROM MONITOR M)
        AND ACTIVIDAD_ID IN(SELECT S.ACTIVIDAD_ID
                             FROM SESION S
                             GROUP BY ACTIVIDAD_ID
                             HAVING COUNT(*) > 2)
ORDER BY A.NOMBRE;



--EJERCICIO 60
--60. [M/D] Monitor tal que el número de sesiones que imparte correspondientes a actividades
--realizadas al aire libre coincide con la media (redondeada a cero decimales) del número de
--sesiones que imparten los monitores (monitor_id, sesiones_exteriores).

SELECT S.MONITOR_ID, COUNT(*) SESIONES_EXTERIORES
FROM SESION S
WHERE S.ACTIVIDAD_ID IN (SELECT A.ACTIVIDAD_ID
                         FROM ACTIVIDAD A
                         WHERE A.INSTALACION_ID IN(SELECT I.INSTALACION_ID
                                                   FROM INSTALACION I
                                                   WHERE TIPO = 'Exterior'))
GROUP BY S.MONITOR_ID
HAVING COUNT(*) = (SELECT AVG(COUNT(*))
                   FROM SESION S
                   GROUP BY MONITOR_ID);

--EJERCICIO 61
--61. [M/D] Mostrar las actividades con más monitores especialistas, mostrando su identificador, su
--nombre, y el nombre de su monitor responsable (actividad_id, nombre_actividad,
--nombre_responsable).

SELECT A.ACTIVIDAD_ID, A.NOMBRE, M.NOMBRE
FROM ACTIVIDAD A JOIN ESPECIALISTA E ON A.ACTIVIDAD_ID = E.ACTIVIDAD_ID
                 JOIN MONITOR M ON A.RESPONSABLE = M.DNI
GROUP BY A.ACTIVIDAD_ID, A.NOMBRE, M.NOMBRE
HAVING COUNT(*) = (SELECT MAX(COUNT(*))
                   FROM ACTIVIDAD A JOIN ESPECIALISTA E ON A.ACTIVIDAD_ID = E.ACTIVIDAD_ID
                   GROUP BY A.ACTIVIDAD_ID );

--EJERCICIO 62
--62. [D] Para los monitores con el salario más bajo, obtener el número de sesiones que imparten en
--martes, así como nombre de la actividad (nombre_monitor, nombre_actividad,
--sesiones_martes).

SELECT M.NOMBRE, A.NOMBRE, COUNT(*) SESIONES_MARTES
FROM SESION S JOIN MONITOR M ON M.DNI = S.MONITOR_ID
              JOIN ACTIVIDAD A ON S.ACTIVIDAD_ID = A.ACTIVIDAD_ID
WHERE M.SALARIO IN(SELECT MIN(SALARIO)
                   FROM MONITOR M)
      AND DIASEMANA = 'M'
GROUP BY M.NOMBRE, A.NOMBRE;


-- EJERCICIO 63

SELECT M.DNI, M.NOMBRE, X.CUANTAS_SESIONES
FROM MONITOR M JOIN(SELECT S.MONITOR_ID, COUNT(*) CUANTAS_SESIONES
                    FROM SESION S
                    GROUP BY S.MONITOR_ID)X
                ON M.DNI = X.MONITOR_ID
ORDER BY M.NOMBRE;


-- EJERCICIO 64

SELECT A.ACTIVIDAD_ID, A.NOMBRE, CUANTAS_SESIONES
FROM ACTIVIDAD A JOIN (SELECT S.ACTIVIDAD_ID, COUNT(*) CUANTAS_SESIONES
                        FROM SESION S
                        GROUP BY S.ACTIVIDAD_ID
                        )X
                        ON A.ACTIVIDAD_ID = X.ACTIVIDAD_ID
ORDER BY A.ACTIVIDAD_ID
;

-- EJERCICIO 65

SELECT M.NOMBRE NOMBRE_MONITOR, X.NOMBRE NOMBRE_ACTIVIDAD
FROM MONITOR M JOIN(SELECT S.MONITOR_ID, A.NOMBRE
                    FROM SESION S JOIN ACTIVIDAD A ON S.ACTIVIDAD_ID = A.ACTIVIDAD_ID
                    WHERE DIASEMANA = 'M' AND HORA > 16 AND  NIVEL > 3)X
                ON M.DNI = X.MONITOR_ID
ORDER BY X.NOMBRE DESC;

SELECT M.NOMBRE NOMBRE_MONITOR, X.NOMBRE NOMBRE_ACTIVIDAD
FROM MONITOR M JOIN(SELECT S.MONITOR_ID, Y.NOMBRE
                    FROM SESION S JOIN (SELECT A.ACTIVIDAD_ID, A.NIVEL, A.NOMBRE
                                        FROM ACTIVIDAD A) Y
                                        ON S.ACTIVIDAD_ID = Y.ACTIVIDAD_ID
                    WHERE S.DIASEMANA = 'M' AND S.HORA > 16 AND  Y.NIVEL > 3)X
                ON M.DNI = X.MONITOR_ID
ORDER BY X.NOMBRE DESC;

--EJERCICIO 66

SELECT A.NOMBRE, RESPONSABLE, C
FROM ACTIVIDAD A JOIN(SELECT INSTALACION_ID
                      FROM INSTALACION I
                      WHERE TIPO = 'Interior')X
                 ON A.INSTALACION_ID = X.INSTALACION_ID
                 JOIN(SELECT MONITOR_ID, ACTIVIDAD_ID, COUNT(*) C
                      FROM SESION S
                      GROUP BY MONITOR_ID, ACTIVIDAD_ID )Y
                 ON A.ACTIVIDAD_ID = Y.ACTIVIDAD_ID
WHERE A.RESPONSABLE = Y.MONITOR_ID;
--EJERCICIO 67

SELECT A.ACTIVIDAD_ID, A.NOMBRE, X.CUANTOS_ESPECIALISTAS
FROM ACTIVIDAD A JOIN(SELECT ACTIVIDAD_ID, COUNT(*) CUANTOS_ESPECIALISTAS
                      FROM ESPECIALISTA E
                      GROUP BY ACTIVIDAD_ID
                      HAVING COUNT(*) = (SELECT MAX(COUNT(*))
                                         FROM ESPECIALISTA E
                                         GROUP BY ACTIVIDAD_ID))X
                      ON A.ACTIVIDAD_ID = X.ACTIVIDAD_ID;


--EJERCICIO 68

SELECT A.ACTIVIDAD_ID, A.NOMBRE, A.NIVEL, X.CUANTAS_SESIONES
FROM ACTIVIDAD A JOIN (SELECT S.ACTIVIDAD_ID, COUNT(*) CUANTAS_SESIONES
                        FROM SESION S
                        GROUP BY S.ACTIVIDAD_ID
                        HAVING COUNT(*) = (SELECT MAX(COUNT(*))
                                            FROM SESION S
                                            GROUP BY S.ACTIVIDAD_ID)
                        )X
                        ON A.ACTIVIDAD_ID = X.ACTIVIDAD_ID
;


--EJERCICIO 69

SELECT I.NOMBRE, COALESCE(ACTIV_2, 0) ACTIV_2, COALESCE(ACTIV_5, 0) ACTIV_5
FROM INSTALACION I LEFT JOIN (SELECT A.INSTALACION_ID, COUNT(*) ACTIV_2
                            FROM ACTIVIDAD A
                            WHERE NIVEL = 2
                            GROUP BY A.INSTALACION_ID
                            )X
                        ON I.INSTALACION_ID = X.INSTALACION_ID
                        LEFT JOIN (SELECT A.INSTALACION_ID, COUNT(*) ACTIV_5
                            FROM ACTIVIDAD A
                            WHERE NIVEL = 5
                            GROUP BY A.INSTALACION_ID
                            )Y
                        ON I.INSTALACION_ID = Y.INSTALACION_ID
ORDER BY I.INSTALACION_ID
;


--EJERCICIO 70

SELECT M.NOMBRE, COALESCE(X.N_RESPONSABLE,0) N_RESPONSABLE,
                 COALESCE(Y.N_ESPECIALISTA,0) N_ESPECIALISTA,
                 COALESCE(Z.N_SESIONES,0) N_SESIONES

FROM MONITOR M LEFT JOIN(SELECT A.RESPONSABLE, COUNT(*) N_RESPONSABLE
                    FROM ACTIVIDAD A
                    GROUP BY A.RESPONSABLE)X
                ON M.DNI = X.RESPONSABLE
                
                LEFT JOIN(SELECT E.MONITOR_ID, COUNT(*) N_ESPECIALISTA
                    FROM ESPECIALISTA E
                    GROUP BY E.MONITOR_ID)Y
                ON M.DNI = Y.MONITOR_ID
                
                 LEFT JOIN(SELECT S.MONITOR_ID, COUNT(*) N_SESIONES
                    FROM SESION S
                    GROUP BY S.MONITOR_ID)Z
                ON M.DNI = Z.MONITOR_ID
                
ORDER BY M.NOMBRE;

--EJERCICIO 71

SELECT NOMBRE, NIVEL
FROM ACTIVIDAD A
WHERE NOT EXISTS(SELECT *
                FROM MONITOR M 
                WHERE NOT EXISTS(SELECT *
                                 FROM ESPECIALISTA E
                                 WHERE E.ACTIVIDAD_ID = A.ACTIVIDAD_ID AND
                                       M.DNI = E.MONITOR_ID));
    
    
SELECT NOMBRE, NIVEL
FROM ACTIVIDAD A
WHERE NOT EXISTS(SELECT *
                FROM MONITOR M 
                WHERE M.DNI NOT IN(SELECT E.MONITOR_ID
                                 FROM ESPECIALISTA E
                                 WHERE E.ACTIVIDAD_ID = A.ACTIVIDAD_ID ));

-- EJERCICIO 73

SELECT M.NOMBRE NOMBRE_MONITOR, A.NOMBRE NMBRE_ACTIVIDAD, COUNT(*) SESIONES
FROM SESION S JOIN ACTIVIDAD A ON S.ACTIVIDAD_ID = A.ACTIVIDAD_ID
              JOIN MONITOR M ON S.MONITOR_ID = M.DNI
GROUP BY M.NOMBRE, A.NOMBRE
HAVING(COUNT(*)) = (SELECT MAX(COUNT(*))
                    FROM SESION S
                    GROUP BY ACTIVIDAD_ID, MONITOR_ID);

-- EJERCICIO 74

SELECT A.NOMBRE,COUNT(*), X.CUANTAS_SESIONES
FROM ACTIVIDAD A JOIN (SELECT ACTIVIDAD_ID, COUNT(*) CUANTAS_SESIONES
                       FROM SESION S
                       GROUP BY S.ACTIVIDAD_ID
                       HAVING COUNT(*) = (SELECT MIN(COUNT(*))
                                          FROM SESION S
                                          GROUP BY ACTIVIDAD_ID))X
                 ON A.ACTIVIDAD_ID = X.ACTIVIDAD_ID
                 JOIN ESPECIALISTA E ON A.ACTIVIDAD_ID = E.ACTIVIDAD_ID
GROUP BY A.NOMBRE, CUANTAS_SESIONES
ORDER BY A.NOMBRE;

-- EJERCICIO 75 

SELECT I.NOMBRE, COALESCE(X.CUANTAS_SESIONES,0) CUANTAS_SESIONES
FROM INSTALACION I LEFT JOIN (
                        SELECT INSTALACION_ID, COUNT(*) CUANTAS_SESIONES
                        FROM SESION S JOIN ACTIVIDAD A
                        ON S.ACTIVIDAD_ID = A.ACTIVIDAD_ID
                        GROUP BY INSTALACION_ID
                        )X
                    ON I.INSTALACION_ID = X.INSTALACION_ID
ORDER BY I.NOMBRE;

--EJERCICIO 76


SELECT I.NOMBRE, COALESCE(X.CUANTAS_SESIONES,0) CUANTAS_SESIONES, COALESCE(Y.CUANTOS_MONITORES,0) CUANTOS_MONITORES
FROM INSTALACION I LEFT JOIN (
                        SELECT INSTALACION_ID, COUNT(*) CUANTAS_SESIONES
                        FROM SESION S JOIN ACTIVIDAD A
                        ON S.ACTIVIDAD_ID = A.ACTIVIDAD_ID
                        GROUP BY INSTALACION_ID
                        )X
                    ON I.INSTALACION_ID = X.INSTALACION_ID
                    LEFT JOIN (
                        SELECT INSTALACION_ID, COUNT(*) CUANTOS_MONITORES
                        FROM ACTIVIDAD A
                        WHERE A.RESPONSABLE IN(SELECT M.DNI
                                               FROM MONITOR M 
                                               WHERE EXTRACT(YEAR FROM FCONTRATO) > 2015)
                        GROUP BY INSTALACION_ID
                         )Y
                    ON I.INSTALACION_ID = Y.INSTALACION_ID
ORDER BY I.NOMBRE;

-- EJERCICIO 77

SELECT M.NOMBRE, AC_ESP ACTIVIDADES_EPECIALISTA, AC_IMP ACTIVIDADES_IMARTIDAS
FROM MONITOR M JOIN (SELECT MONITOR_ID, COUNT(*) AC_ESP
                     FROM ESPECIALISTA E
                     GROUP BY MONITOR_ID)X
               ON M.DNI = X.MONITOR_ID
               JOIN (SELECT MONITOR_ID, COUNT(*) AC_IMP
                     FROM SESION S
                     GROUP BY MONITOR_ID)Y
               ON M.DNI = Y.MONITOR_ID
WHERE AC_IMP *2 = AC_ESP;

-- EJERCICIO 78

SELECT A.NOMBRE, SESIONES_LX, SESIONES_MJ
FROM ACTIVIDAD A JOIN(SELECT ACTIVIDAD_ID, COUNT(*)SESIONES_LX
                      FROM SESION S
                      WHERE DIASEMANA = 'L' OR DIASEMANA = 'X'
                      GROUP BY ACTIVIDAD_ID)X
                 ON A.ACTIVIDAD_ID = X.ACTIVIDAD_ID
                 JOIN(SELECT ACTIVIDAD_ID, COUNT(*) SESIONES_MJ
                      FROM SESION S
                      WHERE DIASEMANA = 'M' OR DIASEMANA = 'J'
                      GROUP BY ACTIVIDAD_ID)Y
                 ON A.ACTIVIDAD_ID = Y.ACTIVIDAD_ID
WHERE SESIONES_LX > SESIONES_MJ
ORDER BY A.NOMBRE;

-- EJERCICIO 79

SELECT A.NOMBRE, MONITORES_ESPECIALISTAS, MONITORES_SESIONES
FROM ACTIVIDAD A JOIN(SELECT ACTIVIDAD_ID, COUNT(*) MONITORES_ESPECIALISTAS
                      FROM ESPECIALISTA E
                      GROUP BY ACTIVIDAD_ID)X
                 ON A.ACTIVIDAD_ID = X.ACTIVIDAD_ID
                 JOIN(SELECT ACTIVIDAD_ID, COUNT(*) MONITORES_SESIONES
                      FROM SESION S
                      GROUP BY ACTIVIDAD_ID)Y
                 ON A.ACTIVIDAD_ID = Y.ACTIVIDAD_ID
WHERE MONITORES_SESIONES * 4 = MONITORES_ESPECIALISTAS;

-- Q1
SELECT A.nombre AS nombre_actividad, A.precio, A.nivel, I.nombre AS nombre_instalacion
FROM actividad A JOIN instalacion I ON A.instalacion_id = I.instalacion_id
WHERE A.precio IS NOT NULL AND I.tipo = 'Interior' AND (NOT I.nombre LIKE '%Sala%' )
ORDER BY A.nivel DESC;

-- Q2

SELECT I.nombre AS nombre_instalacion, A.nombre AS nombre_actividad, M.nombre as nombre_responsable
FROM actividad A    JOIN monitor M ON A.responsable = M.dni
                    JOIN instalacion I ON I.instalacion_id = A.instalacion_id
WHERE (I.m2 BETWEEN 400 AND 1500) AND PRECIO < 10 AND M.salario > 1000
ORDER BY A.nombre;


-- Q3
SELECT I.nombre AS nombre_instalacion, COALESCE(A.nombre, '***') AS nombre_actividad, COALESCE(M.nombre, '###') as nombre_responsable
FROM instalacion I LEFT JOIN actividad A ON I.instalacion_id = A.instalacion_id
                   LEFT JOIN monitor M ON M.dni = A.responsable
ORDER BY I.nombre, A.nombre;




--Q4
SELECT M.NOMBRE, M.TELEFONO
FROM MONITOR M
WHERE M.dni IN (SELECT A.responsable
                FROM ACTIVIDAD A
                WHERE A.nivel = 4)
UNION
SELECT M.NOMBRE, M.TELEFONO
FROM MONITOR M
WHERE M.dni IN (SELECT S.monitor_id
                FROM SESION S
                WHERE S.actividad_id IN(SELECT A.ACTIVIDAD_ID
                                        FROM ACTIVIDAD A
                                        WHERE A.NIVEL = 5))
ORDER BY TELEFONO;
-- OTRA FORMA
SELECT M.NOMBRE, M.TELEFONO
FROM MONITOR M
WHERE M.DNI IN(SELECT A.RESPONSABLE
               FROM ACTIVIDAD A
               WHERE A.NIVEL = 4)
      OR M.DNI IN(SELECT S.MONITOR_ID
                  FROM SESION S
                  WHERE S.ACTIVIDAD_ID IN(SELECT A.ACTIVIDAD_ID
                                          FROM ACTIVIDAD A
                                          WHERE A.NIVEL = 5))
ORDER BY TELEFONO;


--Q5
SELECT M.NOMBRE, TELEFONO, SALARIO
FROM MONITOR M
WHERE M.DNI IN(SELECT A.RESPONSABLE
               FROM ACTIVIDAD A
               WHERE (A.RESPONSABLE,A.ACTIVIDAD_ID) NOT IN(SELECT E.MONITOR_ID, E.ACTIVIDAD_ID
                                                           FROM ESPECIALISTA E));

--Q6

SELECT A.RESPONSABLE, COUNT(*) CUANTAS_SESIONES
FROM ACTIVIDAD A
WHERE A.INSTALACION_ID IN(SELECT INSTALACION_ID
                          FROM INSTALACION
                          WHERE TIPO = 'Exterior')
      AND A.RESPONSABLE IN(SELECT E.MONITOR_ID
                           FROM ESPECIALISTA E
                           GROUP BY E.MONITOR_ID
                           HAVING COUNT(*) > 5)
GROUP BY A.RESPONSABLE;

-- CONSULTAS:

--Q7
SELECT A.NOMBRE, A.NIVEL, A.PRECIO
FROM ACTIVIDAD A
WHERE A.RESPONSABLE IN(SELECT M.DNI
                       FROM MONITOR M
                       WHERE M.SALARIO < 1400 AND M.DNI IN(SELECT E.MONITOR_ID
                                                           FROM ESPECIALISTA E
                                                           GROUP BY E.MONITOR_ID
                                                           HAVING COUNT(*) > 5)) 
      AND A.ACTIVIDAD_ID IN (SELECT S.ACTIVIDAD_ID
                             FROM SESION S
                             WHERE HORA > 12
                             GROUP BY S.ACTIVIDAD_ID
                             HAVING(COUNT(*)) > 2)
ORDER BY A.NOMBRE;                                                           



--Q8
SELECT I.NOMBRE, I.TIPO, I.M2, COUNT(*) CUANTAS_ACTIVIDADES
FROM ACTIVIDAD A JOIN INSTALACION I
                  ON A.INSTALACION_ID = I.INSTALACION_ID
GROUP BY I.NOMBRE, I.TIPO, I.M2
HAVING COUNT(*) = (SELECT MAX(COUNT(*))
                   FROM ACTIVIDAD A
                   GROUP BY INSTALACION_ID)
ORDER BY I.TIPO, I.M2
;

--Q8 CORRECCION PROFESOR

SELECT I.nombre, I.tipo, I.m2, X.cuantas_actividades
FROM INSTALACION I 
JOIN (
      SELECT instalacion_id, COUNT(*) AS cuantas_actividades
      FROM ACTIVIDAD A
      GROUP BY instalacion_id
      HAVING COUNT(*) = (
         SELECT MAX(COUNT(*))
                  FROM ACTIVIDAD A
                  GROUP BY instalacion_id
      )
            ) X 
ON I.instalacion_id = X.instalacion_id;

