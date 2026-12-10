CREATE DATABASE IF NOT EXISTS viajesaventura_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE viajesaventura_db;

CREATE TABLE usuario (
    id INT NOT NULL AUTO_INCREMENT,
    rut VARCHAR(15) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    clave_hash VARCHAR(255) NOT NULL,

    CONSTRAINT pk_usuario
        PRIMARY KEY (id),

    CONSTRAINT uq_usuario_rut
        UNIQUE (rut),

    CONSTRAINT uq_usuario_correo
        UNIQUE (correo)
) ENGINE = InnoDB;

CREATE TABLE administrador (
    id_usuario INT NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    nivel_acceso INT NOT NULL,

    CONSTRAINT pk_administrador
        PRIMARY KEY (id_usuario),

    CONSTRAINT fk_administrador_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE destino (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200) NOT NULL,
    costo DECIMAL(10, 2) NOT NULL,
    actividades VARCHAR(200) NOT NULL,

    CONSTRAINT pk_destino
        PRIMARY KEY (id),

    CONSTRAINT chk_destino_costo
        CHECK (costo >= 0)
) ENGINE = InnoDB;

CREATE TABLE paquete_turistico (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    cupos_totales INT NOT NULL,

    CONSTRAINT pk_paquete_turistico
        PRIMARY KEY (id),

    CONSTRAINT chk_paquete_fechas
        CHECK (fecha_fin >= fecha_inicio),

    CONSTRAINT chk_paquete_precio
        CHECK (precio >= 0),

    CONSTRAINT chk_paquete_cupos
        CHECK (cupos_totales > 0)
) ENGINE = InnoDB;

CREATE TABLE paquete_destino (
    id_paquete INT NOT NULL,
    id_destino INT NOT NULL,

    -- Evita repetir un mismo destino dentro de un paquete.
    CONSTRAINT pk_paquete_destino
        PRIMARY KEY (id_paquete, id_destino),

    CONSTRAINT fk_paquete_destino_paquete
        FOREIGN KEY (id_paquete)
        REFERENCES paquete_turistico (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT fk_paquete_destino_destino
        FOREIGN KEY (id_destino)
        REFERENCES destino (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE reserva (
    id INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    id_paquete INT NOT NULL,
    monto DECIMAL(10, 2) NOT NULL,
    fecha_reserva DATE NOT NULL,
    estado VARCHAR(100) NOT NULL DEFAULT 'confirmada',

    CONSTRAINT pk_reserva
        PRIMARY KEY (id),

    CONSTRAINT fk_reserva_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT fk_reserva_paquete
        FOREIGN KEY (id_paquete)
        REFERENCES paquete_turistico (id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT chk_reserva_monto
        CHECK (monto >= 0),

    CONSTRAINT chk_reserva_estado
        CHECK (estado IN ('confirmada', 'cancelada')),

    -- Facilita consultar el historial de un usuario.
    INDEX idx_reserva_usuario_fecha (
        id_usuario,
        fecha_reserva
    ),

    -- Facilita contar reservas confirmadas de un paquete.
    INDEX idx_reserva_paquete_estado (
        id_paquete,
        estado
    )
) ENGINE = InnoDB;

