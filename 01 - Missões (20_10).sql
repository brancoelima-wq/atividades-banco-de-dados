
-- ==========================================
-- CRIAÇÃO DO BANCO DE DADOS
-- ==========================================

CREATE DATABASE loja;
USE loja;

-- ==========================================
-- CRIAÇÃO DA TABELA
-- ==========================================

CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    categoria VARCHAR(100) NOT NULL
);

-- ==========================================
-- MISSÃO 1 - ARREDONDAMENTOS COM FLOOR
-- ==========================================

-- 1. Nome, preço e preço arredondado para baixo

SELECT
    nome,
    preco,
    FLOOR(preco) AS preco_arredondado_baixo
FROM produtos;

-- 2. Quantidade de caixas completas (6 unidades)

SELECT
    nome,
    estoque,
    FLOOR(estoque / 6) AS caixas_completas
FROM produtos;

-- 3. Quantidade de kits completos (4 unidades)

SELECT
    nome,
    estoque,
    FLOOR(estoque / 4) AS kits_completos
FROM produtos;

-- 4. Preço médio por categoria e arredondamento para baixo

SELECT
    categoria,
    AVG(preco) AS preco_medio,
    FLOOR(AVG(preco)) AS media_arredondada_baixo
FROM produtos
GROUP BY categoria;


-- ==========================================
-- MISSÃO 2 - ARREDONDAMENTOS COM CEILING
-- ==========================================

-- 5. Nome, preço e preço arredondado para cima

SELECT
    nome,
    preco,
    CEILING(preco) AS preco_arredondado_cima
FROM produtos;

-- 6. Quantidade de caixas necessárias (6 unidades)

SELECT
    nome,
    estoque,
    CEILING(estoque / 6.0) AS caixas_necessarias
FROM produtos;

-- 7. Pacotes de 8 unidades para comprar pelo menos 25 unidades

SELECT
    nome,
    CEILING(25 / 8.0) AS pacotes_comprar
FROM produtos;

-- 8. Preço original, arredondado para baixo,
-- arredondado para cima e diferença

SELECT
    nome,
    preco,
    FLOOR(preco) AS preco_baixo,
    CEILING(preco) AS preco_cima,
    CEILING(preco) - FLOOR(preco) AS diferenca
FROM produtos;


-- ==========================================
-- MISSÃO 3 - FILTROS DE GRUPOS COM HAVING
-- ==========================================

-- 9. Categorias com mais de 3 produtos

SELECT
    categoria,
    COUNT(*) AS quantidade_produtos
FROM produtos
GROUP BY categoria
HAVING COUNT(*) > 3;

-- 10. Categorias com estoque total superior a 50

SELECT
    categoria,
    SUM(estoque) AS total_estoque
FROM produtos
GROUP BY categoria
HAVING SUM(estoque) > 50;

-- 11. Categorias com preço médio maior que R$ 100

SELECT
    categoria,
    AVG(preco) AS preco_medio
FROM produtos
GROUP BY categoria
HAVING AVG(preco) > 100;

-- 12. Categorias com valor total do estoque
-- superior a R$ 5.000, considerando estoque maior que zero

SELECT
    categoria,
    SUM(preco * estoque) AS valor_total_estoque
FROM produtos
WHERE estoque > 0
GROUP BY categoria
HAVING SUM(preco * estoque) > 5000;


-- ==========================================
-- MISSÃO 4 - CLASSIFICAÇÕES COM CASE
-- ==========================================

-- 13. Classificação: fora de estoque ou disponível

SELECT
    nome,
    estoque,
    CASE
        WHEN estoque = 0 THEN 'Fora de estoque'
        WHEN estoque > 0 THEN 'Disponível'
    END AS classificacao
FROM produtos;

-- 14. Classificação conforme a quantidade em estoque

SELECT
    nome,
    estoque,
    CASE
        WHEN estoque = 0 THEN 'Esgotado'
        WHEN estoque BETWEEN 1 AND 5 THEN 'Estoque crítico'
        WHEN estoque BETWEEN 6 AND 20 THEN 'Estoque moderado'
        WHEN estoque > 20 THEN 'Estoque adequado'
    END AS classificacao
FROM produtos;

-- 15. Classificação conforme o preço

SELECT
    nome,
    preco,
    CASE
        WHEN preco < 100 THEN 'Econômico'
        WHEN preco BETWEEN 100 AND 500 THEN 'Intermediário'
        WHEN preco > 500 THEN 'Premium'
    END AS classificacao
FROM produtos;

-- 16. Quantidade necessária para reposição até 20 unidades

SELECT
    nome,
    estoque,
    CASE
        WHEN estoque < 20 THEN 20 - estoque
        ELSE 0
    END AS quantidade_reposicao
FROM produtos;


-- ==========================================
-- DESAFIO FINAL - RELATÓRIO DE REPOSIÇÃO
-- ==========================================

SELECT
    categoria,

    COUNT(*) AS quantidade_produtos,

    SUM(estoque) AS total_unidades_estoque,

    AVG(preco) AS preco_medio_original,

    CEILING(AVG(preco)) AS preco_medio_arredondado,

    SUM(preco * estoque) AS valor_total_estoque,

    CASE
        WHEN SUM(estoque) < 20
            THEN 'Reposição urgente'

        WHEN SUM(estoque) BETWEEN 20 AND 50
            THEN 'Atenção'

        WHEN SUM(estoque) > 50
            THEN 'Estoque confortável'
    END AS classificacao_estoque

FROM produtos

GROUP BY categoria

HAVING COUNT(*) >= 2

ORDER BY total_unidades_estoque ASC;


-- ==========================================
-- FIM DA ATIVIDADE
-- ==========================================
