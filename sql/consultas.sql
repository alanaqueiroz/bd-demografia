SELECT * FROM diretorio_brasil_uf;

SELECT * FROM diretorio_brasil_municipio;

SELECT * FROM populacao_brasil;

SELECT * FROM populacao_uf;

SELECT * FROM populacao_municipios;

SELECT COUNT(*) FROM diretorio_brasil_uf;
SELECT COUNT(*) FROM diretorio_brasil_municipio;
SELECT COUNT(*) FROM populacao_brasil;
SELECT COUNT(*) FROM populacao_uf;
SELECT COUNT(*) FROM populacao_municipios;

-- Evolução da população brasileira
SELECT
    ano,
    populacao
FROM populacao_brasil
ORDER BY ano;

-- Estados mais populosos em 2025
SELECT
    u.nome,
    p.populacao
FROM populacao_uf p
JOIN diretorio_brasil_uf u
    ON p.sigla_uf = u.sigla
WHERE p.ano = 2025
ORDER BY p.populacao DESC;

-- População por região em 2025
SELECT
    u.regiao,
    SUM(p.populacao) AS populacao
FROM populacao_uf p
JOIN diretorio_brasil_uf u
    ON p.sigla_uf = u.sigla
WHERE p.ano = 2025
GROUP BY u.regiao
ORDER BY populacao DESC;

-- Crescimento populacional de Bauru
SELECT
    p.ano,
    p.populacao
FROM populacao_municipios p
JOIN diretorio_brasil_municipio m
    ON p.id_municipio = m.id_municipio
WHERE m.nome = 'Bauru'
ORDER BY p.ano;