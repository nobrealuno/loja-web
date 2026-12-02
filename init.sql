CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE TABLE produtos (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao VARCHAR(255),
    preco NUMERIC(10,2) NOT NULL CHECK (preco >= 0)
);CREATE TABLE usuarios (id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, nome VARCHAR(120) NOT NULL, email VARCHAR(150) UNIQUE NOT NULL, senha VARCHAR(255) NOT NULL);
INSERT INTO produtos (nome, preco) VALUES ('Mouse USB',49.90),('Teclado',89.90),('Headset',129.90),('Monitor',799.00),('Webcam',159.90);
INSERT INTO usuarios (nome,email,senha) VALUES ('Fernando','fernando@ifto.com',crypt('ifto2026',gen_salt('bf')));
