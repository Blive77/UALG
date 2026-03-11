
-- =========================
-- 1) Dados de referência
-- =========================

INSERT INTO Tipo_cliente (id_tipo_cliente, tipo_cliente) VALUES
(1, 'Individual'),
(2, 'Empresa');

INSERT INTO Tipo_entrega (id_tipo_entrega, tipo_entrega) VALUES
(1, 'CTT'),
(2, 'DHL');

INSERT INTO Tipo_pagamento (id_tipo_pagamento, tipo_pagamento) VALUES
(1, 'Visa'),
(2, 'Transferência Bancária'),
(3, 'MBWay');

INSERT INTO Tipo_contacto (id_tipo_contacto, tipo_contacto) VALUES
(1, 'Telefone'),
(2, 'Telemóvel'),
(3, 'Email'),
(4, 'Instagram'),
(5, 'WhatsApp');

INSERT INTO Tipo_localizacao (id_tipo_localizacao, tipo_localizacao) VALUES
(1, 'Armazém'),
(2, 'Escritório'),
(3, 'Sede');

INSERT INTO Tipo_categoria (id_tipo_categoria, tipo_categoria) VALUES
(1, 'Administrador'),
(2, 'Administivo'),
(3, 'Financeiro'),
(4, 'Gestor de Sistema de informação'),
(5, 'Suporte ao Cliente'),
(6, 'Apoio Logístico'),
(7, 'Programador'),
(8, 'Web Designer'),
(9, 'Marketer');

INSERT INTO Tipo_produto (id_tipo_produto, tipo_produto) VALUES
(1, 'Equipamento Fitness'),
(2, 'Acessórios'),
(3, 'Vestuário'),
(4, 'Suplementos'),
(5, 'Yoga & Pilates'),
(6, 'Recovery & Massagem'),
(7, 'Cardio');

INSERT INTO Cdg_postal (id_cpostal, localidade) VALUES
('1000-001', 'Lisboa'),
('1200-001', 'Lisboa (Bairro Alto)'),
('1500-001', 'Lisboa (Carnide)'),
('1600-001', 'Lisboa (Lumiar)'),

('4000-001', 'Porto'),
('4100-001', 'Porto (Boavista)'),
('4200-001', 'Porto (Paranhos)'),

('8000-001', 'Faro'),
('8700-001', 'Olhão'),
('8800-001', 'Tavira'),
('8200-001', 'Albufeira'),
('8600-001', 'Lagos'),

('3000-001', 'Coimbra'),
('3810-001', 'Aveiro'),
('4710-001', 'Braga'),
('4900-001', 'Viana do Castelo'),
('5000-001', 'Vila Real'),
('5400-001', 'Chaves'),
('6000-001', 'Castelo Branco');

INSERT INTO Taxa_iva (id_taxa, descricao_iva, iva_valor) VALUES
(1, 'IVA 23%', 0.23);

INSERT INTO Localizacao (id_localizacao, cidade, id_tipo_localizacao) VALUES
(1, 'Lisboa', 3),   -- Sede Lisboa (1)
(2, 'Lisboa', 1),   -- Armazém (1)
(3, 'Porto', 2),    -- Escritório no Porto (2)
(4, 'Faro', 2);     -- Escritório em Faro (2)

-- =========================
-- 2) Adicionar Colaboradores
-- =========================
--   Nome: Joana Moreira
--   Morada: Rua das Flores 12
--   País: Portugal
--   Código Postal: 1000-001
--   Categoria Profissional: Administrador (id_tipo_categoria = 1)
--   Salário: 2500.00€
--   Data de Ingresso: 2024-01-10
--   Localização: Sede Lisboa (id_localizacao = 1)
--   Contactos:
--       - Telemóvel: +351910001001
--       - Email: joana.moreira@empresa.pt
--   Utilizador Web:
--       - Username: joana.moreira
--       - Password: hash123_joana		
--       - Ativo: TRUE

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (1, 'Joana Moreira', 'Rua das Flores 12', 'Portugal', '1000-001');

INSERT INTO Categoria_profissional (id_categoria, salario, data_ingresso, id_tipo_categoria)
VALUES (1, 2500.00, '2024-01-10', 1);  -- Administrador

INSERT INTO Colaborador (id_entidade, id_categoria, id_localizacao)
VALUES (1, 1, 1); -- Sede Lisboa

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES 
(1, '+351910001001', 2, 1), -- Telemóvel
(2, 'joana.moreira@empresa.pt', 3, 1); -- Email

INSERT INTO Web_User (id_entidade, username, password_hash, user_ativo)
VALUES (1, 'joana.moreira', SHA2('hash123_joana', 512), TRUE);


--   Nome: Marco Gouveia
--   Morada: Avenida do Parque 45
--   País: Portugal
--   Código Postal: 1500-001
--   Categoria Profissional: Programador (id_tipo_categoria = 7)
--   Salário: 2000.00€
--   Data de Ingresso: 2024-02-01
--   Localização: Porto (id_localizacao = 3)
--   Contactos:
--       - Telemóvel: +351910002002
--       - Email: marco.gouveia@empresa.pt
--   Utilizador Web:
--       - Username: marco.gouveia
--       - Password: hash123_marco (SHA2)
--       - Ativo: TRUE

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (2, 'Marco Gouveia', 'Avenida do Parque 45', 'Portugal', '1500-001');

INSERT INTO Categoria_profissional (id_categoria, salario, data_ingresso, id_tipo_categoria)
VALUES (2, 2000.00, '2024-02-01', 7);

INSERT INTO Colaborador (id_entidade, id_categoria, id_localizacao)
VALUES (2, 2, 3);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES 
(3, '+351910002002', 2, 2),
(4, 'marco.gouveia@empresa.pt', 3, 2);

INSERT INTO Web_User (id_entidade, username, password_hash, user_ativo)
VALUES (2, 'marco.gouveia', SHA2('hash123_marco', 512), TRUE);

--   Nome: Sara Monteiro
--   Morada: Rua do Carvalho 8
--   País: Portugal
--   Código Postal: 4100-001
--   Categoria Profissional: Marketer (id_tipo_categoria = 9)
--   Salário: 1500.00€
--   Data de Ingresso: 2024-03-12
--   Localização: Porto (id_localizacao = 3)
--   Contactos:
--       - Telemóvel: +351910003003
--       - Email: sara.monteiro@empresa.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (3, 'Sara Monteiro', 'Rua do Carvalho 8', 'Portugal', '4100-001');

INSERT INTO Categoria_profissional (id_categoria, salario, data_ingresso, id_tipo_categoria)
VALUES (3, 1500.00, '2024-03-12', 9);

INSERT INTO Colaborador (id_entidade, id_categoria, id_localizacao)
VALUES (3, 3, 3);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES 
(5, '+351910003003', 2, 3),
(6, 'sara.monteiro@empresa.pt', 3, 3);

--   Nome: Bruno Silveira
--   Morada: Travessa do Moinho 3
--   País: Portugal
--   Código Postal: 8000-001
--   Categoria Profissional: Financeiro (id_tipo_categoria = 3)
--   Salário: 1700.00€
--   Data de Ingresso: 2024-01-22
--   Localização: Faro (id_localizacao = 4)
--   Contactos:
--       - Telemóvel: +351910004004
--       - Email: bruno.silveira@empresa.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (4, 'Bruno Silveira', 'Travessa do Moinho 3', 'Portugal', '8000-001');

INSERT INTO Categoria_profissional (id_categoria, salario, data_ingresso, id_tipo_categoria)
VALUES (4, 1700.00, '2024-01-22', 3);

INSERT INTO Colaborador (id_entidade, id_categoria, id_localizacao)
VALUES (4, 4, 4);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES 
(7, '+351910004004', 2, 4),
(8, 'bruno.silveira@empresa.pt', 3, 4);

--   Nome: Helena Duarte
--   Morada: Rua do Sol 27
--   País: Portugal
--   Código Postal: 8700-001
--   Categoria Profissional: Administrativo (id_tipo_categoria = 2)
--   Salário: 1300.00€
--   Data de Ingresso: 2024-05-05
--   Localização: Lisboa (Armazém) – id_localizacao = 2
--   Contactos:
--       - Telemóvel: +351910005005
--       - Email: helena.duarte@empresa.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (5, 'Helena Duarte', 'Rua do Sol 27', 'Portugal', '8700-001');

INSERT INTO Categoria_profissional (id_categoria, salario, data_ingresso, id_tipo_categoria)
VALUES (5, 1300.00, '2024-05-05', 2);

INSERT INTO Colaborador (id_entidade, id_categoria, id_localizacao)
VALUES (5, 5, 2);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES 
(9, '+351910005005', 2, 5),
(10, 'helena.duarte@empresa.pt', 3, 5);

--   Nome: Diogo Farias
--   Morada: Estrada Nova 101
--   País: Portugal
--   Código Postal: 3810-001
--   Categoria Profissional: Gestor de Sistema de Informação (id_tipo_categoria = 4)
--   Salário: 2200.00€
--   Data de Ingresso: 2024-04-20
--   Localização: Sede Lisboa (id_localizacao = 1)
--   Contactos:
--       - Telemóvel: +351910006006
--       - Email: diogo.farias@empresa.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (6, 'Diogo Farias', 'Estrada Nova 101', 'Portugal', '3810-001');

INSERT INTO Categoria_profissional (id_categoria, salario, data_ingresso, id_tipo_categoria)
VALUES (6, 2200.00, '2024-04-20', 4);

INSERT INTO Colaborador (id_entidade, id_categoria, id_localizacao)
VALUES (6, 6, 1);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES 
(11, '+351910006006', 2, 6),
(12, 'diogo.farias@empresa.pt', 3, 6);

--   Nome: Carla Teixeira
--   Morada: Avenida Central 90
--   País: Portugal
--   Código Postal: 4710-001
--   Categoria Profissional: Suporte ao Cliente (id_tipo_categoria = 5)
--   Salário: 1200.00€
--   Data de Ingresso: 2024-07-10
--   Localização: Porto (id_localizacao = 3)
--   Contactos:
--       - Telemóvel: +351910007007
--       - Email: carla.teixeira@empresa.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (7, 'Carla Teixeira', 'Avenida Central 90', 'Portugal', '4710-001');

INSERT INTO Categoria_profissional (id_categoria, salario, data_ingresso, id_tipo_categoria)
VALUES (7, 1200.00, '2024-07-10', 5);

INSERT INTO Colaborador (id_entidade, id_categoria, id_localizacao)
VALUES (7, 7, 3);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES 
(13, '+351910007007', 2, 7),
(14, 'carla.teixeira@empresa.pt', 3, 7);

-- =========================
-- 3) Fornecedores (entidades + fornecedor + contacto)
-- =========================
--   Nome: FitPower Distribuição Lda
--   Morada: Parque Industrial 21
--   País: Portugal
--   Código Postal: 3000-001
--   Categoria: Fornecedor de Equipamento Fitness
--   Contactos:
--       - Telefone: 212300111
--       - Email: geral@fitpower.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (100, 'FitPower Distribuição Lda', 'Parque Industrial 21', 'Portugal', '3000-001');

INSERT INTO Fornecedor (id_entidade)
VALUES (100);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(15, '212300111', 1, 100),
(16, 'geral@fitpower.pt', 3, 100);

--   Nome: StrongGear Importações SA
--   Morada: Zona Logística 9
--   País: Portugal
--   Código Postal: 3810-001
--   Categoria: Fornecedor de Máquinas de Cardio
--   Contactos:
--       - Telefone: 225100200
--       - Email: contacto@stronggear.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (101, 'StrongGear Importações SA', 'Zona Logística 9', 'Portugal', '3810-001');

INSERT INTO Fornecedor (id_entidade)
VALUES (101);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(17, '225100200', 1, 101),
(18, 'contacto@stronggear.pt', 3, 101);

--   Nome: ZenSports Comércio Internacional
--   Morada: Rua das Empresas 44
--   País: Portugal
--   Código Postal: 4100-001
--   Categoria: Fornecedor de Acessórios e Yoga
--   Contactos:
--       - Telefone: 229440330
--       - Email: info@zensports.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (102, 'ZenSports Comércio Internacional', 'Rua das Empresas 44', 'Portugal', '4100-001');

INSERT INTO Fornecedor (id_entidade)
VALUES (102);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(19, '229440330', 1, 102),
(20, 'info@zensports.pt', 3, 102);

--   Nome: NutriPro Suplementos
--   Morada: Avenida Comercial 88
--   País: Portugal
--   Código Postal: 4710-001
--   Categoria: Fornecedor de Suplementos e Nutrição
--   Contactos:
--       - Telefone: 239880221
--       - Email: suporte@nutripro.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (103, 'NutriPro Suplementos', 'Avenida Comercial 88', 'Portugal', '4710-001');

INSERT INTO Fornecedor (id_entidade)
VALUES (103);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(21, '239880221', 1, 103),
(22, 'suporte@nutripro.pt', 3, 103);

--   Nome: GlobalFit Equipamentos
--   Morada: Rua Industrial 5
--   País: Portugal
--   Código Postal: 4900-001
--   Categoria: Fornecedor de Máquinas Pesadas e Estruturas
--   Contactos:
--       - Telefone: 258990440
--       - Email: vendas@globalfit.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (104, 'GlobalFit Equipamentos', 'Rua Industrial 5', 'Portugal', '4900-001');

INSERT INTO Fornecedor (id_entidade)
VALUES (104);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(23, '258990440', 1, 104),
(24, 'vendas@globalfit.pt', 3, 104);

-- =========================
-- 4) Clientes (entidades + cliente + contactos)
-- =========================

--   Nome: João Ferreira
--   Morada: Rua da Liberdade 19
--   País: Portugal
--   Código Postal: 1200-001
--   Tipo Cliente: Individual (id_tipo_cliente = 1)
--   NIF: 245789123
--   Contactos:
--       - Telemóvel: +351920111222
--       - Email: joao.ferreira@mail.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (200, 'João Ferreira', 'Rua da Liberdade 19', 'Portugal', '1200-001');

INSERT INTO Cliente (id_entidade, nif, id_tipo_cliente)
VALUES (200, '245789123', 1);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(25, '+351920111222', 2, 200),
(26, 'joao.ferreira@mail.pt', 3, 200);

--   Nome: Maria Cardoso
--   Morada: Estrada Nova 33
--   País: Portugal
--   Código Postal: 1600-001
--   Tipo Cliente: Individual (id_tipo_cliente = 1)
--   NIF: 315998441
--   Contactos:
--       - Telemóvel: +351921223344
--       - Email: maria.cardoso@mail.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (201, 'Maria Cardoso', 'Estrada Nova 33', 'Portugal', '1600-001');

INSERT INTO Cliente (id_entidade, nif, id_tipo_cliente)
VALUES (201, '315998441', 1);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(27, '+351921223344', 2, 201),
(28, 'maria.cardoso@mail.pt', 3, 201);

--   Nome: TechPrime Solutions Lda
--   Morada: Avenida Empresarial 99
--   País: Portugal
--   Código Postal: 4000-001
--   Tipo Cliente: Empresa (id_tipo_cliente = 2)
--   NIF: 509887661
--   Contactos:
--       - Telefone: 225889100
--       - Email: info@techprime.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (202, 'TechPrime Solutions Lda', 'Avenida Empresarial 99', 'Portugal', '4000-001');

INSERT INTO Cliente (id_entidade, nif, id_tipo_cliente)
VALUES (202, '509887661', 2);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(29, '225889100', 1, 202),
(30, 'info@techprime.pt', 3, 202);

--   Nome: GreenWave Outdoors SA
--   Morada: Parque Industrial Norte 7
--   País: Portugal
--   Código Postal: 5000-001
--   Tipo Cliente: Empresa (id_tipo_cliente = 2)
--   NIF: 508772991
--   Contactos:
--       - Telefone: 259771300
--       - Email: contacto@greenwave.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (203, 'GreenWave Outdoors SA', 'Parque Industrial Norte 7', 'Portugal', '5000-001');

INSERT INTO Cliente (id_entidade, nif, id_tipo_cliente)
VALUES (203, '508772991', 2);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(31, '259771300', 1, 203),
(32, 'contacto@greenwave.pt', 3, 203);

--   Nome: Inês Barata
--   Morada: Rua do Horizonte 50
--   País: Portugal
--   Código Postal: 4710-001
--   Tipo Cliente: Individual (id_tipo_cliente = 1)
--   NIF: 298334550
--   Contactos:
--       - Telemóvel: +351934556677
--       - Email: ines.barata@mail.pt

INSERT INTO Entidade (id_entidade, nome, morada, pais, id_cpostal)
VALUES (204, 'Inês Barata', 'Rua do Horizonte 50', 'Portugal', '4710-001');

INSERT INTO Cliente (id_entidade, nif, id_tipo_cliente)
VALUES (204, '298334550', 1);

INSERT INTO Contacto (id_contacto, contacto, id_tipo_contacto, id_entidade)
VALUES
(33, '+351934556677', 2, 204),
(34, 'ines.barata@mail.pt', 3, 204);


-- =========================
-- 5) Produtos (fornecedor, tipo_produto, taxa_iva)
-- =========================

--   Descrição Breve: Halter 10kg
--   Descrição Completa: Halter de ferro fundido 10kg
--   Marca: FitPower
--   Preço Unitário: 29.90€
--   Lucro Percentagem: 30%
--   Ativo: TRUE
--   Tipo Produto: Equipamento Fitness (id_tipo_produto = 1)
--   Fornecedor: FitPower Distribuição Lda (id_entidade = 100)
--   IVA: 23% (id_taxa = 1)
--   Stock Inicial:
--        Armazém Lisboa (id_localizacao = 2): 20 unidades

INSERT INTO Produto (id_produto, descricao_breve, descricao_completa, marca, preco_unitario, lucro_percentagem, produto_ativo, imagem, id_tipo_produto, id_fornecedor, id_taxa)
VALUES (1000, 'Halter 10kg', 'Halter de ferro fundido 10kg', 'FitPower', 29.90, 0.30, TRUE, NULL, 1, 100, 1);

INSERT INTO Localizacao_Produto (id_localizacao, id_produto, quantidade)
VALUES (2, 1000, 20);

--   Descrição Breve: Tapete Yoga Premium
--   Descrição Completa: Tapete antiderrapante 186x61cm
--   Marca: ZenSports
--   Preço Unitário: 24.50€
--   Lucro Percentagem: 40%
--   Ativo: TRUE
--   Tipo Produto: Yoga & Pilates (id_tipo_produto = 5)
--   Fornecedor: ZenSports Comércio Internacional (id_entidade = 102)
--   IVA: 23% (id_taxa = 1)
--   Stock Inicial:
--        Armazém Lisboa (id_localizacao = 2): 50 unidades

INSERT INTO Produto (id_produto, descricao_breve, descricao_completa, marca, preco_unitario, lucro_percentagem, produto_ativo, imagem, id_tipo_produto, id_fornecedor, id_taxa)
VALUES (1001, 'Tapete Yoga Premium', 'Tapete antiderrapante 186x61cm', 'ZenSports', 24.50, 0.40, TRUE, NULL, 5, 102, 1);
INSERT INTO Localizacao_Produto (id_localizacao, id_produto, quantidade)
VALUES (2, 1001, 50);

--   Descrição Breve: Rolo Massagem
--   Descrição Completa: Rolo para recuperação muscular 30cm
--   Marca: RelaxPro
--   Preço Unitário: 15.00€
--   Lucro Percentagem: 35%
--   Ativo: TRUE
--   Tipo Produto: Recovery & Massagem (id_tipo_produto = 6)
--   Fornecedor: StrongGear Importações SA (id_entidade = 101)
--   IVA: 23% (id_taxa = 1)
--   Stock Inicial:
--        Armazém Faro (id_localizacao = 4): 30 unidades

INSERT INTO Produto (id_produto, descricao_breve, descricao_completa, marca, preco_unitario, lucro_percentagem, produto_ativo, imagem, id_tipo_produto, id_fornecedor, id_taxa)
VALUES (1002, 'Rolo Massagem', 'Rolo para recuperação muscular 30cm', 'RelaxPro', 15.00, 0.35, TRUE, NULL, 6, 101, 1);

INSERT INTO Localizacao_Produto (id_localizacao, id_produto, quantidade)
VALUES (4, 1002, 30);

--   Descrição Breve: Camisola Treino M
--   Descrição Completa: Camisola microfibra tamanho M
--   Marca: MoveWear
--   Preço Unitário: 19.90€
--   Lucro Percentagem: 50%
--   Ativo: TRUE
--   Tipo Produto: Vestuário (id_tipo_produto = 3)
--   Fornecedor: GlobalFit Equipamentos (id_entidade = 104)
--   IVA: 23% (id_taxa = 1)
--   Stock Inicial:
--        Sede Lisboa (id_localizacao = 1): 15 unidades

INSERT INTO Produto (id_produto, descricao_breve, descricao_completa, marca, preco_unitario, lucro_percentagem, produto_ativo, imagem, id_tipo_produto, id_fornecedor, id_taxa)
VALUES (1003, 'Camisola Treino M', 'Camisola microfibra tamanho M', 'MoveWear', 19.90, 0.50, TRUE, NULL, 3, 104, 1);

INSERT INTO Localizacao_Produto (id_localizacao, id_produto, quantidade)
VALUES (1, 1003, 15);

--   Descrição Breve: Luvas de Treino Pro
--   Descrição Completa: Luvas antideslizantes com reforço
--   Marca: FitPower
--   Preço Unitário: 12.00€
--   Lucro Percentagem: 45%
--   Ativo: TRUE
--   Tipo Produto: Acessórios (id_tipo_produto = 2)
--   Fornecedor: FitPower Distribuição Lda (id_entidade = 100)
--   IVA: 23% (id_taxa = 1)
--   Stock Inicial:
--        Armazém Lisboa (id_localizacao = 2): 60 unidades

INSERT INTO Produto (id_produto, descricao_breve, descricao_completa, marca, preco_unitario, lucro_percentagem, produto_ativo, imagem, id_tipo_produto, id_fornecedor, id_taxa)
VALUES (1004, 'Luvas Treino Pro', 'Luvas antideslizantes com reforço', 'FitPower', 12.00, 0.45, TRUE, NULL, 2, 100, 1);

INSERT INTO Localizacao_Produto (id_localizacao, id_produto, quantidade)
VALUES (2, 1004, 60);

--   Descrição Breve: Barra Olímpica 20kg
--   Descrição Completa: Barra profissional 220cm – capacidade 320kg
--   Marca: GlobalFit
--   Preço Unitário: 159.00€
--   Lucro Percentagem: 35%
--   Ativo: TRUE
--   Tipo Produto: Musculação (id_tipo_produto = 6? ERRADO → 6 é massagem)
--   Tipo Produto Correto: Equipamento Fitness Pesado (id_tipo_produto = 1)
--   Fornecedor: GlobalFit Equipamentos (id_entidade = 104)
--   IVA: 23% (id_taxa = 1)
--   Stock Inicial:
--        Armazém Faro (id_localizacao = 4): 10 unidades

INSERT INTO Produto (id_produto, descricao_breve, descricao_completa, marca, preco_unitario, lucro_percentagem, produto_ativo, imagem, id_tipo_produto, id_fornecedor, id_taxa)
VALUES (1005, 'Barra Olímpica 20kg', 'Barra profissional 220cm – capacidade 320kg', 'GlobalFit', 159.00, 0.35, TRUE, NULL, 1, 104, 1);

INSERT INTO Localizacao_Produto (id_localizacao, id_produto, quantidade)
VALUES (4, 1005, 10);

--   Descrição Breve: Multivitamínico Pro
--   Descrição Completa: Suplemento diário 120 cápsulas
--   Marca: NutriPro
--   Preço Unitário: 18.90€
--   Lucro Percentagem: 55%
--   Ativo: TRUE
--   Tipo Produto: Suplementos (id_tipo_produto = 4)
--   Fornecedor: NutriPro Suplementos (id_entidade = 103)
--   IVA: 23% (id_taxa = 1)
--   Stock Inicial:
--        Sede Lisboa (id_localizacao = 1): 40 unidades

INSERT INTO Produto (id_produto, descricao_breve, descricao_completa, marca, preco_unitario, lucro_percentagem, produto_ativo, imagem, id_tipo_produto, id_fornecedor, id_taxa)
VALUES (1006, 'Multivitamínico Pro', 'Suplemento diário 120 cápsulas', 'NutriPro', 18.90, 0.55, TRUE, NULL, 4, 103, 1);

INSERT INTO Localizacao_Produto (id_localizacao, id_produto, quantidade)
VALUES (1, 1006, 40);

-- =========================
-- 6) Registo de Vendas + Venda_Produto + Fatura
-- =========================
-- =========================================================
-- VENDA 1 – Ficha Informativa
-- =========================================================
-- Cliente: João Ferreira (id_cliente = 200)
-- Colaborador responsável: Joana Moreira (id_colaborador = 1)
-- Tipo Entrega: CTT (1)
-- Pagamento: MBWay (3)
-- Produtos:
--   1x Halter 10kg (1000)
--   2x Tapete Yoga Premium (1001)
-- =========================================================

INSERT INTO Venda VALUES
(5000,'2025-12-01 10:30:00',1,3,'2025-12-05','2025-12-04',200,1);

-- Produto 1000 (1 un)
SET @ID_PRODUTO = 1000;
SET @QTD = 1;
INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5000,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

-- Produto 1001 (2 un)
SET @ID_PRODUTO = 1001;
SET @QTD = 2;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5000,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

-- Fatura
INSERT INTO Fatura VALUES (9000,'2025-12-01',5000);

-- =========================================================
-- VENDA 2 – Ficha Informativa
-- =========================================================
--   Cliente: TechPrime Solutions Lda (id_cliente = 202)
--   Colaborador responsável: Marco Gouveia (id_colaborador = 2)
--   Tipo de Entrega: DHL (id_tipo_entrega = 2)
--   Tipo de Pagamento: Transferência Bancária (id_tipo_pagamento = 2)
--   Data da Venda: 2025-12-03 15:45:00
--   Data Prevista de Entrega: 2025-12-08
--   Data de Entrega: NULL
--   Produtos Vendidos:
--        - 10x Luvas Treino Pro (1004)
--        - 3x Barra Olímpica 20kg (1005)
--   Fatura: 9001
-- =========================================================

INSERT INTO Venda VALUES
(5001,'2025-12-03 15:45:00',2,2,'2025-12-08',NULL,202,2);

-- Produto 1004 (10 un)
SET @ID_PRODUTO = 1004;
SET @QTD = 10;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5001,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

-- Produto 1005 (3 un)
SET @ID_PRODUTO = 1005;
SET @QTD = 3;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5001,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

INSERT INTO Fatura VALUES (9001,'2025-12-03',5001);

-- =========================================================
-- VENDA 3 – Ficha Informativa
-- =========================================================
--   Cliente: Maria Cardoso (id_cliente = 201)
--   Colaborador responsável: Sara Monteiro (id_colaborador = 3)
--   Tipo de Entrega: CTT (id_tipo_entrega = 1)
--   Tipo de Pagamento: Visa (id_tipo_pagamento = 1)
--   Data da Venda: 2025-12-05 11:20:00
--   Data Prevista de Entrega: 2025-12-09
--   Data de Entrega: 2025-12-08
--   Produtos Vendidos:
--        - 1x Multivitamínico Pro (1006)
--        - 1x Camisola Treino M (1003)
--   Fatura: 9002
-- =========================================================

INSERT INTO Venda VALUES
(5002,'2025-12-05 11:20:00',1,1,'2025-12-09','2025-12-08',201,3);

-- Produto 1006 (1 un)
SET @ID_PRODUTO = 1006;
SET @QTD = 1;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5002,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

-- Produto 1003 (1 un)
SET @ID_PRODUTO = 1003;
SET @QTD = 1;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5002,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

INSERT INTO Fatura VALUES (9002,'2025-12-05',5002);

-- =========================================================
-- VENDA 4 – Ficha Informativa
-- =========================================================
--   Cliente: GreenWave Outdoors SA (id_cliente = 203)
--   Colaborador responsável: Bruno Silveira (id_colaborador = 4)
--   Tipo de Entrega: DHL (id_tipo_entrega = 2)
--   Tipo de Pagamento: Visa (id_tipo_pagamento = 1)
--   Data da Venda: 2025-12-06 16:10:00
--   Data Prevista de Entrega: 2025-12-10
--   Data de Entrega: NULL
--   Produtos Vendidos:
--        - 5x Halter 10kg (1000)
--   Fatura: 9003
-- =========================================================

INSERT INTO Venda VALUES
(5003,'2025-12-06 16:10:00',2,1,'2025-12-10',NULL,203,4);

-- Produto 1000 (5 un)
SET @ID_PRODUTO = 1000;
SET @QTD = 5;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5003,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

INSERT INTO Fatura VALUES (9003,'2025-12-06',5003);

-- =========================================================
-- VENDA 5 – Ficha Informativa
-- =========================================================
--   Cliente: Inês Barata (id_cliente = 204)
--   Colaborador responsável: Helena Duarte (id_colaborador = 5)
--   Tipo de Entrega: CTT (id_tipo_entrega = 1)
--   Tipo de Pagamento: MBWay (id_tipo_pagamento = 3)
--   Data da Venda: 2025-12-08 09:15:00
--   Data Prevista de Entrega: 2025-12-12
--   Data de Entrega: 2025-12-11
--   Produtos Vendidos:
--        - 2x Rolo Massagem (1002)
--        - 1x Luvas Treino Pro (1004)
--   Fatura: 9004
-- =========================================================

INSERT INTO Venda VALUES
(5004,'2025-12-08 09:15:00',1,3,'2025-12-12','2025-12-11',204,5);

-- Produto 1002 (2 un)
SET @ID_PRODUTO = 1002;
SET @QTD = 2;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5004,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

-- Produto 1004 (1 un)
SET @ID_PRODUTO = 1004;
SET @QTD = 1;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5004,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

INSERT INTO Fatura VALUES (9004,'2025-12-08',5004);

-- =========================================================
-- VENDA 6 – Ficha Informativa
-- =========================================================
--   Cliente: João Ferreira (id_cliente = 200)
--   Colaborador responsável: Diogo Farias (id_colaborador = 6)
--   Tipo de Entrega: CTT (id_tipo_entrega = 1)
--   Tipo de Pagamento: Transferência Bancária (id_tipo_pagamento = 2)
--   Data da Venda: 2025-12-10 14:00:00
--   Data Prevista de Entrega: 2025-12-14
--   Data de Entrega: NULL
--   Produtos Vendidos:
--        - 1x Barra Olímpica 20kg (1005)
--   Fatura: 9005
-- =========================================================

INSERT INTO Venda VALUES
(5005,'2025-12-10 14:00:00',1,2,'2025-12-14',NULL,200,6);

-- Produto 1005 (1 un)
SET @ID_PRODUTO = 1005;
SET @QTD = 1;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5005,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

INSERT INTO Fatura VALUES (9005,'2025-12-10',5005);

-- =========================================================
-- VENDA 7 – Ficha Informativa
-- =========================================================
--   Cliente: TechPrime Solutions Lda (id_cliente = 202)
--   Colaborador responsável: Carla Teixeira (id_colaborador = 7)
--   Tipo de Entrega: DHL (id_tipo_entrega = 2)
--   Tipo de Pagamento: MBWay (id_tipo_pagamento = 3)
--   Data da Venda: 2025-12-12 10:50:00
--   Data Prevista de Entrega: 2025-12-16
--   Data de Entrega: NULL
--   Produtos Vendidos:
--        - 3x Tapete Yoga Premium (1001)
--        - 1x Multivitamínico Pro (1006)
--   Fatura: 9006
-- =========================================================

INSERT INTO Venda VALUES
(5006,'2025-12-12 10:50:00',2,3,'2025-12-16',NULL,202,7);

-- Produto 1001 (3 un)
SET @ID_PRODUTO = 1001;
SET @QTD = 3;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5006,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

-- Produto 1006 (1 un)
SET @ID_PRODUTO = 1006;
SET @QTD = 1;

INSERT INTO Venda_Produto (id_venda, id_produto, quantidade, preco_unitario_historico, iva_historico)
SELECT
    5006,
    @ID_PRODUTO,
    @QTD,
    p.preco_unitario,
    t.iva_valor
FROM Produto p
JOIN Taxa_iva t ON p.id_taxa = t.id_taxa
WHERE p.id_produto = @ID_PRODUTO;

-- UPDATE stock
UPDATE Localizacao_Produto
SET quantidade = quantidade - @QTD
WHERE id_produto = @ID_PRODUTO 
ORDER BY quantidade DESC 
LIMIT 1;

INSERT INTO Fatura VALUES (9006,'2025-12-12',5006);

