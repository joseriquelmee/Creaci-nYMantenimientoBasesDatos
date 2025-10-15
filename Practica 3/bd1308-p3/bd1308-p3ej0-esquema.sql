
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

--EJERCICIO 0
DROP TABLE vigilancia CASCADE CONSTRAINTS;
DROP TABLE examen CASCADE CONSTRAINTS;
DROP TABLE profesor CASCADE CONSTRAINTS;
DROP TABLE asignatura CASCADE CONSTRAINTS;
DROP TABLE DEPARTAMENTO CASCADE CONSTRAINTS;
DROP TABLE TELEFONO_PROFESOR CASCADE CONSTRAINTS;
DROP TABLE AULA_EXAMEN CASCADE CONSTRAINTS;
DROP TABLE AULA CASCADE CONSTRAINTS;




--A�ADIR EN PROFESOR CLAVE AJENA A DEPARTAMENTO

CREATE TABLE profesor(
    dni CHAR(9) NOT NULL,
    nombre VARCHAR2(12) NOT NULL,
    email VARCHAR2(30),
    categoria VARCHAR2(3) NOT NULL,
    departamento CHAR(5) NOT NULL,
    creditos NUMBER(2) NOT NULL,
    asignatura CHAR(4) NOT NULL,
    CONSTRAINT prof_pk PRIMARY KEY(dni),
    CONSTRAINT prof_ak UNIQUE(email),
    CONSTRAINT prof_cat_ok CHECK(categoria IN ('CU', 'TU', 'CEU', 'TEU', 'AYD', 'ASO', 'CD')),
    CONSTRAINT prof_cred_ok CHECK(creditos>0)
);

--ANADIR FOREIGN KEY A DEPARTAMENTO
CREATE TABLE asignatura(
    codigo CHAR(4) NOT NULL,
    nombre VARCHAR2(50) NOT NULL,
    cuatrimestre CHAR(1) NOT NULL,
    departamento CHAR(5) NOT NULL,
    prerrequisito CHAR(4),
    coordinador CHAR(9) NOT NULL,
    CONSTRAINT asig_pk PRIMARY KEY(codigo),
    CONSTRAINT asig_ak UNIQUE(coordinador),
    CONSTRAINT asig_fk_prof FOREIGN KEY(coordinador) REFERENCES profesor(dni),
                                --ON DELETE NO ACTION ON UPDATE CASCADE
    CONSTRAINT aisg_fk_ant FOREIGN KEY(prerrequisito) REFERENCES asignatura(codigo),
                                --ON DELETE SET NULL ON UPDATE CASCADE
    CONSTRAINT asig_cuatri CHECK(cuatrimestre IN ('0', '1', '2')),
    CONSTRAINT asig_cod CHECK(codigo <> prerrequisito)
);

ALTER TABLE profesor ADD CONSTRAINT prof_fk_asig FOREIGN KEY (asignatura) REFERENCES asignatura (codigo);
                                --ON DELETE NO ACTION ON UPDATE CASCADE
                             
CREATE TABLE examen(
    curso CHAR(9) NOT NULL,
    convocatoria VARCHAR2(10) NOT NULL,
    fecha_hora DATE NOT NULL,
    duracion NUMBER(3) NOT NULL,
    asignatura CHAR(4) NOT NULL,
    CONSTRAINT exam_pk PRIMARY KEY(asignatura, curso, convocatoria),
    CONSTRAINT exam_fk_asig FOREIGN KEY(asignatura) REFERENCES asignatura(codigo),
                                --ON DELETE CASCADE ON UPDATE CASCADE
    CONSTRAINT exam_convo_ok CHECK(convocatoria IN ('Enero', 'Junio', 'Julio')),
    CONSTRAINT exam_dur_ok CHECK(duracion > 0)
);   


CREATE TABLE vigilancia(
    profesor CHAR(9) NOT NULL,
    asignatura CHAR(4) NOT NULL,
    curso CHAR(9) NOT NULL,
    convocatoria VARCHAR2(10) NOT NULL,
    CONSTRAINT vigil_pk PRIMARY KEY(profesor, asignatura, curso, convocatoria),
    CONSTRAINT vigil_fk_prof FOREIGN KEY(profesor) REFERENCES profesor(dni),
                                --ON DELETE NO ACTION ON UPDATE CASCADE
    CONSTRAINT vigil_fk_exam FOREIGN KEY(asignatura, curso, convocatoria) REFERENCES examen(asignatura, curso, convocatoria)
                                --ON DELETE CASCADE ON UPDATE CASCADE
);


-- Tabla DEPARTAMENTO 
CREATE TABLE departamento (
  siglas	CHAR(5)	NOT NULL,
  nombre	VARCHAR2(50)	NOT NULL,
  cuantos_profesores NUMBER(2) DEFAULT 0 NOT NULL,
	CONSTRAINT departamento_pk PRIMARY KEY(siglas),
	CONSTRAINT departamento_ak UNIQUE(nombre)
);

-- Clave ajena PROFESOR --> DEPARTAMENTO
ALTER TABLE profesor ADD
  CONSTRAINT profesor_fk_departamento
    FOREIGN KEY(departamento) 
		REFERENCES departamento(siglas);
		--ON DELETE NO ACTION ON UPDATE CASCADE

-- Clave ajena ASIGNATURA --> DEPARTAMENTO
ALTER TABLE asignatura ADD
  CONSTRAINT asignatura_fk_departamento
    FOREIGN KEY(departamento)
		REFERENCES departamento(siglas);
		--ON DELETE NO ACTION ON UPDATE CASCADE

CREATE TABLE aula(
  codigo     CHAR(4)      NOT NULL,
  capacidad      NUMBER(3)    NOT NULL,
  puestos_examen NUMBER(3)    NOT NULL,
  nombre         VARCHAR2(30)  NULL,
  centro         VARCHAR2(25)  NOT NULL, 
  CONSTRAINT aula_pk PRIMARY KEY (codigo),
  CONSTRAINT aula_check1 CHECK (capacidad > 0), 
  CONSTRAINT aula_check2 CHECK (puestos_examen >= 0)
);

CREATE TABLE aula_examen( 
  aula	       CHAR(4) NOT NULL,
  asignatura   CHAR(4) NOT NULL,
  curso	       CHAR(9) NOT NULL,
  convocatoria VARCHAR2(10),
  CONSTRAINT aula_examen_pk
   PRIMARY KEY(aula,asignatura,curso,convocatoria),
  CONSTRAINT aula_examen_fk_aula
    FOREIGN KEY (aula) 
    REFERENCES aula(codigo),
	--ON DELETE NO ACTION ON UPDATE CASCADE
  CONSTRAINT aula_examen_fk_examen
 	FOREIGN KEY (asignatura, curso, convocatoria)
 	REFERENCES examen(asignatura, curso, convocatoria) 
		--ON DELETE CASCADE ON UPDATE CASCADE
 );

CREATE TABLE telefono_profesor (
  profesor CHAR(9)   NOT NULL,
  telefono NUMBER(9) NOT NULL,
  PRIMARY KEY(profesor, telefono),
  CONSTRAINT telefono_profesor_fk_profesor
    FOREIGN KEY (profesor) 
	  REFERENCES profesor(dni)
		--ON DELETE CASCADE ON UPDATE CASCADE
);