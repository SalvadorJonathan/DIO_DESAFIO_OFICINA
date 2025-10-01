-- Insercao de dados

use oficina;

-- Inserindo clientes

INSERT INTO Clients (Fname, Lname, CPF, CONTACT, address) VALUES
('João', 'Silva', '12345678901', '31988887777', 'Rua A, 123 - BH'),
('Maria', 'Oliveira', '23456789012', '31999998888', 'Rua B, 456 - Contagem'),
('Carlos', 'Souza', '34567890123', '31977776666', 'Rua C, 789 - Betim'),
('Fernanda', 'Pereira', '45678901234', '31966665555', 'Rua D, 100 - BH'),
('Paulo', 'Lima', '56789012345', '31955554444', 'Rua E, 200 - BH'),
('Juliana', 'Costa', '67890123456', '31944443333', 'Rua F, 300 - Betim'),
('Marcos', 'Alves', '78901234567', '31933332222', 'Rua G, 400 - BH'),
('Ana', 'Moraes', '89012345678', '31922221111', 'Rua H, 500 - Contagem'),
('Ricardo', 'Teixeira', '90123456789', '31911110000', 'Rua I, 600 - BH'),
('Camila', 'Martins', '01234567890', '31910101010', 'Rua J, 700 - BH'),
('Gustavo', 'Ramos', '11122233344', '31999991111', 'Rua K, 800 - Contagem'),
('Patrícia', 'Ferreira', '22233344455', '31988882222', 'Rua L, 900 - BH'),
('Rodrigo', 'Mendes', '33344455566', '31977773333', 'Rua M, 1000 - Betim'),
('Aline', 'Souza', '44455566677', '31966664444', 'Rua N, 1100 - BH'),
('Thiago', 'Vieira', '55566677788', '31955553333', 'Rua O, 1200 - BH');

-- Inserindo Veículos

INSERT INTO Veículo (placa, marca, modelo, ano, idClients) VALUES
('ABC1234', 'Fiat', 'Uno', 2010, 1),
('XYZ5678', 'Chevrolet', 'Onix', 2018, 2),
('QWE9876', 'Volkswagen', 'Gol', 2015, 3),
('KLM4321', 'Toyota', 'Corolla', 2020, 4),
('PRS6789', 'Honda', 'Civic', 2019, 5),
('TUV9876', 'Ford', 'Ka', 2012, 6),
('GHJ3456', 'Hyundai', 'HB20', 2021, 7),
('BNM6543', 'Renault', 'Sandero', 2016, 8),
('VXZ2468', 'Peugeot', '208', 2017, 9),
('LOP1357', 'Nissan', 'Versa', 2019, 10),
('JKL8642', 'Chevrolet', 'Celta', 2011, 11),
('TYU9753', 'Fiat', 'Argo', 2022, 12),
('WER5432', 'Mitsubishi', 'Lancer', 2015, 13),
('ASD7410', 'Kia', 'Sportage', 2020, 14),
('POI9630', 'Jeep', 'Renegade', 2021, 15);

-- Inserindo equipe

INSERT INTO Equipe (nome) VALUES
('Equipe Motor'),
('Equipe Elétrica'),
('Equipe Funilaria'),
('Equipe Suspensão'),
('Equipe Diagnóstico');

-- Inserindo mecânicos

INSERT INTO Mecânico (Fname, LName, especialidade, CONTACT, id_equipe) VALUES
('Pedro', 'Alves', 'Motor', '31988880000', 1),
('Lucas', 'Ferreira', 'Elétrica', '31999990000', 2),
('Rafael', 'Mendes', 'Funilaria', '31977770000', 3),
('Clara', 'Nunes', 'Elétrica', '31944440000', 2),
('André', 'Souza', 'Elétrica', '31912121212', 2),
('Felipe', 'Castro', 'Motor', '31913131313', 1),
('Larissa', 'Gomes', 'Funilaria', '31914141414', 3),
('Eduardo', 'Pinto', 'Diagnóstico', '31915151515', 5),
('Renata', 'Dias', 'Elétrica', '31916161616', 2);

-- Inserindo ordem de serviços

INSERT INTO OrdemServico (Data_emissão, Status, valor_total, autorizada, Ordem_de_Serviço, id_veiculo, id_equipe) VALUES
('2025-09-01', 'Aberta', 0.00, false, 'Troca de óleo e filtros', 1, 1),
('2025-09-02', 'Aberta', 0.00, false, 'Revisão elétrica', 2, 2),
('2025-09-03', 'Aberta', 0.00, false, 'Funilaria - porta amassada', 3, 3),
('2025-09-04', 'Aberta', 0.00, false, 'Troca pastilhas freio', 4, 4),
('2025-09-05', 'Aberta', 0.00, false, 'Troca correia dentada', 5, 1),
('2025-09-06', 'Aberta', 0.00, false, 'Diagnóstico injeção', 6, 5),
('2025-09-07', 'Aberta', 0.00, false, 'Troca embreagem', 7, 1),
('2025-09-08', 'Aberta', 0.00, false, 'Pintura capô', 8, 3),
('2025-09-09', 'Aberta', 0.00, false, 'Revisão geral', 9, 5),
('2025-09-10', 'Aberta', 0.00, false, 'Troca bateria', 10, 2),
('2025-09-11', 'Aberta', 0.00, false, 'Alinhamento', 11, 4),
('2025-09-12', 'Aberta', 0.00, false, 'Balanceamento', 12, 4),
('2025-09-13', 'Aberta', 0.00, false, 'Troca óleo câmbio', 13, 1),
('2025-09-14', 'Aberta', 0.00, false, 'Revisão elétrica avançada', 14, 2),
('2025-09-15', 'Aberta', 0.00, false, 'Pintura completa', 15, 3);

-- Inserindo serviços

INSERT INTO Servico (descricao, valor_mao_obra) VALUES
('Troca de óleo', 120.00),
('Troca de filtro de ar', 80.00),
('Alinhamento', 150.00),
('Revisão elétrica completa', 300.00),
('Pintura de porta', 500.00),
('Troca pastilhas de freio', 250.00),
('Troca correia dentada', 400.00),
('Diagnóstico injeção eletrônica', 350.00),
('Troca de embreagem', 600.00),
('Pintura de capô', 450.00),
('Balanceamento', 100.00),
('Troca de bateria', 200.00),
('Troca óleo câmbio', 350.00),
('Revisão suspensão', 280.00),
('Pintura completa', 2000.00);

-- Inserir peças

INSERT INTO Peca (nome_Peca, descricao, valor, estoque) VALUES
('Filtro de óleo', 'Filtro compatível com Fiat Uno', 40.00, 10),
('Filtro de ar', 'Filtro para Chevrolet Onix', 60.00, 15),
('Óleo 5W30', 'Óleo sintético 1L', 35.00, 50),
('Bateria 60Ah', 'Bateria automotiva padrão', 400.00, 5),
('Tinta automotiva branca', 'Pintura acrílica para carro', 150.00, 8),
('Pastilha freio dianteira', 'Pastilha cerâmica', 180.00, 12),
('Correia dentada', 'Correia para motor 1.6', 220.00, 7),
('Embreagem completa', 'Kit embreagem', 850.00, 3),
('Sensor injeção', 'Sensor de pressão combustível', 300.00, 9),
('Amortecedor dianteiro', 'Peça suspensão', 450.00, 6),
('Filtro de combustível', 'Filtro padrão', 50.00, 20),
('Pneu 175/65 R14', 'Pneu radial', 320.00, 10),
('Velas de ignição', 'Conjunto com 4 velas', 100.00, 15),
('Retrovisor esquerdo', 'Retrovisor com controle elétrico', 250.00, 4),
('Para-choque dianteiro', 'Compatível com Onix', 600.00, 2);

-- Inserir ordens de Serviço completas, vinculando Serviços, peças e mecânicos
-- OS_Servico (Ordem de Serviço ↔ Serviços)

INSERT INTO OS_Servico (idOs, id_servico, quantidade) VALUES
(1, 1, 1), -- OS1: troca de óleo
(1, 2, 1), -- OS1: troca filtro ar
(2, 4, 1), -- OS2: revisão elétrica
(3, 5, 1), -- OS3: pintura porta
(4, 6, 1), -- OS4: troca pastilhas freio
(5, 7, 1), -- OS5: correia dentada
(6, 8, 1), -- OS6: diagnóstico injeção
(7, 9, 1), -- OS7: troca embreagem
(8, 10, 1), -- OS8: pintura capô
(9, 14, 1), -- OS9: revisão suspensão
(10, 12, 1), -- OS10: troca bateria
(11, 3, 1), -- OS11: alinhamento
(12, 11, 1), -- OS12: balanceamento
(13, 13, 1), -- OS13: troca óleo câmbio
(14, 4, 1),  -- OS14: revisão elétrica avançada
(15, 15, 1); -- OS15: pintura completa

-- Inserindo Ordem de serviço com peças
-- OS_Peca (Ordem de Serviço ↔ Peças)

INSERT INTO OS_Peca (idOs, id_peca, quantidade) VALUES
(1, 1, 1), -- OS1: filtro óleo
(1, 2, 1), -- OS1: filtro ar
(1, 3, 4), -- OS1: óleo 4L
(2, 4, 1), -- OS2: bateria
(3, 5, 2), -- OS3: tinta automotiva
(4, 6, 1), -- OS4: pastilha freio
(5, 7, 1), -- OS5: correia dentada
(6, 9, 1), -- OS6: sensor injeção
(7, 8, 1), -- OS7: kit embreagem
(8, 5, 1), -- OS8: tinta automotiva
(9, 10, 2), -- OS9: amortecedor dianteiro
(10, 4, 1), -- OS10: bateria
(11, 12, 2), -- OS11: pneus
(12, 13, 1), -- OS12: velas ignição
(13, 3, 3), -- OS13: óleo câmbio
(14, 11, 1), -- OS14: filtro combustível
(15, 14, 1), -- OS15: retrovisor
(15, 15, 1); -- OS15: para-choque

-- Inserindo Ordem de serviço com mecânicos
-- OS_Mecanico (Ordem de Serviço ↔ Mecânicos

INSERT INTO OS_Mecanico (idOs, idMecanico, funcao) VALUES
(1, 1, 'Líder'),
(1, 4, 'Auxiliar'),
(2, 2, 'Responsável'),
(3, 3, 'Pintor'),
(4, 5, 'Freios'),
(5, 1, 'Motorista teste'),
(5, 8, 'Especialista correia'),
(6, 7, 'Diagnóstico');


select * from mecânico;
select * from clients;












