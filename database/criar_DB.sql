-- sql para criar toda a estrutura da base de dados
CREATE DATABASE IF NOT EXISTS `Trab_group`;
USE `Trab_group`;

CREATE TABLE Tipo_cliente (
    id_tipo_cliente INT AUTO_INCREMENT PRIMARY KEY,
    tipo_cliente VARCHAR(50) NOT NULL 
);
CREATE TABLE Tipo_entrega (
id_tipo_entrega int AUTO_INCREMENT PRIMARY key,
tipo_entrega varchar(50)
);
CREATE TABLE Tipo_pagamento(
id_tipo_pagamento INT AUTO_INCREMENT PRIMARY KEY,
tipo_pagamento varchar (255)
);
CREATE TABLE Tipo_contacto (
    id_tipo_contacto INT AUTO_INCREMENT PRIMARY KEY,
    tipo_contacto VARCHAR(50) NOT NULL 
);

CREATE TABLE Tipo_localizacao (
    id_tipo_localizacao INT AUTO_INCREMENT PRIMARY KEY,
    tipo_localizacao VARCHAR(50) NOT NULL 
);

CREATE TABLE Tipo_categoria (
    id_tipo_categoria INT AUTO_INCREMENT PRIMARY KEY,
    tipo_categoria VARCHAR(50) NOT NULL 
);

CREATE TABLE Tipo_produto (
    id_tipo_produto INT AUTO_INCREMENT PRIMARY KEY,
    tipo_produto VARCHAR(100) NOT NULL
);

CREATE TABLE Cdg_postal (
    id_cpostal VARCHAR(20) PRIMARY KEY,
    localidade VARCHAR(100) NOT NULL
);

CREATE TABLE Entidade (
    id_entidade INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    morada VARCHAR(150) NOT NULL,
    pais VARCHAR(100) NOT NULL,
    id_cpostal VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_cpostal) REFERENCES Cdg_postal(id_cpostal) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Cliente (
    id_entidade INT PRIMARY KEY,
    nif VARCHAR(20) NOT NULL ,
    id_tipo_cliente INT NOT NULL,
    FOREIGN KEY (id_entidade) REFERENCES Entidade(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_tipo_cliente) REFERENCES Tipo_cliente(id_tipo_cliente) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Fornecedor (
    id_entidade INT PRIMARY KEY,
    FOREIGN KEY (id_entidade) REFERENCES Entidade(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Categoria_profissional (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    salario DECIMAL(10,2) NOT NULL,
    data_ingresso DATE NOT NULL,
    id_tipo_categoria INT NOT NULL,
    FOREIGN KEY (id_tipo_categoria) REFERENCES Tipo_categoria(id_tipo_categoria) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Localizacao (
    id_localizacao INT AUTO_INCREMENT PRIMARY KEY,
    cidade VARCHAR(100) NOT NULL,
    id_tipo_localizacao INT NOT NULL,
    FOREIGN KEY (id_tipo_localizacao) REFERENCES Tipo_localizacao(id_tipo_localizacao) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Colaborador (
    id_entidade INT PRIMARY KEY,
    id_categoria INT NOT NULL,
    id_localizacao INT NOT NULL,
    FOREIGN KEY (id_entidade) REFERENCES Entidade(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_categoria) REFERENCES Categoria_profissional(id_categoria) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_localizacao) REFERENCES Localizacao(id_localizacao) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Categoria_historico (
    id_historico INT AUTO_INCREMENT PRIMARY KEY,
    designacao_historico VARCHAR(100) NOT NULL,
    salario_historico DECIMAL(10,2)NOT NULL,
    data_ingresso_historico DATE NOT NULL,
    id_colaborador INT NOT NULL,
    FOREIGN KEY (id_colaborador) REFERENCES Colaborador(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Contacto (
    id_contacto INT AUTO_INCREMENT PRIMARY KEY,
    contacto VARCHAR(150) NOT NULL,
    id_tipo_contacto INT NOT NULL,
    id_entidade INT NOT NULL,
    FOREIGN KEY (id_tipo_contacto) REFERENCES Tipo_contacto(id_tipo_contacto) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_entidade) REFERENCES Entidade(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Web_User (
    id_entidade INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    user_ativo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_entidade) REFERENCES Entidade(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Taxa_iva (
    id_taxa INT AUTO_INCREMENT PRIMARY KEY,
    descricao_iva VARCHAR(50) NOT NULL,
    iva_valor DECIMAL(5,2) NOT NULL
);
CREATE TABLE Produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    descricao_breve VARCHAR(150) NOT NULL,
    descricao_completa TEXT,
    marca VARCHAR(100) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    lucro_percentagem DECIMAL(5,2),
    produto_ativo BOOLEAN DEFAULT TRUE,
    imagem MEDIUMBLOB,
    id_tipo_produto INT NOT NULL,
    id_fornecedor INT NOT NULL,
    id_taxa INT NOT NULL,
    FOREIGN KEY (id_tipo_produto) REFERENCES Tipo_produto(id_tipo_produto) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_fornecedor) REFERENCES Fornecedor(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_taxa) REFERENCES Taxa_iva(id_taxa) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Localizacao_Produto (
    id_localizacao INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    PRIMARY KEY (id_localizacao, id_produto),
    FOREIGN KEY (id_localizacao) REFERENCES Localizacao(id_localizacao) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_venda DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_tipo_entrega INT NOT NULL,
    id_tipo_pagamento INT NOT NULL,
    data_prevista_entrega DATE NOT NULL,
    data_entrega DATE,
    id_cliente INT,
    id_colaborador INT,
	FOREIGN KEY (id_tipo_entrega) REFERENCES Tipo_entrega(id_tipo_entrega) ON UPDATE CASCADE ON DELETE RESTRICT,
	FOREIGN KEY (id_tipo_pagamento) REFERENCES Tipo_pagamento(id_tipo_pagamento) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_colaborador) REFERENCES Colaborador(id_entidade) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Venda_Produto (
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario_historico DECIMAL(10,2) NOT NULL,
    iva_historico DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_venda, id_produto),
    FOREIGN KEY (id_venda) REFERENCES Venda(id_venda) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE TABLE Fatura (
    id_fatura INT AUTO_INCREMENT PRIMARY KEY,
    data_emissao DATE NOT NULL DEFAULT (CURRENT_DATE),
    id_venda INT NOT NULL,
    FOREIGN KEY (id_venda) REFERENCES Venda(id_venda) ON UPDATE CASCADE ON DELETE RESTRICT
);
