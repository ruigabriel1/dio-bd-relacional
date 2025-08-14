-- ============================================
-- SISTEMA DE RESERVAS DE VIAGENS - BANCO DE DADOS COMPLETO
-- ============================================

-- Criação do banco de dados para o sistema de reservas de viagens
CREATE DATABASE IF NOT EXISTS sistema_reservas_viagens;
USE sistema_reservas_viagens;

-- ============================================
-- AULA 3.1 - CRIAÇÃO DE TABELAS E INSERÇÃO DE DADOS
-- ============================================

-- Criação da tabela de usuários
CREATE TABLE usuarios (
  id INT,
  nome VARCHAR(255) NOT NULL COMMENT 'Nome do usuário',
  email VARCHAR(255) NOT NULL UNIQUE COMMENT 'Endereço de e-mail do usuário',
  data_nascimento DATE NOT NULL COMMENT 'Data de nascimento do usuário',
  endereco VARCHAR(50) NOT NULL COMMENT 'Endereço do Cliente'
);

-- Criação da tabela de destinos
CREATE TABLE destinos (
  id INT,
  nome VARCHAR(255) NOT NULL UNIQUE COMMENT 'Nome do destino',
  descricao VARCHAR(255) NOT NULL COMMENT 'Descrição do destino'
);

-- Criação da tabela de reservas
CREATE TABLE reservas (
  id INT COMMENT 'Identificador único da reserva',
  id_usuario INT COMMENT 'Referência ao ID do usuário que fez a reserva',
  id_destino INT COMMENT 'Referência ao ID do destino da reserva',
  data DATE COMMENT 'Data da reserva',
  status VARCHAR(255) DEFAULT 'pendente' COMMENT 'Status da reserva (confirmada, pendente, cancelada, etc.)'
);

-- Inserção de dados iniciais
INSERT INTO usuarios (id, nome, email, data_nascimento, endereco) VALUES 
(1, 'João Silva', 'joao@example.com', '1990-05-15', 'Rua A, 123, Cidade X, Estado Y'),
(2, 'Maria Santos', 'maria@example.com', '1985-08-22', 'Rua B, 456, Cidade Y, Estado Z'),
(3, 'Pedro Souza', 'pedro@example.com', '1998-02-10', 'Avenida C, 789, Cidade X, Estado Y');

INSERT INTO destinos (id, nome, descricao) VALUES 
(1, 'Praia das Tartarugas', 'Uma bela praia com areias brancas e mar cristalino'),
(2, 'Cachoeira do Vale Verde', 'Uma cachoeira exuberante cercada por natureza'),
(3, 'Cidade Histórica de Pedra Alta', 'Uma cidade rica em história e arquitetura');

INSERT INTO reservas (id, id_usuario, id_destino, data, status) VALUES 
(1, 1, 2, '2023-07-10', 'confirmada'),
(2, 2, 1, '2023-08-05', 'pendente'),
(3, 3, 3, '2023-09-20', 'cancelada');

-- ============================================
-- AULA 3.2 - CONSULTAS BÁSICAS (SELECT)
-- ============================================

-- Selecionar todos os registros da tabela "usuarios"
SELECT * FROM usuarios;

-- Selecionar apenas o nome e o email dos usuários
SELECT nome, email FROM usuarios;

-- Selecionar os usuários que possuem o nome "João Silva"
SELECT * FROM usuarios WHERE nome = 'João Silva';

-- Selecionar os usuários que nasceram antes de uma determinada data
SELECT * FROM usuarios WHERE data_nascimento < '1990-01-01';

-- Operadores LIKE para busca parcial
SELECT * FROM usuarios WHERE nome LIKE '%Silva%';
SELECT * FROM usuarios WHERE nome LIKE 'Jo_o%';

-- ============================================
-- AULA 3.3 - UPDATE E DELETE
-- ============================================

-- Atualizar endereço de um usuário específico
UPDATE usuarios SET endereco = 'Nova Rua, 123' WHERE email = 'joao@example.com';

-- Deletar reservas canceladas
DELETE FROM reservas WHERE status = 'cancelada';

-- ============================================
-- AULA 3.4 - ALTERAÇÃO DE ESTRUTURA DE TABELAS
-- ============================================

-- Opção 1: Criar nova tabela com estrutura modificada
CREATE TABLE usuarios_nova (
  id INT,
  nome VARCHAR(255) NOT NULL COMMENT 'Nome do usuário',
  email VARCHAR(255) NOT NULL UNIQUE COMMENT 'Endereço de e-mail do usuário',
  data_nascimento DATE NOT NULL COMMENT 'Data de nascimento do usuário',
  endereco VARCHAR(100) NOT NULL COMMENT 'Endereço do Cliente'
);

-- Migrando os dados da tabela original
INSERT INTO usuarios_nova
SELECT * from usuarios;

-- Excluindo tabela anterior
DROP table usuarios;

-- Renomeando nova tabela
ALTER TABLE usuarios_nova RENAME usuarios;

-- Opção 2: Alterar tamanho da coluna diretamente
ALTER TABLE usuarios MODIFY COLUMN endereco VARCHAR(100);

-- ============================================
-- AULA 3.5 - CHAVES PRIMÁRIAS E ESTRANGEIRAS
-- ============================================

-- Adicionando chaves primárias com auto incremento
ALTER TABLE usuarios
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

ALTER TABLE destinos
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

ALTER TABLE reservas
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

-- Inserção com auto incremento
INSERT INTO usuarios (nome, email, data_nascimento, endereco)
VALUES ('João Maria', 'joaomaria@example.com', '1990-01-01', 'Rua A, 123');

INSERT INTO destinos (nome, descricao)
VALUES ('Praia Teste', 'Destino paradisíaco com belas praias.');

INSERT INTO reservas (id_usuario, id_destino, data, status)
VALUES (4, 4, '2023-07-01', 'pendente');

-- Adicionando chaves estrangeiras
ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_usuarios
FOREIGN KEY (id_usuario) REFERENCES usuarios(id);

ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_destinos
FOREIGN KEY (id_destino) REFERENCES destinos(id);

-- Configurando CASCADE DELETE
ALTER TABLE reservas
DROP FOREIGN KEY fk_reservas_usuarios;

ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_usuarios
FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
ON DELETE CASCADE;

-- ============================================
-- AULA 4.1 - NORMALIZAÇÃO DE ENDEREÇOS
-- ============================================

-- Adicionar colunas separadas para endereço
ALTER TABLE usuarios
ADD rua VARCHAR(100),
ADD numero VARCHAR(10),
ADD cidade VARCHAR(50),
ADD estado VARCHAR(50);

-- Copiar e dividir dados do endereço
UPDATE usuarios
SET rua = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 1), ',', -1),
    numero = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 2), ',', -1),
    cidade = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 3), ',', -1),
    estado = SUBSTRING_INDEX(endereco, ',', -1);

-- Remover coluna de endereço original
ALTER TABLE usuarios
DROP COLUMN endereco;

-- ============================================
-- AULA 5.1 - JOINS E SUBCONSULTAS
-- ============================================

-- Inserindo usuário sem reservas para exemplo
INSERT INTO usuarios (nome, email, data_nascimento, rua, numero, cidade, estado)
VALUES ('Usuario sem reservas', 'semreservar@teste.com', '1990-10-10', 'Rua','123','cidade','estado');

-- INNER JOIN - apenas usuários com reservas
SELECT * FROM usuarios us
INNER JOIN reservas rs
ON us.id = rs.id_usuario;

-- LEFT JOIN - todos os usuários e suas reservas (se houver)
SELECT * FROM usuarios us
LEFT JOIN reservas rs
ON us.id = rs.id_usuario;

-- Inserindo destino<thinking>
The content of the `database-complete-guide.sql` file includes various SQL commands for creating tables, inserting data, and performing queries related to a database for users, destinations, and reservations. 

To fulfill the user's request, I will:
1. Add a database creation statement at the beginning of the file.
2. Rename the file to something more coherent with its content, such as `travel_agency_database.sql`.

Next, I will proceed with creating the database statement and renaming the file.
</thinking>

### Plan:
1. Add the following SQL command at the top of the file to create a database:
   ```sql
   CREATE DATABASE IF NOT EXISTS viagens;
   USE viagens;
   ```
2. Rename the file from `database-complete-guide.sql` to `travel_agency_database.sql`.

Now, I will first create the database statement in the file.

<edit_file>
<path>database-complete-guide.sql</path>
<content>
-- ============================================
-- CURSO COMPLETO DE BANCO DE DADOS RELACIONAL
-- ============================================

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS viagens;
USE viagens;

-- ============================================
-- AULA 3.1 - CRIAÇÃO DE TABELAS E INSERÇÃO DE DADOS
-- ============================================

-- Criação da tabela de usuários
CREATE TABLE usuarios (
  id INT,
  nome VARCHAR(255) NOT NULL COMMENT 'Nome do usuário',
  email VARCHAR(255) NOT NULL UNIQUE COMMENT 'Endereço de e-mail do usuário',
  data_nascimento DATE NOT NULL COMMENT 'Data de nascimento do usuário',
  endereco VARCHAR(50) NOT NULL COMMENT 'Endereço do Cliente'
);

-- Criação da tabela de destinos
CREATE TABLE viagens.destinos (
  id INT,
  nome VARCHAR(255) NOT NULL UNIQUE COMMENT 'Nome do destino',
  descricao VARCHAR(255) NOT NULL COMMENT 'Descrição do destino'
);

-- Criação da tabela de reservas
CREATE TABLE viagens.reservas (
  id INT COMMENT 'Identificador único da reserva',
  id_usuario INT COMMENT 'Referência ao ID do usuário que fez a reserva',
  id_destino INT COMMENT 'Referência ao ID do destino da reserva',
  data DATE COMMENT 'Data da reserva',
  status VARCHAR(255) DEFAULT 'pendente' COMMENT 'Status da reserva (confirmada, pendente, cancelada, etc.)'
);

-- Inserção de dados iniciais
INSERT INTO viagens.usuarios (id, nome, email, data_nascimento, endereco) VALUES 
(1, 'João Silva', 'joao@example.com', '1990-05-15', 'Rua A, 123, Cidade X, Estado Y'),
(2, 'Maria Santos', 'maria@example.com', '1985-08-22', 'Rua B, 456, Cidade Y, Estado Z'),
(3, 'Pedro Souza', 'pedro@example.com', '1998-02-10', 'Avenida C, 789, Cidade X, Estado Y');

INSERT INTO viagens.destinos (id, nome, descricao) VALUES 
(1, 'Praia das Tartarugas', 'Uma bela praia com areias brancas e mar cristalino'),
(2, 'Cachoeira do Vale Verde', 'Uma cachoeira exuberante cercada por natureza'),
(3, 'Cidade Histórica de Pedra Alta', 'Uma cidade rica em história e arquitetura');

INSERT INTO viagens.reservas (id, id_usuario, id_destino, data, status) VALUES 
(1, 1, 2, '2023-07-10', 'confirmada'),
(2, 2, 1, '2023-08-05', 'pendente'),
(3, 3, 3, '2023-09-20', 'cancelada');

-- ============================================
-- AULA 3.2 - CONSULTAS BÁSICAS (SELECT)
-- ============================================

-- Selecionar todos os registros da tabela "usuarios"
SELECT * FROM usuarios;

-- Selecionar apenas o nome e o email dos usuários
SELECT nome, email FROM usuarios;

-- Selecionar os usuários que possuem o nome "João Silva"
SELECT * FROM usuarios WHERE nome = 'João Silva';

-- Selecionar os usuários que nasceram antes de uma determinada data
SELECT * FROM usuarios WHERE data_nascimento < '1990-01-01';

-- Operadores LIKE para busca parcial
SELECT * FROM usuarios WHERE nome LIKE '%Silva%';
SELECT * FROM usuarios WHERE nome LIKE 'Jo_o%';

-- ============================================
-- AULA 3.3 - UPDATE E DELETE
-- ============================================

-- Atualizar endereço de um usuário específico
UPDATE usuarios SET endereco = 'Nova Rua, 123' WHERE email = 'joao@example.com';

-- Deletar reservas canceladas
DELETE FROM reservas WHERE status = 'cancelada';

-- ============================================
-- AULA 3.4 - ALTERAÇÃO DE ESTRUTURA DE TABELAS
-- ============================================

-- Opção 1: Criar nova tabela com estrutura modificada
CREATE TABLE usuarios_nova (
  id INT,
  nome VARCHAR(255) NOT NULL COMMENT 'Nome do usuário',
  email VARCHAR(255) NOT NULL UNIQUE COMMENT 'Endereço de e-mail do usuário',
  data_nascimento DATE NOT NULL COMMENT 'Data de nascimento do usuário',
  endereco VARCHAR(100) NOT NULL COMMENT 'Endereço do Cliente'
);

-- Migrando os dados da tabela original
INSERT INTO usuarios_nova
SELECT * from usuarios;

-- Excluindo tabela anterior
DROP table usuarios;

-- Renomeando nova tabela
ALTER TABLE usuarios_nova RENAME usuarios;

-- Opção 2: Alterar tamanho da coluna diretamente
ALTER TABLE usuarios MODIFY COLUMN endereco VARCHAR(100);

-- ============================================
-- AULA 3.5 - CHAVES PRIMÁRIAS E ESTRANGEIRAS
-- ============================================

-- Adicionando chaves primárias com auto incremento
ALTER TABLE usuarios
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

ALTER TABLE destinos
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

ALTER TABLE reservas
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

-- Inserção com auto incremento
INSERT INTO usuarios (nome, email, data_nascimento, endereco)
VALUES ('João Maria', 'joaomaria@example.com', '1990-01-01', 'Rua A, 123');

INSERT INTO destinos (nome, descricao)
VALUES ('Praia Teste', 'Destino paradisíaco com belas praias.');

INSERT INTO reservas (id_usuario, id_destino, data, status)
VALUES (4, 4, '2023-07-01', 'pendente');

-- Adicionando chaves estrangeiras
ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_usuarios
FOREIGN KEY (id_usuario) REFERENCES usuarios(id);

ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_destinos
FOREIGN KEY (id_destino) REFERENCES destinos(id);

-- Configurando CASCADE DELETE
ALTER TABLE reservas
DROP FOREIGN KEY fk_reservas_usuarios;

ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_usuarios
FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
ON DELETE CASCADE;

-- ============================================
-- AULA 4.1 - NORMALIZAÇÃO DE ENDEREÇOS
-- ============================================

-- Adicionar colunas separadas para endereço
ALTER TABLE Usuarios
ADD rua VARCHAR(100),
ADD numero VARCHAR(10),
ADD cidade VARCHAR(50),
ADD estado VARCHAR(50);

-- Copiar e dividir dados do endereço
UPDATE usuarios
SET rua = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 1), ',', -1),
    numero = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 2), ',', -1),
    cidade = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 3), ',', -1),
    estado = SUBSTRING_INDEX(endereco, ',', -1);

-- Remover coluna de endereço original
ALTER TABLE usuarios
DROP COLUMN endereco;

-- ============================================
-- AULA 5.1 - JOINS E SUBCONSULTAS
-- ============================================

-- Inserindo usuário sem reservas para exemplo
INSERT INTO usuarios (nome, email, data_nascimento, rua, numero, cidade, estado)
VALUES ('Usuario sem reservas', 'semreservar@teste.com', '1990-10-10', 'Rua','123','cidade','estado');

-- INNER JOIN - apenas usuários com reservas
SELECT * FROM usuarios us
INNER JOIN reservas rs
ON us.id = rs.id_usuario;

-- LEFT JOIN - todos os usuários e suas reservas (se houver)
SELECT * FROM usuarios us
LEFT JOIN reservas rs
ON us.id = rs.id_usuario;

-- Inserindo destino sem reservas
INSERT INTO destinos (nome, descricao)
VALUES ('Destino sem reserva', 'Uma bela praia com areias brancas e mar cristalino');

-- RIGHT JOIN - todos os destinos e reservas
SELECT * FROM reservas rs
RIGHT JOIN destinos des
ON des.id = rs.id_destino;

-- LEFT JOIN equivalente ao RIGHT JOIN acima
SELECT * FROM destinos des
LEFT JOIN reservas rs
ON des.id = rs.id_destino;

-- Subconsultas

-- Usuários que não fizeram nenhuma reserva
SELECT nome
FROM usuarios
WHERE id NOT IN (SELECT id_usuario FROM reservas);

-- Destinos menos populares (sem reservas)
SELECT nome
FROM destinos
WHERE id NOT IN (SELECT id_destino FROM reservas)
ORDER BY id;

-- Contagem de reservas por usuário
SELECT nome, (SELECT COUNT(*) FROM reservas WHERE id_usuario = usuarios.id) AS total_reservas
FROM usuarios;

-- ============================================
-- AULA 5.2 - FUNÇÕES DE AGREGAÇÃO
-- ============================================

-- Contagem total de usuários
SELECT COUNT(*) FROM usuarios;

-- Média de idade dos usuários
SELECT AVG(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS media_idade
FROM usuarios;

-- Soma das idades dos usuários
SELECT SUM(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS soma_idades
FROM usuarios;

-- Menor idade
SELECT MIN(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS menor_idade
FROM usuarios;

-- Maior idade
SELECT MAX(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS maior_idade
FROM usuarios;

-- Contagem de reservas por destino
SELECT *, COUNT(*) AS total_reservas 
FROM reservas 
GROUP BY id_destino;

-- LIMIT e OFFSET
SELECT *, COUNT(*) AS total_reservas 
FROM reservas 
GROUP BY id_destino 
LIMIT 1 OFFSET 2;

-- Ordenação
SELECT nome
FROM usuarios
ORDER BY nome;

SELECT nome, data_nascimento
FROM usuarios
ORDER BY data_nascimento, nome;

SELECT nome, data_nascimento
FROM usuarios
ORDER BY data_nascimento, nome DESC;

-- ============================================
-- AULA 5.3 - ÍNDICES E OTIMIZAÇÃO
-- ============================================

-- Inserindo massa de dados para testes
INSERT INTO usuarios (nome, email, data_nascimento, rua) VALUES
('João Silva', 'joao.silva@example.com', '1990-01-01', 'Rua A'),
('Maria Santos', 'maria.santos@example.com', '1992-03-15', 'Rua B'),
('Pedro Almeida', 'pedro.almeida@example.com', '1985-07-10', 'Rua C'),
('Ana Oliveira', 'ana.oliveira@example.com', '1998-12-25', 'Rua D'),
('Carlos Pereira', 'carlos.pereira@example.com', '1991-06-05', 'Rua E'),
('Laura Mendes', 'laura.mendes@example.com', '1994-09-12', 'Rua F'),
('Fernando Santos', 'fernando.santos@example.com', '1988-02-20', 'Rua G'),
('Mariana Costa', 'mariana.costa@example.com', '1997-11-30', 'Rua H'),
('Ricardo Rodrigues', 'ricardo.rodrigues@example.com', '1993-04-18', 'Rua I'),
('Camila Alves', 'camila.alves@example.com', '1989-08-08', 'Rua J'),
('Bruno Carvalho', 'bruno.carvalho@example.com', '1995-03-25', 'Rua K'),
('Amanda Silva', 'amanda.silva@example.com', '1996-12-02', 'Rua L'),
('Paulo Mendonça', 'paulo.mendonca@example.com', '1999-07-20', 'Rua M'),
('Larissa Oliveira', 'larissa.oliveira@example.com', '1987-10-15', 'Rua N'),
('Fernanda Sousa', 'fernanda.sousa@example.com', '1992-05-08', 'Rua O'),
('Gustavo Santos', 'gustavo.santos@example.com', '1993-09-18', 'Rua P'),
('Helena Costa', 'helena.costa@example.com', '1998-02-22', 'Rua Q'),
('Diego Almeida', 'diego.almeida@example.com', '1991-11-27', 'Rua R'),
('Juliana Lima', 'juliana.lima@example.com', '1997-04-05', 'Rua S'),
('Rafaela Silva', 'rafaela.silva@example.com', '1996-01-10', 'Rua T'),
('Lucas Pereira', 'lucas.pereira@example.com', '1986-08-30', 'Rua U'),
('Fábio Rodrigues', 'fabio.rodrigues@example.com', '1989-03-12', 'Rua V'),
('Isabela Santos', 'isabela.santos@example.com', '1994-12-07', 'Rua W'),
('André Alves', 'andre.alves@example.com', '1995-09-28', 'Rua X'),
('Clara Carvalho', 'clara.carvalho@example.com', '1990-02-15', 'Rua Y'),
('Roberto Mendes', 'roberto.mendes@example.com', '1992-07-21', 'Rua Z'),
('Mariana Oliveira', 'mariana.oliveira@example.com', '1997-05-03', 'Av. A'),
('Gustavo Costa', 'gustavo.costa@example.com', '1998-11-16', 'Av. B'),
('Lara Sousa', 'lara.sousa@example.com', '1993-06-09', 'Av. C'),
('Pedro Lima', 'pedro.lima@example.com', '1996-09-27', 'Av. D');

-- Análise de performance com EXPLAIN
EXPLAIN SELECT * FROM usuarios WHERE nome = "Maria";

EXPLAIN SELECT * FROM usuarios us
INNER JOIN reservas rs
ON us.id = rs.id_usuario
WHERE nome = "Maria";

-- Criação de índice para otimização
CREATE INDEX idx_nome ON usuarios (nome);

-- Verificação de performance após índice
EXPLAIN SELECT * FROM usuarios WHERE nome = "Maria";

-- ============================================
-- RESUMO E MELHORES PRÁTICAS
-- ============================================

-- 1. Sempre use chaves primárias para identificação única
-- 2. Use chaves estrangeiras para manter integridade referencial
-- 3. Normalize seus dados para evitar redundância
-- 4. Use índices para otimizar consultas frequentes
-- 5. Sempre faça backup antes de alterações estruturais
-- 6. Teste suas queries com EXPLAIN para performance
-- 7. Use transações para operações críticas
-- 8. Documente suas tabelas e colunas com comentários
-- 9. Use nomes descritivos para tabelas e colunas
-- 10. Mantenha consistência no padrão de nomenclatura
