CREATE DATABASE bd_demografia
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE bd_demografia;

CREATE TABLE `diretorio_brasil_uf` (
  `id_uf` int(11) NOT NULL,
  `sigla` char(2) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `regiao` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_uf`),
  UNIQUE KEY `sigla` (`sigla`)
);

CREATE TABLE `diretorio_brasil_municipio` (
  `id_municipio` varchar(7) NOT NULL,
  `id_municipio_6` varchar(6) DEFAULT NULL,
  `id_municipio_tse` varchar(10) DEFAULT NULL,
  `id_municipio_rf` varchar(10) DEFAULT NULL,
  `id_municipio_bcb` varchar(10) DEFAULT NULL,
  `nome` varchar(200) NOT NULL,
  `capital_uf` tinyint(1) DEFAULT NULL,
  `id_comarca` varchar(20) DEFAULT NULL,
  `id_regiao_saude` varchar(20) DEFAULT NULL,
  `nome_regiao_saude` varchar(200) DEFAULT NULL,
  `id_regiao_imediata` varchar(20) DEFAULT NULL,
  `nome_regiao_imediata` varchar(200) DEFAULT NULL,
  `id_regiao_intermediaria` varchar(20) DEFAULT NULL,
  `nome_regiao_intermediaria` varchar(200) DEFAULT NULL,
  `id_microrregiao` varchar(20) DEFAULT NULL,
  `nome_microrregiao` varchar(200) DEFAULT NULL,
  `id_mesorregiao` varchar(20) DEFAULT NULL,
  `nome_mesorregiao` varchar(200) DEFAULT NULL,
  `id_regiao_metropolitana` varchar(20) DEFAULT NULL,
  `nome_regiao_metropolitana` varchar(200) DEFAULT NULL,
  `ddd` varchar(5) DEFAULT NULL,
  `id_uf` int(11) NOT NULL,
  `sigla_uf` char(2) DEFAULT NULL,
  `nome_uf` varchar(100) DEFAULT NULL,
  `nome_regiao` varchar(100) DEFAULT NULL,
  `amazonia_legal` tinyint(1) DEFAULT NULL,
  `centroide` text DEFAULT NULL,
  `ï»¿id_municipio` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_municipio`),
  KEY `fk_municipio_uf` (`id_uf`),
  CONSTRAINT `fk_municipio_uf` FOREIGN KEY (`id_uf`) REFERENCES `diretorio_brasil_uf` (`id_uf`)
);

CREATE TABLE `populacao_brasil` (
  `ano` smallint(6) NOT NULL,
  `populacao` bigint(20) NOT NULL,
  PRIMARY KEY (`ano`)
);

CREATE TABLE `populacao_uf` (
  `ano` smallint(6) NOT NULL,
  `sigla_uf` char(2) NOT NULL,
  `populacao` bigint(20) NOT NULL,
  PRIMARY KEY (`ano`,`sigla_uf`),
  KEY `fk_populacao_uf` (`sigla_uf`),
  CONSTRAINT `fk_populacao_uf` FOREIGN KEY (`sigla_uf`) REFERENCES `diretorio_brasil_uf` (`sigla`)
);

CREATE TABLE `populacao_municipios` (
  `ano` smallint(6) NOT NULL,
  `id_municipio` varchar(7) NOT NULL,
  `populacao` bigint(20) NOT NULL,
  `sigla_uf` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ano`,`id_municipio`),
  KEY `fk_populacao_municipio` (`id_municipio`),
  CONSTRAINT `fk_populacao_municipio` FOREIGN KEY (`id_municipio`) REFERENCES `diretorio_brasil_municipio` (`id_municipio`)
);