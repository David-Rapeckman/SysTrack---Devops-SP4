CREATE TABLE usuario (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL COMMENT 'ADMIN ou USER'
);

CREATE TABLE patio (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(255) NOT NULL
);

CREATE TABLE moto (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(20) NOT NULL UNIQUE,
    modelo VARCHAR(50),
    ano INT,
    quilometragem DOUBLE,
    status VARCHAR(20),
    usuario_id BIGINT,
    patio_id BIGINT,
    CONSTRAINT fk_moto_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    CONSTRAINT fk_moto_patio FOREIGN KEY (patio_id) REFERENCES patio(id)
);

INSERT INTO usuario (nome, email, senha, role)
VALUES ('Admin', 'admin@systrack.com', '<SENHA_BCRYPT>', 'ADMIN'),
       ('User Demo', 'user@systrack.com', '<SENHA_BCRYPT>', 'USER');

INSERT INTO patio (nome, endereco)
VALUES ('Pátio Central', 'Rua Principal, 123'),
       ('Pátio Norte', 'Avenida Norte, 456');

INSERT INTO moto (placa, modelo, ano, quilometragem, status, usuario_id, patio_id)
VALUES ('ABC-1234', 'Honda CG 160', 2020, 15000.5, 'FUNCIONAL', 1, 1),
       ('XYZ1D23', 'Yamaha YBR 125', 2019, 12000.3, 'MANUTENCAO', 2, 2);
