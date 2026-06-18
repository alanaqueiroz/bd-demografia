# bd-demografia

# Banco de Dados Demográfico Brasileiro

Projeto desenvolvido na disciplina Laboratório de Desenvolvimento de Banco de Dados V da FATEC Bauru.

Objetivo: transformar dados públicos do IBGE em um banco de dados relacional acessível à sociedade.

Preparação dos Dados de População dos Municípios Brasileiros

Este projeto utiliza dados públicos do IBGE referentes à população dos municípios brasileiros.

Antes de utilizar os dados em um sistema de banco de dados, foi realizada uma etapa de verificação e organização das informações.

O objetivo dessa atividade foi garantir que os dados estivessem completos, organizados e adequados para consulta.

A disponibilização dessas informações pode auxiliar estudantes, pesquisadores, gestores públicos e cidadãos interessados em compreender a evolução populacional dos municípios brasileiros.

Com os dados organizados, torna-se mais fácil realizar consultas, gerar relatórios e produzir análises que apoiem decisões baseadas em informações oficiais.

O banco de dados permite consultar informações populacionais do Brasil, estados e municípios entre os anos de 1991 e 2025.

Exemplos de utilização:

- Identificar os estados mais populosos;
- Acompanhar o crescimento de municípios;
- Comparar regiões brasileiras;
- Apoiar pesquisas acadêmicas;
- Auxiliar planejamento público.

Este projeto foi desenvolvido utilizando dados públicos do Instituto Brasileiro de Geografia e Estatística (IBGE) com o objetivo de facilitar o acesso a informações demográficas do Brasil.

Os dados foram coletados, tratados, padronizados e armazenados em banco de dados relacional MySQL, permitindo consultas sobre a evolução populacional do país, estados e municípios.

O material pode ser utilizado por:

- Estudantes;
- Pesquisadores;
- Jornalistas;
- Gestores públicos;
- Empresas;
- Cidadãos interessados em informações demográficas.

As informações apresentadas auxiliam na compreensão do crescimento populacional brasileiro, contribuindo para estudos acadêmicos, planejamento urbano, desenvolvimento regional e tomada de decisões baseada em dados.

Fonte dos dados:
IBGE – Instituto Brasileiro de Geografia e Estatística

Tratamento dos dados:
Projeto acadêmico desenvolvido na disciplina Laboratório de Desenvolvimento de Banco de Dados V – FATEC Bauru.

```
bd-demografia
│
├── dados-originais
│   ├── br_bd_diretorios_brasil_municipio.csv
│   ├── br_bd_diretorios_brasil_uf.csv
│   ├── br_ibge_populacao_brasil.csv
│   ├── br_ibge_populacao_municipio.csv
│   └── br_ibge_populacao_uf.csv
│
├── dados-tratados
│   ├── diretorios_brasil_municipio_tratado.csv
│   ├── diretorios_brasil_uf_tratado.csv
│   ├── populacao_brasil_tratado.csv
│   ├── populacao_municipios_tratado.csv
│   └── populacao_uf_tratado.csv
│
├── imagens
│   ├── diagrama_er.png
│   ├── dashboard.png
│   └── consultas.png 
│
├── sql
│   ├── db_demografia.sql
│   └── consultas.sql
│
├── Dashboard.xlsx
├── Demografia Completa.xlsx
│
└── README.md
```

## Modelo Entidade-Relacionamento

![DER](imagens/diagrama_er.png)

## Dashboard

### Crescimento populacional de Bauru
![Dashboard](imagens/dashboard1.png)

### Estados mais populosos em 2025
![Dashboard](imagens/dashboard2.png)

### Evolução da população brasileira
![Dashboard](imagens/dashboard3.png)

### População por região em 2025
![Dashboard](imagens/dashboard4.png)

Autora:
Alana Queiroz Braga