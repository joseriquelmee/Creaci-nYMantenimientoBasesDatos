
/*
Asignatura: Bases de Datos
Curso: 2023/24 
Convocatoria: junio

Practica: P1. Diseno Logico
---------------------------
Cuenta Oracle: bd1308
Estudiante(s): 
Alfonso Gim�nez Matea
Jos� Riquelme Flores
---------------------------
*/


/*
DROP TABLE vigilancia;
DROP TABLE examen;
DROP TABLE profesor CASCADE CONSTRAINTS;
DROP TABLE asignatura;
*/

CREATE TABLE profesor(
    dni CHAR(9) NOT NULL,
    nombre VARCHAR2(12) NOT NULL,
    email VARCHAR2(30),
    categoria VARCHAR2(3) NOT NULL,
    siglas CHAR(4) NOT NULL,
    creditos NUMBER(2) NOT NULL,
    codigo CHAR(4) NOT NULL,
    CONSTRAINT prof_pk PRIMARY KEY(dni),
    CONSTRAINT prof_ak UNIQUE(email),
    CONSTRAINT prof_cat_ok CHECK(categoria IN ('CU', 'TU', 'CEU', 'TEU', 'AYD', 'ASO', 'CD')),
    CONSTRAINT prof_cred_ok CHECK(creditos>0)
);


CREATE TABLE asignatura(
    codigo CHAR(4) NOT NULL,
    nombre VARCHAR2(12) NOT NULL,
    cuatrimestre CHAR(1) NOT NULL,
    siglas CHAR(4) NOT NULL,
    anterior CHAR(4),
    profesor CHAR(9) NOT NULL,
    CONSTRAINT asig_pk PRIMARY KEY(codigo),
    CONSTRAINT asig_ak UNIQUE(profesor),
    CONSTRAINT asig_fk_prof FOREIGN KEY(profesor) REFERENCES profesor(dni),
                                --ON DELETE NO ACTION ON UPDATE CASCADE
    CONSTRAINT aisg_fk_ant FOREIGN KEY(anterior) REFERENCES asignatura(codigo),
                                --ON DELETE SET NULL ON UPDATE CASCADE
    CONSTRAINT asig_cuatri CHECK(cuatrimestre IN ('0', '1', '2')),
    CONSTRAINT asig_cod CHECK(codigo <> anterior)
);

ALTER TABLE profesor ADD CONSTRAINT prof_fk_asig FOREIGN KEY (codigo) REFERENCES asignatura (codigo);
                                --ON DELETE NO ACTION ON UPDATE CASCADE
                                 
CREATE TABLE examen(
    curso NUMBER(1) NOT NULL,
    convocatoria CHAR(5) NOT NULL,
    fecha DATE NOT NULL,
    hora DATE NOT NULL,
    duracion NUMBER(3) NOT NULL,
    codigo CHAR(4) NOT NULL,
    CONSTRAINT exam_pk PRIMARY KEY(codigo, curso, convocatoria),
    CONSTRAINT exam_fk_asig FOREIGN KEY(codigo) REFERENCES asignatura(codigo),
                                --ON DELETE CASCADE ON UPDATE CASCADE
    CONSTRAINT exam_convo_ok CHECK(convocatoria IN ('ENERO', 'JUNIO', 'JULIO')),
    CONSTRAINT exam_dur_ok CHECK(duracion > 0)
);   

CREATE TABLE vigilancia(
    profesor CHAR(9) NOT NULL,
    codigo CHAR(4) NOT NULL,
    curso NUMBER(1) NOT NULL,
    convocatoria CHAR(5) NOT NULL,
    CONSTRAINT vigil_pk PRIMARY KEY(profesor, codigo, curso, convocatoria),
    CONSTRAINT vigil_fk_prof FOREIGN KEY(profesor) REFERENCES profesor(dni),
                                --ON DELETE NO ACTION ON UPDATE CASCADE
    CONSTRAINT vigil_fk_exam FOREIGN KEY(codigo, curso, convocatoria) REFERENCES examen(codigo, curso, convocatoria)
                                --ON DELETE CASCADE ON UPDATE CASCADE
);
