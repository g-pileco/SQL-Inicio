-- criação da tabela marca
CREATE TABLE marca(
	id_marca int primary key,
    nome_marca varchar(150) not null,
    pais_origem varchar(100) not null);

-- criação da tabela cliente
CREATE TABLE cliente(
	id_cliente int primary key,
-- único porque toda pessoa física há um número de identificação único
    cpf varchar(14) not null unique,
-- único porque todo email é apenas um por usuário
    email varchar(200) not null unique,
-- único porque todo telefone é apenas um por usuário
    telefone varchar(15) not null unique,
-- usado date para especificar a data - lembrando que date é por ano-mes-dia
    data_nascimento date not null,
    nome varchar(150) not null);

-- criação da tabela funcionario
CREATE TABLE funcionario(
	id_funcionario int primary key,
    nome varchar(150) not null,
-- salário dado em valores que possam, também, ser quebrados
	salario decimal(10, 2) not null,
    cargo varchar(100) not null,
-- valor único de identificação de pessoa física
    cpf varchar(14) not null unique,
-- usado date para especificar a data - lembrando que date é por ano-mes-dia
    data_admissao date not null);

-- criação da tabela produto
CREATE TABLE produto(
	id_produto int primary key,
-- foreign key para ligar à tabela marca
    id_marca int not null,
-- Ao colocar a concentração COLOCAR ENTRE Parfum, EDP, EDT, Desodorante Colônia ou Body Splash
    concentracao varchar(100) not null,
    nome_perfume varchar(100) not null,
    genero varchar(50) not null,
    FOREIGN KEY (id_marca) REFERENCES marca(id_marca));
    
-- criação da tabela volumetria
CREATE TABLE volumetria(
	id_volumetria int primary key,
-- foreign key para ligar à tabela produto
    id_produto int not null,
    qtd_estoque int not null,
-- dado em varchar para colocação da medida "ml"
    volume_ml varchar(15) not null,
    FOREIGN KEY(id_produto) REFERENCES produto(id_produto));
    
-- criação da tabela venda
CREATE TABLE venda(
	id_venda int primary key,
    forma_pagamento varchar(150) not null,
    valor_total decimal(10, 2) not null,
    data_venda date not null,
-- foreign keys para ligar as tabelas cliente e funcionário
    id_cliente int not null,
    id_funcionario int not null,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario));
    
-- criação da tabela item_venda (essa tabela é uma tabela associativa)
CREATE TABLE item_venda(
	id_item_venda int not null primary key,
    quantidade int not null,
-- preço em decimal para colocar até os centavos
    preco_unitario decimal(10, 2) not null,
-- foreign keys para ligar as tabelas venda e volumetria
    id_venda int not null,
    id_volumetria int not null,
	FOREIGN KEY (id_venda) REFERENCES venda(id_venda),
    FOREIGN KEY (id_volumetria) REFERENCES volumetria(id_volumetria));
    
-- insert's na tabela marca
INSERT INTO marca (id_marca, nome_marca, pais_origem) VALUES
(1, 'Chanel', 'França'),
(2, 'Dior', 'França'),
(3, 'Carolina Herrera', 'Estados Unidos'),
(4, 'Natura', 'Brasil');

-- insert's na tabela cliente
INSERT INTO cliente (id_cliente, cpf, email, telefone, data_nascimento, nome) VALUES
(1, '111.222.333-44', 'joao.silva@email.com', '(11) 98888-7777', '1995-03-15', 'João Silva'),
(2, '222.333.444-55', 'maria.oliveira@email.com', '(21) 97777-6666', '1990-08-22', 'Maria Oliveira'),
(3, '333.444.555-66', 'pedro.santos@email.com', '(31) 96666-5555', '2000-11-05', 'Pedro Santos');

-- insert's na tabela funcionario
INSERT INTO funcionario (id_funcionario, nome, salario, cargo, cpf, data_admissao) VALUES
(1, 'Lucas Souza', 3500.00, 'Consultor de Vendas', '444.555.666-77', '2024-01-10'),
(2, 'Ana Costa', 5000.00, 'Gerente', '555.666.777-88', '2022-06-15');

-- insert's na tabela produto
INSERT INTO produto (id_produto, id_marca, concentracao, nome_perfume, genero) VALUES
(1, 1, 'EDP (Eau de Parfum)', 'Bleu de Chanel', 'Masculino'),
(2, 2, 'EDT (Eau de Toilette)', 'Sauvage', 'Masculino'),
(3, 3, 'EDP (Eau de Parfum)', 'Good Girl', 'Feminino'),
(4, 4, 'Desodorante Colônia', 'Essencial Único', 'Masculino');

-- insert's na tabela volumetria
INSERT INTO volumetria (id_volumetria, id_produto, qtd_estoque, volume_ml) VALUES
(1, 1, 15, '100ml'),
(2, 1, 8, '50ml'),
(3, 2, 20, '100ml'),
(4, 3, 12, '80ml'),
(5, 4, 30, '100ml');

-- insert's na tabela venda
INSERT INTO venda (id_venda, forma_pagamento, valor_total, data_venda, id_cliente, id_funcionario) VALUES
(1, 'Cartão de Crédito', 850.00, '2026-06-10', 1, 1),
(2, 'Pix', 600.00, '2026-06-11', 2, 1),
(3, 'Dinheiro', 250.00, '2026-06-11', 3, 2);

-- insert's na tabela item_venda
INSERT INTO item_venda (id_item_venda, quantidade, preco_unitario, id_venda, id_volumetria) VALUES
(1, 1, 850.00, 1, 1),
(2, 1, 600.00, 2, 3), 
(3, 1, 250.00, 3, 5); 

-- aqui atualizei a tabela venda para tirar a dinamica de valor previamente calculado na compra
ALTER TABLE venda
DROP COLUMN valor_total;

/* aqui atualizamos a row quantidade para 5 itens vendidos onde o id_item_venda é 1 e 2. 
	nesse caso, foi usado o in para mostrar em quais id's foi necessário mudar.*/
UPDATE item_venda
set quantidade = 5
WHERE id_item_venda in (1, 2);

-- aqui mudamos a quantidade para 10 itens vendidos onde id_item_venda é 3.
UPDATE item_venda
set quantidade = 10
WHERE id_item_venda = 3;

-- este SELECT é para informar qual cliente, comprou qual perfume, por qual preço, com qual funcionario e o preço total pago
SELECT 
cliente.nome as nome_cliente,
produto.nome_perfume as perfume,
-- aqui é o preço unitario por item.
item_venda.preco_unitario as preço,
funcionario.nome as nome_funcionario,
-- usado para fazer o calculo do valor total pago pelo cliente
SUM(item_venda.quantidade * item_venda.preco_unitario) as valor_total_pago
FROM cliente
INNER JOIN 
	venda ON cliente.id_cliente = venda.id_cliente
INNER JOIN 
	funcionario ON venda.id_funcionario = funcionario.id_funcionario
INNER JOIN 
	item_venda ON venda.id_venda = item_venda.id_venda
INNER JOIN 
	volumetria ON item_venda.id_volumetria = volumetria.id_volumetria
INNER JOIN 
	produto ON volumetria.id_produto = produto.id_produto
GROUP BY 
	cliente.nome, produto.nome_perfume, item_venda.preco_unitario, funcionario.nome;

-- nesse SELECT veremos qual perfume é de qual marca e de qual país.
SELECT 
produto.nome_perfume as perfume,
marca.nome_marca as marca,
marca.pais_origem
FROM produto
INNER JOIN
	marca ON produto.id_marca = marca.id_marca;
    
SELECT 
cliente.nome, 
venda.id_venda
FROM cliente
LEFT JOIN 
	venda ON cliente.id_cliente = venda.id_cliente;
    
-- este é usado para náo perder o cadastro de nenhum cliente, inclusive aqueles que nem uma compra fizeram.
SELECT
venda.id_venda,
cliente.nome,
SUM(item_venda.quantidade * item_venda.preco_unitario) as valor_total,
marca.nome_marca,
produto.nome_perfume
FROM cliente
LEFT JOIN 
	venda ON cliente.id_cliente = venda.id_cliente
LEFT JOIN 
	item_venda ON venda.id_venda = item_venda.id_venda
LEFT JOIN 
	volumetria ON item_venda.id_volumetria = volumetria.id_volumetria
LEFT JOIN 
	produto ON volumetria.id_produto = produto.id_produto
LEFT JOIN 
	marca ON produto.id_marca = marca.id_marca
GROUP BY 
	venda.id_venda, cliente.nome, marca.nome_marca, produto.nome_perfume;

