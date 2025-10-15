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

--Ejercicio 2
/*
a) Redacta una SELECT que muestre el listado de aulas ubicadas en la FIUM y hayan sido utilizadas
para m�s de 5 ex�menes.
Columnas: (codigo, capacidad, puestos_examen) */

SELECT A.CODIGO, A.CAPACIDAD, PUESTOS_EXAMEN
FROM AULA A
WHERE CENTRO = 'FIUM' AND A.CODIGO IN(SELECT CODIGO
                  FROM AULA_EXAMEN 
                  GROUP BY CODIGO
                  HAVING COUNT(*) > 5);

/*
b) Aumenta un 10% la capacidad de las aulas ubicadas en la FIUM y hayan sido utilizadas para m�s
de 5 ex�menes. Debes tener en cuenta que el valor de la columna puestos_examen depende del
valor de la columna capacidad. Resuelve este ejercicio con una sola sentencia UPDATE.
- Vuelve a mostrar el listado del paso a) y comprueba que se ha realizado bien el cambio. 
*/

UPDATE AULA SET CAPACIDAD = CAPACIDAD*1.05, puestos_examen= TRUNC((CAPACIDAD*1.05)/2, 0)
WHERE CENTRO = 'FIUM' AND CODIGO IN(SELECT CODIGO
                  FROM AULA_EXAMEN 
                  GROUP BY CODIGO
                  HAVING COUNT(*) > 5);

/*UPDATE AULA
  SET puestos_examen= TRUNC(capacidad/2, 0);*/

SELECT A.CODIGO, A.CAPACIDAD, PUESTOS_EXAMEN
FROM AULA A
WHERE CENTRO = 'FIUM' AND A.CODIGO IN(SELECT CODIGO
                  FROM AULA_EXAMEN 
                  GROUP BY CODIGO
                  HAVING COUNT(*) > 5);
/*
c) Deshaz la modificaci�n realizada en el paso b), ejecutando la sentencia ROLLBACK.
- Muestra de nuevo el listado del paso a) y comprueba que los datos est�n como al principio.*/
ROLLBACK;
UPDATE AULA
SET puestos_examen= TRUNC(capacidad/2, 0);
SELECT A.CODIGO, A.CAPACIDAD, PUESTOS_EXAMEN
FROM AULA A
WHERE CENTRO = 'FIUM' AND A.CODIGO IN(SELECT CODIGO
                  FROM AULA_EXAMEN 
                  GROUP BY CODIGO
                  HAVING COUNT(*) > 5);

--Ejercicio 3               
 /*                 
3. Modificar el valor de una clave primaria de manera ordenada.
Este ejercicio consiste en implementar ’a mano’ una cadena de ON UPDATE CASCADE.
a) Cambia el código de la asignatura ‘1916‘ por el nuevo valor ‘6191‘. Hay que tener en cuenta que
dicha asignatura puede estar referenciada desde otras tablas.
Soluciona los problemas que puedan surgir con las restricciones de integridad referencial (claves
ajenas), realizando las operaciones adecuadas y en el orden correcto.
Se permite desactivar/reactivar restricciones de integridad (sólo las estrictamente necesarias, no
todas).
- Comprueba que el cambio ha quedado correcta y completamente realizado en todas las tablas
afectadas.
- Ejecuta una sentencia COMMIT para confirmar (hacer permanentes) los cambios realizados.
*/

-- 0-> Las asignaturas cuyo codigo es 1916 son
    /*
    SELECT *
    FROM ASIGNATURA
    WHERE CODIGO = '1916';
    1916	Destrezas Profesionales de la Ing Informatica	0	DOEF 		99334455R   */

-- 1-> No hay asignaturas cuyo prerrequisito sea la 1916, por lo que no hace falta desactivar esa clave ajena

    /*
    SELECT *
    FROM ASIGNATURA
    WHERE PRERREQUISITO = '1916';*/

-- 2 -> Existen dos profesores cuyo asignatura es 1916. Será necesario desactivar esta clave ajena
    /*  
        select *
        from profesor
        where asignatura = '1916'; 
        99223344L	Lucanora	luca@um.es	AYD	DOEF 	3	1916
        99334455R	Recaredo	reca@um.es	AYD	DOEF 	3	1916   */

-- 3 -> Existen tres exámenes de la asignatura 1916. Será necesario desactivar esta clave ajena 
    /*
        select *
        from examen
        where asignatura = '1916';
        2021/22  	Julio	07/07/22	60	1916
        2022/23  	Enero	07/01/23	60	1916
        2022/23  	Junio	07/06/23	75	1916                    */
        
-- 4 ->  Existen CUATRO vigilancias de la asignatura 1916. Será necesario desactivar esta clave ajena
    /*
        SELECT *
        FROM VIGILANCIA
        WHERE ASIGNATURA = '1916';
        
        88990011P	1916	2021/22  	Julio
        88990011P	1916	2022/23  	Enero
        88990011P	1916	2022/23  	Junio
        99223344L	1916	2021/22  	Julio                       */
        
-- 5 ->  Existen TRES AULA_EXAMEN de la asignatura 1916. Será necesario desactivar esta clave ajena

    /*
        SELECT *
        FROM AULA_EXAMEN
        WHERE ASIGNATURA = '1916';
        
        B01 	1916	2022/23  	Enero
        B01 	1916	2022/23  	Junio
        C.01	1916	2021/22  	Julio                           */
        
        ALTER TABLE PROFESOR
        DISABLE CONSTRAINT prof_fk_asig;
        
        ALTER TABLE VIGILANCIA
        DISABLE CONSTRAINT vigil_fk_exam;
        
        ALTER TABLE AULA_EXAMEN
        DISABLE CONSTRAINT aula_examen_fk_examen;
        
        ALTER TABLE EXAMEN
        DISABLE CONSTRAINT exam_fk_asig;
        
        UPDATE ASIGNATURA SET CODIGO = '6191'
        WHERE CODIGO = '1916';
        
        UPDATE PROFESOR SET ASIGNATURA = '6191'
        WHERE ASIGNATURA = '1916';
        
        UPDATE EXAMEN SET ASIGNATURA = '6191'
        WHERE ASIGNATURA = '1916';
        
        UPDATE VIGILANCIA SET ASIGNATURA = '6191'
        WHERE ASIGNATURA = '1916';
        
        UPDATE AULA_EXAMEN SET ASIGNATURA = '6191'
        WHERE ASIGNATURA = '1916';
        
        
        ALTER TABLE PROFESOR
        ENABLE CONSTRAINT prof_fk_asig;
        
        ALTER TABLE EXAMEN
        ENABLE CONSTRAINT exam_fk_asig;
        
        ALTER TABLE VIGILANCIA
        ENABLE CONSTRAINT vigil_fk_exam;
        
        ALTER TABLE AULA_EXAMEN
        ENABLE CONSTRAINT aula_examen_fk_examen;
        
        COMMIT;
        
-- Ejecutando las sentencias SELECT anteriores comprobamos que las claves ajenas se ham actualizado correctamente       
        /*
         SELECT *
         FROM ASIGNATURA
         WHERE CODIGO = '6191';
    
         select *
         from profesor
         where asignatura = '6191'; 
        
        
        
         select *
         from examen
         where asignatura = '6191';
        
        
        SELECT *
        FROM VIGILANCIA
        WHERE ASIGNATURA = '6191';
        
        
        SELECT *
        FROM AULA_EXAMEN
        WHERE ASIGNATURA = '6191';
        
        */

--Ejercicio 4
/*      
4. Borrar algunas filas de una tabla.
a) Elimina algunas vigilancias del curso académico 2021/22, en concreto las correspondientes a
exámenes realizados en la convocatoria de julio y con 3 aulas reservadas.
Te ayudará redactar previamente una SELECT que muestre las filas que deben ser eliminadas. Son
6 filas las que se deben eliminar, por cierto.
- Ejecuta una sentencia COMMIT para confirmar los borrados realizados.

*/


DELETE FROM VIGILANCIA 
    WHERE(profesor, asignatura, curso, convocatoria) IN
    (SELECT V.Profesor, V.asignatura, V.curso, V.convocatoria
    FROM VIGILANCIA V
    
    JOIN (          SELECT X.asignatura, X.curso, X.convocatoria
                    FROM AULA_EXAMEN X 
                    GROUP BY X.asignatura, X.curso, X.convocatoria
                    HAVING COUNT(*) = 3
                    ) Y
                    ON V.asignatura = Y.asignatura 
                     AND V.curso = Y.curso 
                     AND V.convocatoria = Y.convocatoria
    WHERE V.CURSO = '2021/22' AND V.CONVOCATORIA = 'Julio' );


COMMIT;


--Ejercicio 5
/*5. Borrar algunas filas de varias tablas.
Importante: Hay que asegurarse de que todas las claves ajenas implicadas tienen comentadas las cláusulas
ON DELETE, de forma que Oracle entienda NO ACTION.
Este ejercicio consiste en implementar ‘a mano’ una cadena de ON DELETE CASCADE.
a) Elimina todos los datos referentes al examen de la asignatura 1899 en el curso 2021/22, convocatoria
de julio.
Es decir, se desea eliminar toda la información que pueda existir en la base de datos relacionada con
ese examen particular. Toda.
Antes de hacerlo, ten en cuenta que, puesto que ese examen puede referenciar a filas de otras tablas y
también ser referenciado desde otras tablas, es importante que encuentres el modo más adecuado de
eliminar toda la información afectada. Así que... 1º) Establece un orden de borrado que minimice los
problemas con las claves ajenas (referencias), y 2º) Soluciona los problemas que puedan surgir debido
a claves ajenas y que no se pueden resolver con un orden de eliminación adecuado.
- Ejecuta una sentencia COMMIT para confirmar los borrados realizados.
*/

/*
SELECT *
FROM EXAMEN
WHERE ASIGNATURA = '1899' AND CONVOCATORIA = 'Julio' AND CURSO = '2021/22';
2021/22  	Julio	01/07/22	180	1899
*/

-- HAY CUATRO VIGILANCIAS PARA ESE EXAMEN
/*
SELECT *
FROM VIGILANCIA
WHERE ASIGNATURA = '1899' AND CONVOCATORIA = 'Julio' AND CURSO = '2021/22';
44444444H	1899	2021/22  	Julio
55555555G	1899	2021/22  	Julio
66778899L	1899	2021/22  	Julio
99221100S	1899	2021/22  	Julio  */

-- Existen DOS AULA_EXAMEN
/*
SELECT *
FROM AULA_EXAMEN
WHERE ASIGNATURA = '1899' AND CONVOCATORIA = 'Julio' AND CURSO = '2021/22';
0.02	1899	2021/22  	Julio
2.02	1899	2021/22  	Julio
*/



        ALTER TABLE VIGILANCIA
        DISABLE CONSTRAINT vigil_fk_exam;
        
        ALTER TABLE AULA_EXAMEN
        DISABLE CONSTRAINT aula_examen_fk_examen;
        
       DELETE FROM VIGILANCIA
       WHERE (ASIGNATURA,CURSO,CONVOCATORIA) IN(SELECT ASIGNATURA, CURSO,CONVOCATORIA
                                                FROM EXAMEN
                                                WHERE ASIGNATURA = '1899' AND CONVOCATORIA = 'Julio' AND CURSO = '2021/22');
         DELETE FROM AULA_EXAMEN
       WHERE (ASIGNATURA,CURSO,CONVOCATORIA) IN(SELECT ASIGNATURA, CURSO,CONVOCATORIA
                                                FROM EXAMEN
                                                WHERE ASIGNATURA = '1899' AND CONVOCATORIA = 'Julio' AND CURSO = '2021/22');
        
        
       DELETE FROM EXAMEN
       WHERE (ASIGNATURA,CURSO,CONVOCATORIA) IN(SELECT ASIGNATURA, CURSO,CONVOCATORIA
                                                FROM EXAMEN
                                                WHERE ASIGNATURA = '1899' AND CONVOCATORIA = 'Julio' AND CURSO = '2021/22');
        
        
       ALTER TABLE VIGILANCIA
        ENABLE CONSTRAINT vigil_fk_exam;
        
        ALTER TABLE AULA_EXAMEN
        ENABLE CONSTRAINT aula_examen_fk_examen;

    COMMIT;
    
    
    
--EJERCICIO 6
/*a) Elimina las columnas de tabla PROFESOR que contienen el email y el número de créditos.*/
-- IMMPRIMIMIMOS LAS COLUMNAS A ELIMINAR
/*
SELECT EMAIL, CREDITOS
FROM PROFESOR;
*/
ALTER TABLE PROFESOR DROP(email,creditos);
-- DA ERROR PUESTO QUE HEMOS ELIMNADO ESAS COLUMNAS
/*
SELECT EMAIL, CREDITOS
FROM PROFESOR;
*/
/*
b) Añade una columna cuantas_asignaturas a la tabla DEPARTAMENTO, de tipo numérico de dos dígitos
y con 0 como valor por defecto, y redacta una sola sentencia UPDATE que introduzca, para cada
departamento, el número de asignaturas que tiene vinculadas.
*/

ALTER TABLE DEPARTAMENTO ADD (cuantas_asignaturas NUMBER(2) DEFAULT 0 NOT NULL);
 

UPDATE DEPARTAMENTO
  SET cuantas_asignaturas = (SELECT COUNT(*)
                             FROM ASIGNATURA A
                             WHERE departamento = siglas);
                            
-- COMPROBAMOS QUE SE HA AÑADIDO CORRECTAMENTE LA COLUMNA 
/*
SELECT*
FROM DEPARTAMENTO;*/


COMMIT;

--Ejercicio 7
/*
7. Crear y manipular una vista.
a) Define una vista llamada VIGILANCIA_ASOCIADO que, para cada profesor cuya categoría sea ‘ASO‘
muestre la siguiente información acerca de las vigilancias que tiene o ha tenido asignadas:
▪ El DNI del profesor,
▪ el nombre del profesor,
▪ el código del departamento del profesor,
▪ el número de vigilancias asignadas en cada curso y convocatoria,
▪ el curso y la convocatoria (para las que se ha realizado el cálculo).
Columnas de la vista: (profesor, nombre, departamento, curso, convocatoria, vigilancias)*/


CREATE VIEW VIGILANCIA_ASOCIADO
AS SELECT P.DNI, P.NOMBRE, P.DEPARTAMENTO, X.CURSO, X.CONVOCATORIA, X.VIGILANCIAS
    FROM PROFESOR P JOIN(SELECT PROFESOR, CURSO, CONVOCATORIA, COUNT(*) VIGILANCIAS
                          FROM VIGILANCIA V
                          GROUP BY PROFESOR, CURSO, CONVOCATORIA)X
                    ON X.PROFESOR = P.DNI
WHERE CATEGORIA = 'ASO';

--b) Muestra (con SELECT *) el contenido completo de la vista, ordenado por nombre.

SELECT *
FROM VIGILANCIA_ASOCIADO
ORDER BY NOMBRE;

--c) Modifica la definición de la vista para que:
--  1) desaparezca la columna departamento

CREATE OR REPLACE VIEW VIGILANCIA_ASOCIADO
AS SELECT P.DNI, P.NOMBRE,  X.CURSO, X.CONVOCATORIA, X.VIGILANCIAS
    FROM PROFESOR P JOIN(SELECT PROFESOR, CURSO, CONVOCATORIA, COUNT(*) VIGILANCIAS
                          FROM VIGILANCIA V
                          GROUP BY PROFESOR, CURSO, CONVOCATORIA)X
                    ON X.PROFESOR = P.DNI
WHERE CATEGORIA = 'ASO';


SELECT *
FROM VIGILANCIA_ASOCIADO
ORDER BY NOMBRE;

--2) calcule el número de vigilancias de cada profesor por cada curso, independientemente de la
--convocatoria


CREATE OR REPLACE VIEW VIGILANCIA_ASOCIADO
AS SELECT P.DNI, P.NOMBRE,  X.CURSO,  X.VIGILANCIAS
    FROM PROFESOR P JOIN(SELECT PROFESOR, CURSO,  COUNT(*) VIGILANCIAS
                          FROM VIGILANCIA V
                          GROUP BY PROFESOR, CURSO)X
                    ON X.PROFESOR = P.DNI
WHERE CATEGORIA = 'ASO';

--Vuelve a mostrar la vista (paso b) y comprueba que el paso c) se ha realizado correctamente.

SELECT *
FROM VIGILANCIA_ASOCIADO
ORDER BY NOMBRE;


--d) Inserta una nueva vigilancia del profesor ‘00022233C‘ para el examen de la asignatura ‘1885’ en el
--curso ‘2022/23‘, convocatoria de ‘Junio‘. 

INSERT INTO VIGILANCIA(profesor, asignatura, curso, convocatoria)
VALUES('00022233C','1885','2022/23','Junio');

-- e) Visualiza el contenido de la vista (repite el paso b), y contesta: ¿se aplica el cambio? ¿Por qué?
--Responde dentro de un comentario.

SELECT *
FROM VIGILANCIA_ASOCIADO
ORDER BY NOMBRE;

/*
    Sí se aplica el cambio puesto que las vistan tienen actualización permanente ya que 
    la vista no se ‘crea’ cuando se define, sino cada vez que se consulta.
*/
DROP VIEW VIGILANCIA_ASOCIADO; 

COMMIT;

-- Ejercicio 8

/*
    8. Restricciones de integridad.
    - Redacta en c�digo ANSI SQL dos asertos que aseguren el cumplimiento de estas dos reglas de
    integridad generales:
    a) Aserto 1: �Todo profesor debe tener al menos un tel�fono�.
    b) Aserto 2: �El coordinador de una asignatura debe ser uno de los profesores que la imparten�
    Nota: cada aserto es incumplido por una fila, lo que os ayudar� a comprobar su correcta redacci�n.
    Importante:
    ? Redacta cada aserto utilizando la notaci�n vista en clases de teor�a:
     CREATE ASSERTION nombre_aserto
     CHECK( NOT EXISTS <select que obtiene las filas que incumplir�an el aserto> );
    ? Hay que recordar que Oracle SQL no implementa la sentencia CREATE ASSERTION, pero siempre se
    puede ejecutar la SELECT que incluye, y que por tanto mostrar�a las filas que incumplieran la restricci�n
    de integridad correspondiente, y as� asegurarse de que se est� programando correctamente el aserto. Si
    el resultado de la SELECT devuelve una tabla vac�a, significa que se cumple el aserto.
    ? No hay que programar disparadores (triggers).
*/
     
     
     
/*CREATE ASSERTION RI_profesor_tiene_telefono
CHECK (NOT EXISTS (SELECT *
                    FROM PROFESOR P LEFT JOIN TELEFONO_PROFESOR T
                                    ON P.DNI = T.PROFESOR
                    WHERE T.TELEFONO IS NULL));*/
--Consulta para obtener las filas que incumplen la RI
SELECT *
FROM PROFESOR P LEFT JOIN TELEFONO_PROFESOR T
                ON P.DNI = T.PROFESOR
WHERE T.TELEFONO IS NULL;


/*CREATE ASSERTION RI_coordinador_es_profesor
CHECK (NOT EXISTS (SELECT *
                    FROM ASIGNATURA A JOIN PROFESOR P ON A.COORDINADOR = P.DNI
                    WHERE A.CODIGO <> P.ASIGNATURA));*/
--Consulta para obtener las filas que incumplen la RI
SELECT *
FROM ASIGNATURA A JOIN PROFESOR P ON A.COORDINADOR = P.DNI
WHERE A.CODIGO <> P.ASIGNATURA;

-- Ejercicio 9
     
/*
9. Creaci�n y uso de �ndices.
- La siguiente consulta obtiene los nombres y categor�a de los profesores que vigilan alg�n examen de
3 horas (180 minutos) de duraci�n y con 3 aulas de examen asignadas. La SELECT est�
intencionadamente redactada para incumplir claramente muchas de las Buenas Pr�cticas que hemos
visto en clases de teor�a.
*/
SELECT nombre, categoria
FROM profesor P
     JOIN vigilancia V ON P.dni = V.profesor
     JOIN examen E ON V.asignatura = E.asignatura
         AND V.curso = E.curso
         AND V.convocatoria = E.convocatoria
WHERE e.duracion = 180
     AND 3 = (SELECT COUNT(*)
         FROM aula_examen A
         WHERE A.asignatura = E.asignatura
             AND A.curso = E.curso
             AND A.convocatoria = E.convocatoria);
/*
a) Ejecuta esta consulta en el SQL Developer y visualiza el plan de ejecuci�n mediante el cual el SGBD
Oracle la ha realizado. Para ello pincha en el bot�n �Explicaci�n del plan...� o pulsa la tecla F10. Anota
el primer valor de la columna �COSTE�, que da una medida de lo que le ha costado al SGBD ejecutar la
sentencia. Indica dentro de un comentario cu�l es el valor de COSTE.
*/

--COSTE: 13
                 
/*
b) Escribe una sentencia para crear un �ndice que consiga que la sentencia anterior se ejecute m�s
r�pidamente. F�jate en que contiene una correlaci�n entre la SELECT exterior y la anidada que accede a
AULA_EXAMEN. Eso es lo que hay que acelerar: el acceso a esta tabla v�a las columnas que aparecen en
su WHERE. Recuerda que es posible crear un �ndice sobre varias columnas al mismo tiempo.
*/

CREATE INDEX indice
    ON examen(duracion,asignatura,curso,convocatoria);
-- Con este índice conseguimos que el Coste baje a 39

DROP INDEX indice;

/*
c) Vuelve a ejecutar la misma SELECT y visualiza de nuevo el plan de ejecuci�n. Mira si ha utilizado el
�ndice que has creado y observa si ha cambiado el coste de ejecutar la consulta. Indica dentro de un
comentario 1) si el SGBD Oracle ha usado tu �ndice o no, 2) cu�l es el nuevo valor de COSTE y 3) si ha
mejorado o no respecto de la ejecuci�n previa a la existencia del �ndice.
*/
     --1 Sí, en la columna object_name se puede observar como se usa el índice.
     --2y3 Con este índice conseguimos que el Coste baje a 39
     
     
     
     
     
     
     
     
        
