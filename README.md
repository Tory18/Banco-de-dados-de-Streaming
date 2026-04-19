# 📺 Projeto Academico de Banco de Dados de um Streaming 
Este repositório contém a modelagem e implementação de um banco de dados para uma plataforma de streaming, abrangendo desde o cadastro de clientes até a análise de métricas de visualização e disponibilidade regional.

## Autores
* Vitória Luz Edwards -- [Perfil GitHub](https://github.com/Tory18)
* Luane dos Santos Lopes -- [Perfil GitHub](https://github.com/luanesant)
* Samuel Izumisawa Mendes 

## Tecnologia e Ferramenta
* **SGBD:** MySQL
* **Modelagem:** Diagrama Entidade-Relacionamento (ER) e Esquema Relacional
* **Linguagem:** SQL



## Esquema Relacional 
O banco foi estruturado seguindo as regras de normalização:

* **CLIENTE** (id_cliente, nome, email, data_cadastro, pais, regiao_residencia, data_nascimento)
* **PLANO** (id_plano, cap_dispositivos, qualidade, preco_mensal)
* **ASSINATURA** (id_assinatura, #id_cliente, #id_plano, data_inicio, data_fim)
* **SESSAO** (id_sessao, #id_assinatura, #id_filme, qualidade_reproducao, duracao_sessao, tipo_dispositivo, hora_inicio, data)
* **FILME** (id_filme, titulo, duracao, genero, classificacao_indicativa, estudio_produtora, idioma, sinopse)
* **REGIAO** (id_regiao, nome)
* **DISPONIBILIDADE** (#id_filme, #id_regiao)
* **FAVORITA** (#id_cliente, #id_filme, data_favoritado)
* **AVALIA** (#id_cliente, #id_filme, nota)


### 1. Criação do Banco (DDL)
O script cria tabelas com restrições de integridade, chaves primárias e estrangeiras.
> Veja o código completo no arquivo `todos_comandos.sql`.

### Consultas 
O projeto conta com consultas avançadas para extração de insights, como:
* **Filtros Regionais:** Filmes disponíveis por região específica.
* **Engajamento:** Ranking de filmes favoritos e média de avaliações por gênero.
* **Métricas de Uso:** Total de minutos assistidos e contagem de sessões por mês/ano.
* **Análise de Performance:** Distribuição percentual da qualidade de reprodução (SD/HD/4K) por usuário.
* **Gestão de Planos:** Histórico de migração de planos e clientes ativos por categoria.



## Diferenciais Técnicos

- **Integridade Referencial:** Uso rigoroso de Chaves Estrangeiras (FKs) para garantir a consistência dos dados.
- **Normalização:** Estrutura projetada para evitar redundância de dados.
- **Consultas Complexas:** Implementação de JOINS, funções de agregação (SUM, AVG, COUNT) e subconsultas.

## Como executar
1. Clone este repositório.
2. Importe o arquivo SQL no seu ambiente MySQL (Workbench, CLI, etc).
3. Execute as consultas da seção "Consultas sugeridas" para testar o comportamento do banco.
