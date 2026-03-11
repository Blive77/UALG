use Trab_group;

-- 1)
-- Consultas que permitam listar os clientes, colaboradores, fornecedores e produtos,
-- ordenados alfabeticamente pelos respetivos nomes ou designações;

-- listar os clientes
CREATE OR REPLACE VIEW clientes_nome_lista AS
SELECT Entidade.*, Cliente.nif, Tipo_cliente.tipo_cliente FROM Entidade
JOIN Cliente ON Cliente.id_entidade = Entidade.id_entidade
JOIN Tipo_cliente ON Tipo_cliente.id_tipo_cliente = Cliente.id_tipo_cliente
ORDER BY Entidade.nome;

-- listar os colaboradores
CREATE OR REPLACE VIEW colaboradores_nome_lista AS
SELECT Entidade.*,Categoria_profissional.salario, Categoria_profissional.data_ingresso, Tipo_categoria.tipo_categoria, Localizacao.cidade, Tipo_localizacao.tipo_localizacao FROM Entidade
JOIN Colaborador ON Colaborador.id_entidade = Entidade.id_entidade
JOIN Localizacao ON Localizacao.id_localizacao = Colaborador.id_localizacao
JOIN Tipo_localizacao ON Tipo_localizacao.id_tipo_localizacao = Localizacao.id_tipo_localizacao
JOIN Categoria_profissional On Categoria_profissional.id_categoria = Colaborador.id_categoria
Join Tipo_categoria On Tipo_categoria.id_tipo_categoria = Categoria_profissional.id_tipo_categoria
ORDER BY Entidade.nome;

-- listar os fornecedores
CREATE OR REPLACE VIEW fornecedores_nome_lista AS
SELECT Entidade.* FROM Entidade 
JOIN Fornecedor ON Fornecedor.id_entidade = Entidade.id_entidade
ORDER BY Entidade.nome;

-- listar os produtos
CREATE OR REPLACE VIEW produto_nome_lista AS
SELECT Produto.id_produto, Produto.descricao_breve, Produto.descricao_completa, Produto.marca, Produto.preco_unitario, CONCAT(Produto.lucro_percentagem*100,'%') AS lucro_percentagem, Produto.imagem,Tipo_produto.Tipo_produto, Entidade.nome AS Fornecedor, Taxa_iva.descricao_iva  FROM Produto
JOIN Tipo_produto ON Tipo_produto.id_tipo_produto = Produto.id_tipo_produto
JOIN Entidade ON Entidade.id_entidade = Produto.id_fornecedor
JOIN Taxa_iva ON Taxa_iva.id_taxa = Produto.id_taxa
ORDER BY Produto.descricao_breve;


-- 2)
-- Listar as vendas efetuadas aos clientes que ainda não tenham sido entregues;
CREATE OR REPLACE VIEW vendas_nao_entregues AS
SELECT * FROM Venda
WHERE data_entrega IS NULL;


-- 3)
-- Calcular o valor a pagar por cada cliente, em cada venda efetuada, onde deverá incluir o
-- preço de custo unitário do produto, a margem de lucro do produto, a quantidade vendida,
-- ao qual deverá ser adicionado o IVA;

CREATE OR REPLACE VIEW valor_pagar_por_cliente AS
SELECT v.id_venda, e.nome AS cliente, vp.id_produto, p.descricao_breve,
    round((p.preco_unitario / (1 + p.lucro_percentagem)),2) AS preco_custo_unitario,
    ROUND((p.preco_unitario - (p.preco_unitario / (1 + p.lucro_percentagem))), 2) AS lucro_unitario,
    p.preco_unitario AS preco_unitario_sem_iva, vp.quantidade,
    concat(vp.iva_historico * 100,'%') AS iva_percent,
    round((vp.quantidade * p.preco_unitario),2) AS total_sem_iva,
    round((vp.quantidade * p.preco_unitario * vp.iva_historico),2) AS total_iva,
    round(vp.quantidade * p.preco_unitario * (1 + vp.iva_historico),2) AS total_a_pagar
FROM Venda v
JOIN Cliente c ON v.id_cliente = c.id_entidade
JOIN Entidade e ON c.id_entidade = e.id_entidade
JOIN Venda_Produto vp ON v.id_venda = vp.id_venda
JOIN Produto p ON vp.id_produto = p.id_produto
ORDER BY v.id_venda, vp.id_produto;

-- 4)
-- Consultar o total de unidades vendidas dos produtos (global, por produto, por tipo do produto ou por cliente), agrupados por mês e ano;

-- Total de unidades vendidas GLOBAL (por mês/ano)
CREATE OR REPLACE VIEW total_uni_global AS
SELECT YEAR(v.data_venda) AS ano, MONTH(v.data_venda) AS mes, SUM(vp.quantidade) AS total_unidades
FROM Venda_Produto vp
JOIN Venda v ON vp.id_venda = v.id_venda
GROUP BY ano, mes;

-- Total de unidades vendidas POR PRODUTO (por mês/ano)
CREATE OR REPLACE VIEW total_uni_por_produto AS
SELECT YEAR(v.data_venda) AS ano, MONTH(v.data_venda) AS mes, p.id_produto, p.descricao_breve, SUM(vp.quantidade) AS total_unidades
FROM Venda_Produto vp
JOIN Venda v ON vp.id_venda = v.id_venda
JOIN Produto p ON p.id_produto = vp.id_produto
GROUP BY ano, mes, p.id_produto;

-- Total de unidades vendidas POR TIPO DE PRODUTO (por mês/ano)
CREATE OR REPLACE VIEW total_uni_por_tipo_produto AS
SELECT YEAR(v.data_venda) AS ano, MONTH(v.data_venda) AS mes, tp.tipo_produto, SUM(vp.quantidade) AS total_unidades
FROM Venda_Produto vp
JOIN Venda v ON vp.id_venda = v.id_venda
JOIN Produto p ON p.id_produto = vp.id_produto
JOIN Tipo_produto tp ON tp.id_tipo_produto = p.id_tipo_produto
GROUP BY ano, mes, tp.tipo_produto;

-- Total de unidades vendidas POR CLIENTE (por mês/ano)
CREATE OR REPLACE VIEW total_uni_por_cliente AS
SELECT YEAR(v.data_venda) AS ano, MONTH(v.data_venda) AS mes, e.nome AS cliente, SUM(vp.quantidade) AS total_unidades
FROM Venda_Produto vp
JOIN Venda v ON vp.id_venda = v.id_venda
JOIN Cliente c ON c.id_entidade = v.id_cliente
JOIN Entidade e ON e.id_entidade = c.id_entidade
GROUP BY ano, mes, cliente;

-- 5)
-- Determinar o lucro das vendas efetuadas (global, por cliente, por produto ou por tipo de
-- produto);

-- Lucro total da empresa
CREATE OR REPLACE VIEW lucro_global AS
SELECT SUM(Venda_Produto.quantidade * (Produto.preco_unitario * Produto.lucro_percentagem)) AS lucro_total_global
FROM Venda_Produto
JOIN Produto ON Produto.id_produto = Venda_Produto.id_produto;

-- Lucro por cliente
CREATE OR REPLACE VIEW lucro_por_cliente AS
SELECT Entidade.nome AS cliente, SUM(Venda_Produto.quantidade * (Produto.preco_unitario * Produto.lucro_percentagem)) AS lucro_total_cliente
FROM Venda_Produto
JOIN Venda ON Venda.id_venda = Venda_Produto.id_venda
JOIN Cliente ON Cliente.id_entidade = Venda.id_cliente
JOIN Entidade ON Entidade.id_entidade = Cliente.id_entidade
JOIN Produto ON Produto.id_produto = Venda_Produto.id_produto
GROUP BY cliente
ORDER BY lucro_total_cliente DESC;

-- Lucro por produto
CREATE OR REPLACE VIEW lucro_por_produto AS
SELECT Produto.id_produto, Produto.descricao_breve, SUM(Venda_Produto.quantidade * (Produto.preco_unitario * Produto.lucro_percentagem)) AS lucro_total_produto
FROM Venda_Produto
JOIN Produto ON Produto.id_produto = Venda_Produto.id_produto
GROUP BY Produto.id_produto, Produto.descricao_breve
ORDER BY lucro_total_produto DESC;

-- Lucro por TIPO DE PRODUTO
CREATE OR REPLACE VIEW lucro_por_tipo_produto AS
SELECT Tipo_produto.tipo_produto, SUM(Venda_Produto.quantidade * (Produto.preco_unitario * Produto.lucro_percentagem)) AS lucro_total_tipo
FROM Venda_Produto
JOIN Produto ON Produto.id_produto = Venda_Produto.id_produto
JOIN Tipo_produto ON Tipo_produto.id_tipo_produto = Produto.id_tipo_produto
GROUP BY Tipo_produto.tipo_produto
ORDER BY lucro_total_tipo DESC;
