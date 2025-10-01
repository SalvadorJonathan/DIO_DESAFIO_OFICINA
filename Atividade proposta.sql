-- Atividade proposta
-- Cria um storytelling: problema → dados → solução/ação:
-- SELECT | WHERE | atributos derivados | ORDER BY | HAVING | (JOIN) | 
-- Recuperações simples com SELECT
-- Seleciona todos os mecânicos cadastrados

use oficina;

-- Recuperando dados mecânico
SELECT * FROM Mecânico;
SELECT idMecanico, Fname, especialidade
FROM Mecânico;

-- Seleciona as ordens de serviço registradas
SELECT * FROM OrdemServico;
SELECT idOS, Ordem_de_Serviço, Data_emissão
FROM OrdemServico;

-- Filtros com WHERE
-- Recupera os mecânicos especializados em Elétrica
SELECT * FROM Mecânico;
SELECT Fname, especialidade
FROM Mecânico
WHERE especialidade = 'Elétrica';

-- Recupera ordens de serviço abertas após 01/09/2025
SELECT * FROM OrdemServico;
SELECT idOS, Ordem_de_Serviço, Data_emissão
FROM OrdemServico
WHERE Data_emissão > '2025-09-01';

-- Expressões para gerar atributos derivados
-- Calcula a quantidade de dias desde a abertura da OS
SELECT * FROM OrdemServico;
SELECT idOS,
       Ordem_de_Serviço,
       DATEDIFF(CURDATE(), Data_emissão) AS dias_em_aberto
FROM OrdemServico;

-- Cria um atributo derivado para mostrar a função em letras maiúsculas
SELECT idOS, idMecanico,
       UPPER(funcao) AS funcao_maiuscula
FROM OS_Mecanico;

-- Ordenações com ORDER BY
-- Lista todos os mecânicos ordenados por especialidade
SELECT idMecanico, Fname, especialidade
FROM Mecânico
ORDER BY especialidade ASC;

-- Lista as OS da mais recente para a mais antiga
SELECT * FROM OrdemServico;
SELECT idOS, Ordem_de_Serviço, Data_emissão
FROM OrdemServico
ORDER BY Data_emissão DESC;

-- Condições de filtros aos grupos – HAVING
-- Conta quantas OS cada mecânico participou
SELECT idMecanico, COUNT(idOS) AS total_os
FROM OS_Mecanico
GROUP BY idMecanico
HAVING COUNT(idOS) > 2;  -- Apenas mecânicos com mais de 2 OS

-- Mecânicos que desempenharam mais de 1 função diferente
SELECT idMecanico, COUNT(DISTINCT funcao) AS funcoes_diferentes
FROM OS_Mecanico
GROUP BY idMecanico
HAVING COUNT(DISTINCT funcao) > 1;

-- Marketing: Quem são os clientes mais recorrentes?
SELECT * FROM OrdemServico;
SELECT * FROM Clients;

SELECT 
    C.Fname, 
    C.Lname, 
    COUNT(OS.idOS) AS total_visitas
FROM Clients C
JOIN Veículo V ON C.idClients = V.idClients
JOIN OrdemServico OS ON V.id_veiculo = OS.id_veiculo
GROUP BY C.idClients, C.Fname, C.Lname
ORDER BY total_visitas DESC
LIMIT 5;

-- Controle Operacional: Quais são os serviços mais solicitados?
SELECT S.descricao,
       COUNT(OS_S.id_servico) AS total_pedidos,
       SUM(S.valor_mao_obra * OS_S.quantidade) AS receita_total
FROM Servico S
JOIN OS_Servico OS_S ON S.id_servico = OS_S.id_servico
GROUP BY S.id_servico, S.descricao
ORDER BY receita_total DESC;

-- Marketing Estratégico: Quais carros aparecem mais?
SELECT V.marca, V.modelo, COUNT(OrdemServico.idOS) AS qtd_servicos
FROM Veículo V
JOIN OrdemServico ON V.id_veiculo = OrdemServico.id_veiculo
GROUP BY V.marca, V.modelo
ORDER BY qtd_servicos DESC
LIMIT 10;







