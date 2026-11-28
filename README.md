# Modelagem de Dados em Grafos para um Serviço de Streaming

Projeto prático de modelagem e consulta em bancos de dados orientados a grafos com **Neo4j**, **Cypher** e **Arrows.app**, representando o catálogo e o histórico de consumo de um serviço de streaming.

## 1. Contexto e Justificativa do Uso de Grafos

Em plataformas de streaming, o valor dos dados está diretamente ligado às conexões entre pessoas e conteúdos: quem assistiu ao quê, qual avaliação atribuiu, quais atores e diretores participaram de cada obra e como os títulos se agrupam por gênero.

Em um modelo relacional tradicional, responder a perguntas de recomendação (como *"quais filmes não assistidos combinam com os gêneros ou atores favoritos de um usuário?"*) exige múltiplos *joins* entre tabelas intermediárias (`usuario_filme`, `filme_ator`, `filme_genero`). Com **Neo4j**, essas relações são armazenadas como estruturas de primeira classe, permitindo percorrer caminhos de dois ou três saltos de forma direta, legível e previsível.

---

## 2. Modelo do Grafo

O esquema foi projetado no **Arrows.app** e validado diretamente no **Neo4j** via `CALL db.schema.visualization()`.

### Entidades (Nós e Labels)
* `:Usuario` — `nome`, `email`, `pais`
* `:Filme` — `titulo`, `anoLancamento`, `duracaoMin`
* `:Serie` — `titulo`, `temporadas`
* `:Genero` — `nome`
* `:Ator` — `nome`
* `:Diretor` — `nome`

### Relacionamentos
* `(:Usuario)-[:ASSISTIU {avaliacao}]->(:Filme | :Serie)` — Registra a visualização e a nota atribuída pelo usuário diretamente na aresta.
* `(:Ator)-[:ATUOU_EM]->(:Filme | :Serie)` — Liga integrantes do elenco às obras em que atuaram.
* `(:Diretor)-[:DIRIGIU]->(:Filme | :Serie)` — Liga diretores às produções que dirigiram.
* `(:Filme | :Serie)-[:PERTENCE_A]->(:Genero)` — Classifica filmes e séries em um ou mais gêneros.

### Visualização do Esquema
> Substitua os caminhos abaixo pelos arquivos salvos na pasta `diagrama/` e `evidencias/`:

* Diagrama conceitual (Arrows.app): `diagrama/modelo-streaming.png`
* Esquema gerado no Neo4j (`CALL db.schema.visualization()`): `evidencias/schema-neo4j.png`

---

## 3. Estrutura do Repositório

```text
neo4j-streaming-grafo/
├── README.md
├── diagrama/
│   ├── modelo-streaming.png
│   └── diagrama-streaming.json
├── cypher/
│   ├── 01_carga_dados.cypher
│   └── 02_consultas_negocio.cypher
└── evidencias/
    ├── schema-neo4j.png
    ├── recomendacao_genero.png
    └── recomendacao_ator.png