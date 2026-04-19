USE streaming_data;

-- Listar os títulos dos filmes disponíveis na região “Y”.

SELECT 
	f.titulo,
    r.nome AS nome_regiao
FROM filme f
JOIN disponibilidade d
	ON f.id_filme = d.id_filme
JOIN regiao r
	ON r.id_regiao = d.id_regiao
WHERE r.id_regiao = 3;

-- Listar os filmes “favoritos” do cliente “X” (nome ou e-mail), em ordem decrescente da data em que foram favoritados.

SELECT 
	c.nome,
	f.titulo,
    v.data_favoritado
FROM cliente c
JOIN favorita v
	ON c.id_cliente = v.id_cliente 
JOIN filme f
	ON v.id_filme = f.id_filme
WHERE c.id_cliente = 2
ORDER BY data_favoritado DESC;

-- Listar os títulos dos filmes do gênero “G” que receberam média de avaliação ≥ 4 entre todos os clientes.

SELECT 
    f.titulo,
    f.genero, 
    AVG(a.nota) AS media_de_avaliacao
FROM filme f
JOIN avalia a
    ON f.id_filme = a.id_filme 
WHERE f.genero = 'Romance' 
GROUP BY f.id_filme, f.titulo, f.genero
HAVING AVG(a.nota) >= 4;


-- Listar os filmes que não tiveram nenhuma sessão de visualização em um período informado (ex.: de 01/08/2025 a 31/08/2025).
SELECT 
    f.titulo,
    s.data
FROM filme f
JOIN sessao s
    ON f.id_filme = s.id_filme 
WHERE s.data BETWEEN  '2025-08-01' and '2025-08-31';

-- Para cada filme disponível na região “Y”, listar o total de visualizações (contagem de sessões) e o total de minutos assistidos no mês “M/AAAA”.

SELECT 
	f.titulo,
    d.id_regiao,
    COUNT(s.id_sessao) AS total_visializacao,
    SUM(s.duracao_sessao) AS total_minutos_assistidos
FROM disponibilidade d
JOIN filme f
	ON f.id_filme = d.id_filme
JOIN sessao s
	ON d.id_filme = s.id_filme
WHERE d.id_regiao = 1 AND month(s.data) = 10 AND  year(s.data) = 2025
GROUP BY f.id_filme, f.titulo, d.id_regiao;


-- Listar o total de horas assistidas pelo cliente “X” em um período, agrupado por gênero do filme.
SELECT 
	c.nome,
    f.genero,
	SUM(s.duracao_sessao)/ 60 AS  horas_assistidos
FROM cliente c
JOIN assinatura a 	
	ON c.id_cliente = a.id_cliente
JOIN sessao s
	ON a.id_assinatura = s.id_assinatura
JOIN filme f
	ON f.id_filme = s.id_filme
WHERE s.id_cliente = 60  
GROUP BY f.genero, c.nome
ORDER BY horas_assistidos DESC;

-- Listar, para cada plano de assinatura, a quantidade de clientes ativos e a média de dispositivos simultâneos máximos permitidos (com base na definição do plano)

SELECT 
	p.id_plano,
    COUNT(a.id_cliente) AS clientes_ativos,
    p.cap_dispositivos
FROM assinatura a
JOIN plano p
	ON p.id_plano = a.id_plano
WHERE data_fim IS NULL
GROUP BY p.id_plano;

-- Top 5 filmes mais assistidos na região “Y” no último mês, ordenados pelo total de minutos assistidos (desempate por maior número de sessões).

SELECT 
	d.id_filme,
    f.titulo,
	SUM(s.duracao_sessao) AS total_minutos_assistidos,
    COUNT(s.id_sessao) AS total_sessoes
FROM disponibilidade d
JOIN sessao s
	ON d.id_filme = s.id_filme
JOIN filme f
	ON f.id_filme = d.id_filme
WHERE d.id_regiao = 4 AND month(s.data) = 9 AND year(s.data) = 2025
GROUP BY f.id_filme, f.titulo
ORDER BY total_minutos_assistidos DESC, total_sessoes DESC
LIMIT 5;

-- Listar a distribuição de qualidade de reprodução (SD/HD/4K, etc.) nas sessões do cliente “X” no período informado (percentual por qualidade).

SELECT 
	s.qualidade_reproducao,
    COUNT(s.id_sessao) AS total_sessao,
    ROUND(
		COUNT(s.id_sessao) * 100.0 / (
		SELECT COUNT(*)
		FROM sessao s2
		JOIN assinatura a2 
			ON a2.id_assinatura = s2.id_assinatura
		WHERE a2.id_assinatura = 154 AND s2.data BETWEEN '2025-05-01' and '2025-12-30'),2)
    AS percentual_por_qualidade
FROM sessao s
JOIN assinatura a
	ON a.id_assinatura = s.id_assinatura
WHERE a.id_assinatura = 154 AND s.data BETWEEN '2025-05-01' and '2025-12-30'
GROUP BY s.qualidade_reproducao;

-- Listar os clientes que alteraram de plano no último trimestre, exibindo plano anterior, novo plano, data de início e término de cada assinatura (histórico).

SELECT 
	c.id_cliente,
	c.nome,
    antigo_ass.id_plano AS plano_anterior,
    atual_ass.id_plano AS plano_atual,
    atual_ass.data_inicio,
    atual_ass.data_fim
FROM assinatura atual_ass
JOIN cliente c
	ON atual_ass.id_cliente = c.id_cliente
JOIN assinatura antigo_ass
	ON antigo_ass.id_cliente = atual_ass.id_cliente 
    AND antigo_ass.data_inicio = (
		SELECT MAX(a2.data_inicio)
        FROM assinatura a2
        WHERE a2.id_cliente = atual_ass.id_cliente AND a2.data_inicio < atual_ass.data_inicio
    )
WHERE atual_ass.data_inicio >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH) 
AND antigo_ass.id_plano <> atual_ass.id_plano;














