//--------------------TABLAS FUERTES
CREATE TABLE SERVICIO (
id_servicio NUMBER(3) NOT NULL,
descripcion VARCHAR2(100) NOT NULL,
costo NUMBER(7) NOT NULL
);

ALTER TABLE SERVICIO
    ADD CONSTRAINT SERVICIO_PK PRIMARY KEY(id_servicio);

CREATE TABLE MARCA (
id_marca NUMBER(2) NOT NULL,
descripcion VARCHAR2(20) NOT NULL);

ALTER TABLE MARCA
    ADD CONSTRAINT MARCA_PK PRIMARY KEY(id_marca);

CREATE TABLE TIPO_AUTOMOVIL (
id_tipo CHAR(3) NOT NULL,
descripcion VARCHAR2(20) NOT NULL);

ALTER TABLE TIPO_AUTOMOVIL
    ADD CONSTRAINT TIPO_AUTOMOVIL_PK PRIMARY KEY(id_tipo);

CREATE TABLE CLIENTE (
rut NUMBER (8)NOT NULL,
dv CHAR(1),
pnombre VARCHAR2(20)NOT NULL,
snombre VARCHAR2(20),
apaterno VARCHAR2(20)NOT NULL,
amaterno VARCHAR2(20)NOT NULL,
telefono VARCHAR(12),
email VARCHAR2(40),
tipo_cli CHAR(1)NOT NULL);

ALTER TABLE CLIENTE
    ADD CONSTRAINT CLIENTE_PK PRIMARY KEY(rut);

CREATE TABLE PAIS (
id_pais NUMBER(3) 
    GENERATED ALWAYS AS IDENTITY
    START WITH 9 INCREMENT BY 3 NOT NULL,
nom_pais VARCHAR2(30) NOT NULL);

ALTER TABLE PAIS
    ADD CONSTRAINT PAIS_PK PRIMARY KEY(id_pais);

CREATE TABLE MECANICO (
cod_mecanico NUMBER(5)
GENERATED ALWAYS AS IDENTITY 
START WITH 460 INCREMENT BY 7 NOT NULL,
pnombre VARCHAR2(20) NOT NULL,
snombre VARCHAR2(20) NOT NULL,
apaterno VARCHAR2(20) NOT NULL,
amaterno VARCHAR2(20) NOT NULL,
bono_jefatura NUMBER(10),
sueldo NUMBER(10) NOT NULL,
monto_impuestos NUMBER(10) NOT NULL,
cod_supervisor NUMBER(5));

ALTER TABLE MECANICO
    ADD CONSTRAINT MECANICO_PK PRIMARY KEY(cod_mecanico);
    
ALTER TABLE MECANICO
    ADD CONSTRAINT MECANICO_FK_MECANICO FOREIGN KEY
    (
    cod_supervisor)
    REFERENCES MECANICO
    (cod_supervisor)
    ;
    
CREATE TABLE CIUDAD (
id_ciudad NUMBER(3) NOT NULL,
nom_ciudad VARCHAR2(30) NOT NULL,
cod_pais NUMBER(3) NOT NULL);

ALTER TABLE CIUDAD
    ADD CONSTRAINT CIUDAD_PK PRIMARY KEY(id_ciudad);
    
ALTER TABLE CIUDAD
    ADD CONSTRAINT CIUDAD_FK_PAIS FOREIGN KEY
    (
    cod_pais)
    REFERENCES PAIS
    (id_pais);

CREATE TABLE SUCURSAL (
id_sucursal CHAR(3) NOT NULL,
nom_sucursal VARCHAR2 (20) NOT NULL,
calle VARCHAR2(20) NOT NULL,
num_calle NUMBER(4) NOT NULL,
cod_ciudad NUMBER(3) NOT NULL);

ALTER TABLE SUCURSAL
    ADD CONSTRAINT SUCURSAL_PK PRIMARY KEY(id_sucursal);
    
ALTER TABLE SUCURSAL
    ADD CONSTRAINT SUCURSAL_FK_CIUDAD FOREIGN KEY
    (
    cod_ciudad
    )
    REFERENCES CIUDAD
    (id_ciudad);
    

CREATE TABLE MODELO (
id_modelo NUMBER(5) NOT NULL,
marca_id NUMBER(2) NOT NULL,
descripcion VARCHAR2(20) NOT NULL);

ALTER TABLE MODELO
    ADD CONSTRAINT MODELO_PK PRIMARY KEY(id_modelo, marca_id);
    
ALTER TABLE MODELO
    ADD CONSTRAINT MODELO_FK_MARCA FOREIGN KEY 
    (
    marca_id
    )
    REFERENCES MARCA
    (id_marca);

//-------------------------------TABLAS DEBILES
CREATE TABLE AUTOMOVIL (
patente CHAR(8) NOT NULL,
annio NUMBER(4) NOT NULL,
cant_puertas NUMBER(1) NOT NULL,
km NUMBER(6) NOT NULL,
color VARCHAR2(30) NOT NULL,
cod_tipo_auto CHAR(3) NOT NULL,
cod_modelo NUMBER(5) NOT NULL,
cod_marca NUMBER(2) NOT NULL,
cl_rut NUMBER(8) NOT NULL);

ALTER TABLE AUTOMOVIL
    ADD CONSTRAINT AUTOMOVIL_PK PRIMARY KEY (patente);
    
ALTER TABLE AUTOMOVIL
    ADD CONSTRAINT AUTOMOVIL_FK_CLIENTE FOREIGN KEY 
    (
    cl_rut
    )
    REFERENCES CLIENTE
    (rut);

ALTER TABLE AUTOMOVIL
    ADD CONSTRAINT AUTOMOVIL_FK_MODELO FOREIGN KEY 
    (
    cod_modelo, cod_marca
    )
    REFERENCES MODELO
    (id_modelo, marca_id);
    
CREATE TABLE MANTENCION (
num_mantencion NUMBER(4) NOT NULL,
cod_sucursal CHAR(3) NOT NULL,
fecha_ingreso DATE NOT NULL,
fecha_salida DATE,
patente_auto CHAR(8),
cod_mecanico NUMBER(5) NOT NULL,
costo_total NUMBER(7) NOT NULL,
estado VARCHAR2(15));

ALTER TABLE MANTENCION
    ADD CONSTRAINT MANTENCION_PK PRIMARY KEY (num_mantencion);
    
ALTER TABLE MANTENCION
    ADD CONSTRAINT MANT_FK_AUTOMOVIL FOREIGN KEY
    (
    patente_auto
    )
    REFERENCES AUTOMOVIL
    (patente);

ALTER TABLE MANTENCION
    ADD CONSTRAINT MANT_FK_MECANICO FOREIGN KEY
    (
    cod_mecanico
    )
    REFERENCES MECANICO
    (cod_mecanico);
    
ALTER TABLE MANTENCION
    ADD CONSTRAINT MANT_FK_SUCURSAL FOREIGN KEY
    (
    cod_sucursal
    )
    REFERENCES SUCURSAL
    (id_sucursal);
    
    
CREATE TABLE DETALLE_SERVICIO(
mantencion_num NUMBER(4) NOT NULL,
cod_servicio NUMBER(3) NOT NULL,
descuento_serv NUMBER(4,3) NOT NULL,
cantidad NUMBER(3) NOT NULL);

ALTER TABLE DETALLE_SERVICIO
    ADD CONSTRAINT DETALLE_SERVICIO_PK PRIMARY KEY(mantencion_num, cod_servicio);
    
ALTER TABLE DETALLE_SERVICIO
    ADD CONSTRAINT DET_SERV_FK_MANTENCION FOREIGN KEY
    (
    mantencion_num
    )
    REFERENCES MANTENCION
    (num_mantencion);

ALTER TABLE DETALLE_SERVICIO
    ADD CONSTRAINT DET_SERV_FK_SERVICIO FOREIGN KEY
    (
    cod_servicio
    )
    REFERENCES SERVICIO
    (id_servicio);
    
CREATE TABLE ESTANDAR (
cl_rut NUMBER(8) NOT NULL,
puntaje_fidelidad NUMBER(10) NOT NULL);

ALTER TABLE ESTANDAR
    ADD CONSTRAINT NORMAL_PK PRIMARY KEY (cl_rut);
    
ALTER TABLE ESTANDAR
    ADD CONSTRAINT NORMAL_FK_CLIENTE FOREIGN KEY
    (
    cl_rut
    )
    REFERENCES CLIENTE
    (rut);

CREATE TABLE PREMIUM (
cl_rut NUMBER(8) NOT NULL,
pesos_clientes NUMBER(10) NOT NULL,
monto_credito NUMBER(10) NOT NULL);

ALTER TABLE PREMIUM
    ADD CONSTRAINT PREMIUM_PK PRIMARY KEY (cl_rut);
    
ALTER TABLE PREMIUM
    ADD CONSTRAINT PREMIUM_FK_CLIENTE FOREIGN KEY
    (
    cl_rut
    )
    REFERENCES CLIENTE
    (rut);
    
//------CASO 2

ALTER TABLE MANTENCION
    DROP (costo_total);
    
ALTER TABLE CLIENTE
    ADD CONSTRAINT EMAIL_UN UNIQUE(email);
    
ALTER TABLE CLIENTE
    ADD CONSTRAINT DV_CK CHECK(dv IN (0,1,2,3,4,5,6,7,8,9,'K'));
    
ALTER TABLE MECANICO
    ADD CONSTRAINT SUELDO_CK CHECK (sueldo > 510000);

ALTER TABLE MANTENCION
    ADD CONSTRAINT ESTADO_CK CHECK (estado IN('RESERVA', 'INGRESADO', 'ENTREGADO', 'ANULADO'));
    
ALTER TABLE DETALLE_SERVICIO
    DROP CONSTRAINT DET_SERV_FK_MANTENCION
    
ALTER TABLE MANTENCION
    DROP CONSTRAINT MANTENCION_PK;
    
ALTER TABLE MANTENCION
    ADD CONSTRAINT MANTENCION_PK PRIMARY KEY(num_mantencion, cod_sucursal);
    
ALTER TABLE DETALLE_SERVICIO
    ADD sucursal_cod CHAR(3);
    
ALTER TABLE DETALLE_SERVICIO
    ADD CONSTRAINT DET_SERV_FK_MANTENCION FOREIGN KEY
    (
    mantencion_num, sucursal_cod
    )
    REFERENCES MANTENCION
    (num_mantencion, cod_sucursal);
    
//-----------------CASO 3
CREATE SEQUENCE SECUENCIA_SERVICIO
START WITH 400
INCREMENT BY 2;

CREATE SEQUENCE SECUENCIA_CIUDAD
START WITH 165
INCREMENT BY 5;


INSERT INTO MECANICO (pnombre, snombre, apaterno, amaterno, bono_jefatura,sueldo, monto_impuestos,cod_supervisor)
    VALUES(
    'Benjamin',
    'Ignacio',
    'Tapia',
    'Pardo',
    NULL,
    650000,
    50000,
    NULL);
    
INSERT INTO MECANICO (pnombre, snombre, apaterno, amaterno, bono_jefatura,sueldo, monto_impuestos,cod_supervisor)
    VALUES(
    'Juan',
    'Ignacio',
    'Lopez',
    'Lopez',
    NULL,
    850000,
    100000,
    NULL);
    
INSERT INTO MECANICO (pnombre, snombre, apaterno, amaterno, bono_jefatura,sueldo, monto_impuestos,cod_supervisor)
    VALUES(
    'Marina',
    'Georgina',
    'Pardo',
    'Pardo',
    50200,
    850000,
    100000,
    467);
    
INSERT INTO MECANICO (pnombre, snombre, apaterno, amaterno, bono_jefatura,sueldo, monto_impuestos,cod_supervisor)
    VALUES(
    'Rafaela',
    'Martina',
    'Carrasco',
    'Carrasco',
    50000,
    1200000,
    120000,
    481);
    
INSERT INTO MECANICO (pnombre, snombre, apaterno, amaterno, bono_jefatura,sueldo, monto_impuestos,cod_supervisor)
    VALUES(
    'Marco',
    'Vallarta',
    'Huenumil',
    'Carrasco',
    50000,
    1200000,
    120000,
    488);

INSERT INTO PAIS (nom_pais)
    VALUES
    (
    'Chile'
    );

INSERT INTO PAIS (nom_pais)
    VALUES
    (
    'Argentina'
    );

INSERT INTO PAIS (nom_pais)
    VALUES
    (
    'Uruguay'
    );

INSERT INTO PAIS (nom_pais)
    VALUES
    (
    'Paraguay'
    )
    ;
    
INSERT INTO PAIS (nom_pais)
    VALUES
    (
    'Peru'
    );
    
INSERT INTO PAIS (nom_pais)
    VALUES
    (
    'Bolivia'
    );

INSERT INTO CIUDAD (id_ciudad, nom_ciudad, cod_pais)
    VALUES
    (
    SECUENCIA_CIUDAD.nextval,
    'Santiago',
    9
    );

INSERT INTO CIUDAD (id_ciudad,nom_ciudad, cod_pais)
    VALUES
    (
    SECUENCIA_CIUDAD.nextval,
    'Lima',
    21
    );

INSERT INTO CIUDAD (id_ciudad,nom_ciudad, cod_pais)
    VALUES
    (SECUENCIA_CIUDAD.nextval,
    'Asunción',
    18
    );

INSERT INTO CIUDAD (id_ciudad,nom_ciudad, cod_pais)
    VALUES
    (
    SECUENCIA_CIUDAD.nextval,
    'Montevideo',
    15
    );

INSERT INTO SUCURSAL (id_sucursal, nom_sucursal, calle, num_calle, cod_ciudad)
    VALUES
    (
    'S01',
    'Los 3 Mosqueteros',
    'Isidora Goyenechea',
    8200,
    180);

INSERT INTO SUCURSAL (id_sucursal, nom_sucursal, calle, num_calle, cod_ciudad)
    VALUES
    (
    'S02',
    'del Valle',
    'Av.Lafayette',
    01213,
    185);


INSERT INTO SERVICIO (id_servicio, descripcion, costo)
    VALUES
    (
    SECUENCIA_SERVICIO.NEXTVAL,
    'Cambio de luces',
    45000
    );
    
INSERT INTO SERVICIO (id_servicio, descripcion, costo)
    VALUES
    (
    SECUENCIA_SERVICIO.NEXTVAL,
    'Revision de frenos',
    30000
    );

INSERT INTO SERVICIO (id_servicio, descripcion, costo)
    VALUES
    (
    SECUENCIA_SERVICIO.NEXTVAL,
    'Reparación Parabrisas',
    80000
    );

INSERT INTO SERVICIO (id_servicio, descripcion, costo)
    VALUES
    (
    SECUENCIA_SERVICIO.NEXTVAL,
    'Reparacion Puerta Trasera',
    95000
    );

INSERT INTO MANTENCION(num_mantencion, cod_sucursal, fecha_ingreso, fecha_salida, patente_auto, cod_mecanico, estado)
    VALUES
    (
    101,
    'S02',
    '12-04-2023',
    NULL,
    NULL,
    502,
    'RESERVA'
    );

//------CASO 4
SELECT 
    cod_mecanico,
    CONCAT(pnombre,apaterno) AS NOMBRE_MECANICO,
    sueldo,
    monto_impuestos,
    (monto_impuestos * 0.8) AS IMPUESTO_REBAJADO,
    sueldo - (monto_impuestos * 0.8) AS SUELDO_REBAJA_IMPUESTOS
FROM MECANICO
ORDER BY sueldo ASC, NOMBRE_MECANICO DESC;

SELECT 
    cod_mecanico,
    CONCAT(pnombre,apaterno)AS NOMBRE_MECANICO,
    sueldo,
    sueldo * 0.05 AS AJUSTE,
    sueldo * 1.05 AS SUELDO_REAJUSTADO
FROM MECANICO
ORDER BY sueldo ASC, NOMBRE_MECANICO DESC;

    