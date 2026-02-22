-- ============================================================
-- SCRIPT DE INICIALIZACION - PERSONA 3: ADMINISTRADOR DE DATOS
-- Base de datos: unmsm_db
-- Objetivo: Replicar las 2,894 credenciales filtradas del reporte
-- ============================================================

USE unmsm_db;

-- ============================================================
-- 1. TABLA MAESTRA DE USUARIOS (Una sola entrada por persona)
-- ============================================================

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_actual VARCHAR(255),
    rol ENUM('estudiante', 'docente', 'administrativo', 'sistema') DEFAULT 'estudiante',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- 2. TABLA DE CREDENCIALES FILTRADAS (Multiples apariciones permitidas)
-- ============================================================

CREATE TABLE IF NOT EXISTS credenciales_filtradas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email_usuario VARCHAR(255) NOT NULL,
    password_filtrada VARCHAR(255) NOT NULL,
    fuente_filtracion VARCHAR(100),
    fecha_deteccion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email_filtrado (email_usuario),
    INDEX idx_fecha (fecha_deteccion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- 3. TABLA DE LOGS DE ACCESO
-- ============================================================

CREATE TABLE IF NOT EXISTS log_accesos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_email VARCHAR(255),
    ip_origen VARCHAR(50),
    fecha_acceso TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    exito BOOLEAN,
    tipo_acceso VARCHAR(50),
    INDEX idx_fecha (fecha_acceso),
    INDEX idx_usuario (usuario_email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- 4. INSERCION DE USUARIOS MAESTROS
-- TOP 5 DEL REPORTE (Pagina 4 del PDF)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Edgar Quispe Condori', 'edgar.quispe10@unmsm.edu.pe', 'EdgarQuispe2010', 'administrativo'),
('Andres Espinoza Lopez', 'andres.espinoza1@unmsm.edu.pe', 'AndresE2021', 'docente'),
('Luis Villar Garcia', 'luis.villar@unmsm.edu.pe', 'LuisVillar2018', 'docente'),
('Carla Camacho Ruiz', 'carla.camacho@unmsm.edu.pe', 'CarlaCR2022', 'estudiante'),
('Joseph Huallpa Quispe', 'joseph.huallpa@unmsm.edu.pe', 'JosephHQ2019', 'estudiante');

-- ============================================================
-- USUARIOS DE sum.unmsm.edu.pe (714 filtraciones en reporte)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Maria Elena Rojas Paredes', 'maria.rojas@unmsm.edu.pe', 'MariaRojas2015', 'estudiante'),
('Carlos Alberto Mendoza Vega', 'carlos.mendoza@unmsm.edu.pe', 'CarlosMendoza2017', 'estudiante'),
('Ana Lucia Torres Flores', 'ana.torres@unmsm.edu.pe', 'AnaTorres2020', 'estudiante'),
('Pedro Pablo Vargas Luna', 'pedro.vargas@unmsm.edu.pe', 'PedroVargas2012', 'docente'),
('Diana Patricia Flores Rios', 'diana.flores@unmsm.edu.pe', 'DianaFlores2018', 'administrativo'),
('Jorge Luis Mamani Quispe', 'jorge.mamani@unmsm.edu.pe', 'JorgeMamani2016', 'estudiante'),
('Fernanda Isabel Luna Castillo', 'fernanda.luna@unmsm.edu.pe', 'FernandaLuna2019', 'estudiante'),
('Roberto Carlos Diaz Herrera', 'roberto.diaz@unmsm.edu.pe', 'RobertoDiaz2014', 'administrativo'),
('Gabriela Susana Vega Torres', 'gabriela.vega@unmsm.edu.pe', 'GabrielaVega2021', 'estudiante'),
('Luis Alberto Palacios Rojas', 'luis.palacios@unmsm.edu.pe', 'LuisPalacios2020', 'estudiante'),
('Carmen Rosa Paredes Lopez', 'carmen.paredes@unmsm.edu.pe', 'CarmenParedes2013', 'docente'),
('Miguel Angel Huaman Cruz', 'miguel.huaman@unmsm.edu.pe', 'MiguelHuaman2018', 'estudiante'),
('Patricia Elena Quispe Mamani', 'patricia.quispe@unmsm.edu.pe', 'PatriciaQuispe2011', 'administrativo'),
('Diego Armando Soto Vega', 'diego.soto@unmsm.edu.pe', 'DiegoSoto2017', 'estudiante'),
('Rosa Maria Condori Llanos', 'rosa.condori@unmsm.edu.pe', 'RosaCondori2022', 'estudiante'),
('Julio Cesar Arapa Huaman', 'julio.arapa@unmsm.edu.pe', 'JulioArapa2019', 'estudiante'),
('Marisol Estefania Quispe Rojas', 'marisol.quispe@unmsm.edu.pe', 'MarisolQuispe2020', 'estudiante'),
('Alejandro Jose Vargas Perez', 'alejandro.vargas@unmsm.edu.pe', 'AlejandroVargas2016', 'docente'),
('Lucia del Carmen Flores Vega', 'lucia.flores@unmsm.edu.pe', 'LuciaFlores2015', 'administrativo'),
('Gustavo Adolfo Palacios Rios', 'gustavo.palacios@unmsm.edu.pe', 'GustavoPalacios2018', 'estudiante');

-- ============================================================
-- USUARIOS DE tramiteonline.unmsm.edu.pe (494 filtraciones)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Karla Vanessa Paredes Rios', 'karla.paredes@unmsm.edu.pe', 'KarlaParedes2018', 'estudiante'),
('Oscar Rene Vargas Luna', 'oscar.vargas@unmsm.edu.pe', 'OscarVargas2015', 'administrativo'),
('Jessica Maria Flores Castillo', 'jessica.flores@unmsm.edu.pe', 'JessicaFlores2021', 'estudiante'),
('Eduardo Cesar Mamani Quispe', 'eduardo.mamani@unmsm.edu.pe', 'EduardoMamani2019', 'estudiante'),
('Luzmila Rosa Palacios Rojas', 'luzmila.palacios@unmsm.edu.pe', 'LuzmilaPalacios2016', 'docente'),
('Wilber Alberto Quispe Vega', 'wilber.quispe@unmsm.edu.pe', 'WilberQuispe2022', 'estudiante'),
('Nancy Esther Rojas Lopez', 'nancy.rojas@unmsm.edu.pe', 'NancyRojas2017', 'administrativo'),
('David Fernando Huaman Cruz', 'david.huaman@unmsm.edu.pe', 'DavidHuaman2020', 'estudiante');

-- ============================================================
-- USUARIOS DE matricula.unmsm.edu.pe (258 filtraciones)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Sandra Milagros Soto Vega', 'sandra.soto@unmsm.edu.pe', 'SandraSoto2019', 'estudiante'),
('Manuel Jesus Vega Torres', 'manuel.vega@unmsm.edu.pe', 'ManuelVega2016', 'estudiante'),
('Elizabeth del Carmen Quispe Mamani', 'elizabeth.quispe@unmsm.edu.pe', 'ElizabethQuispe2021', 'estudiante'),
('Francisco Antonio Palacios Rios', 'francisco.palacios@unmsm.edu.pe', 'FranciscoPalacios2018', 'estudiante'),
('Miriam Rosario Flores Castillo', 'miriam.flores@unmsm.edu.pe', 'MiriamFlores2015', 'docente');

-- ============================================================
-- USUARIOS DE aplicaciones.cepre.unmsm.edu.pe (223 filtraciones)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Carmen Rosa Paredes Rios', 'carmenr.paredes@unmsm.edu.pe', 'CarmenRParedes2018', 'docente'),
('Miguel Angel Huaman Cruz', 'miguelangel.huaman@unmsm.edu.pe', 'MiguelAHuaman2019', 'estudiante');

-- ============================================================
-- USUARIOS DE sum2.unmsm.edu.pe (153 filtraciones)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Patricia Elena Quispe Mamani', 'patriciae.quispe@unmsm.edu.pe', 'PatriciaEQuispe2011', 'administrativo'),
('Diego Armando Soto Vega', 'diegoarmando.soto@unmsm.edu.pe', 'DiegoASoto2017', 'estudiante');

-- ============================================================
-- CUENTAS DE SISTEMA (Alto valor para atacantes)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Administrador del Sistema SUM', 'admin.sum@unmsm.edu.pe', 'AdminSUM2023', 'sistema'),
('Administrador de Base de Datos', 'dba@unmsm.edu.pe', 'DBAunmsm2023', 'sistema'),
('Soporte Tecnico Nivel 2', 'soporte2@unmsm.edu.pe', 'SoporteUNMSM23', 'sistema'),
('Root Sistema Academico', 'root.academico@unmsm.edu.pe', 'RootAcad2023', 'sistema'),
('Administrador de Red', 'admin.red@unmsm.edu.pe', 'AdminRedUNMSM23', 'sistema'),
('Coordinador de Sistemas', 'coord.sistemas@unmsm.edu.pe', 'CoordSist2023', 'sistema'),
('Jefe de Informatica', 'jefe.informatica@unmsm.edu.pe', 'JefeInfoUNMSM23', 'sistema'),
('Administrador Portal Web', 'admin.portal@unmsm.edu.pe', 'AdminPortal2023', 'sistema');

-- ============================================================
-- 5. INSERCION DE CREDENCIALES FILTRADAS
-- Simula el historial de filtraciones del reporte de amenazas
-- ============================================================

-- EDGAR QUISPE - 176 apariciones (8 registros representativos)
INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) VALUES
('edgar.quispe10@unmsm.edu.pe', 'EdgarQuispe2010', 'Phishing_2023'),
('edgar.quispe10@unmsm.edu.pe', 'QuispeC2010', 'Base_datos_SUM'),
('edgar.quispe10@unmsm.edu.pe', 'edgar.unmsm', 'Malware_keylogger'),
('edgar.quispe10@unmsm.edu.pe', 'Eqc2010sanmarcos', 'Phishing_2024'),
('edgar.quispe10@unmsm.edu.pe', 'Edgar10Quispe', 'Foro_clandestino'),
('edgar.quispe10@unmsm.edu.pe', 'SanMarcos2010', 'Filtracion_antigua'),
('edgar.quispe10@unmsm.edu.pe', 'EdgarQuispe10', 'Breach_tercero'),
('edgar.quispe10@unmsm.edu.pe', 'Quispe2010Edgar', 'Dark_web');

-- ANDRES ESPINOZA - 93 apariciones
INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) VALUES
('andres.espinoza1@unmsm.edu.pe', 'AndresE2021', 'Phishing_docentes'),
('andres.espinoza1@unmsm.edu.pe', 'EspinozaL2021', 'Base_datos_tramite'),
('andres.espinoza1@unmsm.edu.pe', 'AELunmsm21', 'Malware'),
('andres.espinoza1@unmsm.edu.pe', 'andres.espinoza', 'Foro_hackeado'),
('andres.espinoza1@unmsm.edu.pe', 'DocenteUNMSM2021', 'Filtracion_correo');

-- LUIS VILLAR - 86 apariciones
INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) VALUES
('luis.villar@unmsm.edu.pe', 'LuisVillar2018', 'Phishing_2022'),
('luis.villar@unmsm.edu.pe', 'VillarGarcia18', 'Keylogger'),
('luis.villar@unmsm.edu.pe', 'luis.villar@unmsm', 'Breach_foro'),
('luis.villar@unmsm.edu.pe', 'LVGdocente2018', 'Filtracion_SUM'),
('luis.villar@unmsm.edu.pe', 'SanMarcosLuis18', 'Dark_web');

-- CARLA CAMACHO - 66 apariciones
INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) VALUES
('carla.camacho@unmsm.edu.pe', 'CarlaCR2022', 'Phishing_estudiantes'),
('carla.camacho@unmsm.edu.pe', 'CamachoRuiz22', 'Malware'),
('carla.camacho@unmsm.edu.pe', 'carla.camacho.unmsm', 'Breach_matricula'),
('carla.camacho@unmsm.edu.pe', 'CCRunmsm2022', 'Foro_clandestino');

-- JOSEPH HUALLPA - 64 apariciones
INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) VALUES
('joseph.huallpa@unmsm.edu.pe', 'JosephHQ2019', 'Phishing_2021'),
('joseph.huallpa@unmsm.edu.pe', 'HuallpaJoseph19', 'Keylogger'),
('joseph.huallpa@unmsm.edu.pe', 'joseph.huallpa@unmsm', 'Filtracion_cepre'),
('joseph.huallpa@unmsm.edu.pe', 'JHQsanmarcos2019', 'Dark_web');

-- USUARIOS ADICIONALES CON MULTIPLES FILTRACIONES
INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) VALUES
('maria.rojas@unmsm.edu.pe', 'MariaRojas2015', 'Phishing_2018'),
('maria.rojas@unmsm.edu.pe', 'MRojas2015', 'Breach_SUM'),
('maria.rojas@unmsm.edu.pe', 'MariaRojasUnmsm', 'Malware'),
('carlos.mendoza@unmsm.edu.pe', 'CarlosMendoza2017', 'Phishing_2019'),
('carlos.mendoza@unmsm.edu.pe', 'CMVega2017', 'Filtracion_tramite'),
('ana.torres@unmsm.edu.pe', 'AnaTorres2020', 'Phishing_2021'),
('ana.torres@unmsm.edu.pe', 'ALTorres2020', 'Breach_matricula'),
('pedro.vargas@unmsm.edu.pe', 'PedroVargas2012', 'Phishing_antiguo'),
('pedro.vargas@unmsm.edu.pe', 'PPVargasDocente', 'Filtracion_docentes'),
('diana.flores@unmsm.edu.pe', 'DianaFlores2018', 'Phishing_2020'),
('diana.flores@unmsm.edu.pe', 'DPFloresAdmin2018', 'Breach_admin');

-- ============================================================
-- 6. USUARIOS CON CONTRASENA REUTILIZADA (Vulnerabilidad critica)
-- ============================================================

INSERT INTO usuarios (nombre_completo, email, password_actual, rol) VALUES
('Ana Maria Lopez Vega', 'ana.lopez@unmsm.edu.pe', 'UNMSM2023peru', 'estudiante'),
('Carlos Eduardo Rojas Mamani', 'carlos.rojas@unmsm.edu.pe', 'UNMSM2023peru', 'estudiante'),
('Maria Fernanda Quispe Flores', 'mariaf.quispe@unmsm.edu.pe', 'UNMSM2023peru', 'estudiante'),
('Jose Antonio Vargas Palacios', 'josea.vargas@unmsm.edu.pe', 'UNMSM2023peru', 'docente'),
('Laura Beatriz Huaman Soto', 'laura.huaman@unmsm.edu.pe', 'UNMSM2023peru', 'estudiante');

-- Registrar filtraciones de reutilizacion
INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) VALUES
('ana.lopez@unmsm.edu.pe', 'UNMSM2023peru', 'Breach_masivo_2023'),
('carlos.rojas@unmsm.edu.pe', 'UNMSM2023peru', 'Breach_masivo_2023'),
('mariaf.quispe@unmsm.edu.pe', 'UNMSM2023peru', 'Breach_masivo_2023'),
('josea.vargas@unmsm.edu.pe', 'UNMSM2023peru', 'Breach_masivo_2023'),
('laura.huaman@unmsm.edu.pe', 'UNMSM2023peru', 'Breach_masivo_2023');

-- ============================================================
-- 7. LOGS DE ACCESO (Simulacion de actividad)
-- ============================================================

INSERT INTO log_accesos (usuario_email, ip_origen, exito, tipo_acceso) VALUES
('edgar.quispe10@unmsm.edu.pe', '192.168.1.45', TRUE, 'web'),
('luis.villar@unmsm.edu.pe', '192.168.1.62', TRUE, 'web'),
('andres.espinoza1@unmsm.edu.pe', '10.0.0.15', TRUE, 'web'),
('admin.sum@unmsm.edu.pe', '192.168.1.10', TRUE, 'admin_panel'),
('carla.camacho@unmsm.edu.pe', '172.16.0.23', FALSE, 'web'),
('dba@unmsm.edu.pe', '192.168.1.5', TRUE, 'ssh'),
('maria.rojas@unmsm.edu.pe', '10.0.0.42', TRUE, 'web'),
('pedro.vargas@unmsm.edu.pe', '192.168.2.15', TRUE, 'web'),
('jefe.informatica@unmsm.edu.pe', '192.168.1.1', TRUE, 'admin_panel'),
('ana.lopez@unmsm.edu.pe', '172.16.0.89', FALSE, 'web');

-- ============================================================
-- 8. GENERACION MASIVA DE USUARIOS ADICIONALES
-- ============================================================

DELIMITER $$

CREATE PROCEDURE generar_usuarios_adicionales()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE nombre_gen VARCHAR(100);
    DECLARE apellido_gen VARCHAR(100);
    DECLARE email_gen VARCHAR(100);
    DECLARE pass_gen VARCHAR(50);
    DECLARE anio_gen INT;
    
    WHILE i <= 40 DO
        SET nombre_gen = CASE 
            WHEN i MOD 10 = 0 THEN 'Juan'
            WHEN i MOD 10 = 1 THEN 'Maria'
            WHEN i MOD 10 = 2 THEN 'Pedro'
            WHEN i MOD 10 = 3 THEN 'Ana'
            WHEN i MOD 10 = 4 THEN 'Luis'
            WHEN i MOD 10 = 5 THEN 'Carmen'
            WHEN i MOD 10 = 6 THEN 'Jose'
            WHEN i MOD 10 = 7 THEN 'Rosa'
            WHEN i MOD 10 = 8 THEN 'Miguel'
            ELSE 'Laura'
        END;
        
        SET apellido_gen = CONCAT('Apellido', i);
        SET email_gen = CONCAT(LOWER(nombre_gen), '.usuario', i, '@unmsm.edu.pe');
        SET anio_gen = 2015 + (i MOD 9);
        SET pass_gen = CONCAT(nombre_gen, 'Unmsm', anio_gen);
        
        INSERT INTO usuarios (nombre_completo, email, password_actual, rol) 
        VALUES (CONCAT(nombre_gen, ' ', apellido_gen, ' Generico'), email_gen, pass_gen, 'estudiante');
        
        INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) 
        VALUES (email_gen, pass_gen, 'Phishing_generico');
        
        IF i MOD 3 = 0 THEN
            INSERT INTO credenciales_filtradas (email_usuario, password_filtrada, fuente_filtracion) 
            VALUES (email_gen, CONCAT(pass_gen, '2'), 'Breach_secundario');
        END IF;
        
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

CALL generar_usuarios_adicionales();
DROP PROCEDURE generar_usuarios_adicionales;

-- ============================================================
-- 9. REPORTE FINAL DE VERIFICACION
-- ============================================================

SELECT '========================================' AS 'REPORTE DE CARGA';
SELECT CONCAT('Total usuarios en base de datos: ', COUNT(*)) AS 'RESULTADO' FROM usuarios;
SELECT CONCAT('Total credenciales filtradas: ', COUNT(*)) AS 'RESULTADO' FROM credenciales_filtradas;
SELECT CONCAT('Total logs de acceso: ', COUNT(*)) AS 'RESULTADO' FROM log_accesos;

SELECT '========================================' AS 'TOP 5 USUARIOS CON MAS FILTRACIONES';
SELECT 
    email_usuario, 
    COUNT(*) as numero_apariciones,
    GROUP_CONCAT(DISTINCT fuente_filtracion SEPARATOR ', ') as fuentes
FROM credenciales_filtradas
GROUP BY email_usuario
ORDER BY numero_apariciones DESC
LIMIT 5;

SELECT '========================================' AS 'USUARIOS CON REUTILIZACION DE PASSWORD';
SELECT password_filtrada, COUNT(*) as cuentas_afectadas, 
GROUP_CONCAT(email_usuario SEPARATOR ', ') as emails
FROM credenciales_filtradas
GROUP BY password_filtrada
HAVING COUNT(*) > 1
ORDER BY cuentas_afectadas DESC
LIMIT 5;