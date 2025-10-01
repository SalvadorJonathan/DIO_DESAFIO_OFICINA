-- Sistema Desafio DIO Oficina_Mecânica_Esquema_Relacional

-- drop database oficina;

create database if not exists oficina;
use oficina;

-- Tabela de Clients
CREATE TABLE if not exists Clients (
	idClients int auto_increment primary key,
	Fname VARCHAR(150) not null,
	Lname VARCHAR(150) not null,
	CPF CHAR(11) not null,
	CONTACT VARCHAR(11) not null,
	address VARCHAR(200) not null
);

-- Tabela de Veículos
CREATE TABLE if not exists Veículo (
	id_veiculo int auto_increment primary key,
	placa varchar(10) unique not null,
	marca varchar(50) not null,
	modelo varchar(50) not null,
	ano int,
	idClients int,
	foreign key (idClients) references Clients(idClients)
);

-- Tabela de Equipes
CREATE TABLE if not exists Equipe (
    id_equipe int auto_increment primary key,
    nome VARCHAR(100)
);

-- Tabela de Mecânicos
CREATE TABLE if not exists Mecânico (
	idMecanico int auto_increment primary key,
	Fname VARCHAR(100) not null, 
	LName VARCHAR(100) not null,
	especialidade VARCHAR(200),
	CONTACT VARCHAR(11),
    id_equipe int,
	foreign key (id_equipe) REFERENCES Equipe(id_equipe)
);

-- Tabela de Ordens de Serviço
CREATE TABLE if not exists OrdemServico (
	idOs int auto_increment primary key,
	Data_emissão date not null,
	Status VARCHAR(50) not null,
	valor_total DECIMAL(10,2),
	autorizada boolean default false,
	Ordem_de_Serviço VARCHAR(45),
	id_veiculo int,
	id_equipe INT,
	idMecanico INT,
	foreign key (id_veiculo) references Veículo(id_veiculo),
	foreign key (id_equipe) references Equipe(id_equipe)
);
-- Tabela associativa Ordens de Serviço
CREATE TABLE if not exists OS_Mecanico (
    idOs INT,
    idMecanico INT,
    funcao VARCHAR(100), -- ex: eletricista, auxiliar, líder da OS
    PRIMARY KEY (idOs, idMecanico),
    FOREIGN KEY (idOs) REFERENCES OrdemServico(idOs),
    FOREIGN KEY (idMecanico) REFERENCES Mecânico(idMecanico)
);

CREATE TABLE if not exists Servico (
    id_servico int auto_increment primary key,
    descricao VARCHAR(200) NOT NULL,
    valor_mao_obra DECIMAL(10,2) NOT NULL
);

-- Tabela de Peças
CREATE TABLE if not exists Peca (
	id_peca INT AUTO_INCREMENT PRIMARY KEY,
	nome_Peca varchar(150) not null,
	descricao VARCHAR(200),
	valor DECIMAL(10,2) not null,
	estoque INT NOT NULL CHECK (estoque >= 0),
	constraint unique_Pname_PecaName unique (nome_Peca) 
);

-- criando tabela estoque
create table if not exists estoque(
    id_peca int auto_increment primary key,
    descricao varchar(255)
);
alter table estoque auto_increment=1;

-- Tabela associativa: OS_Servico
CREATE TABLE OS_Servico (
    idOs INT,
    id_servico INT,
    quantidade INT DEFAULT 1,
    PRIMARY KEY (idOs, id_servico),
    FOREIGN KEY (idOs) REFERENCES OrdemServico(idOs),
    FOREIGN KEY (id_servico) REFERENCES Servico(id_servico)
);


-- Tabela associativa: OS_Peca
CREATE TABLE OS_Peca (
    idOs INT,
    id_peca INT,
    quantidade INT DEFAULT 1,
    PRIMARY KEY (idOs, id_peca),
    FOREIGN KEY (idOs) REFERENCES OrdemServico(idOs),
    FOREIGN KEY (id_peca) REFERENCES Peca(id_peca)
);

CREATE TABLE Movimentacao_Estoque (
    id_mov INT AUTO_INCREMENT PRIMARY KEY,
    id_peca INT,
    tipo ENUM('entrada','saida') NOT NULL,
    quantidade INT NOT NULL,
    data_mov DATETIME DEFAULT CURRENT_TIMESTAMP,
    idOs INT NULL, -- opcional, caso esteja vinculado a uma ordem de serviço
    FOREIGN KEY (id_peca) REFERENCES Peca(id_peca),
    FOREIGN KEY (idOs) REFERENCES OrdemServico(idOs)
);

show tables;

show databases;
use information_schema;
show tables;
desc referential_constraints;
select * from referential_constraints where constraint_schema = 'oficina';


