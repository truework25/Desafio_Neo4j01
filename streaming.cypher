// Restrições
CREATE CONSTRAINT usuario_email_unico IF NOT EXISTS
FOR (u:Usuario) REQUIRE u.email IS UNIQUE;

CREATE CONSTRAINT filme_titulo_unico IF NOT EXISTS
FOR (f:Filme) REQUIRE f.titulo IS UNIQUE;

CREATE CONSTRAINT genero_nome_unico IF NOT EXISTS
FOR (g:Genero) REQUIRE g.nome IS UNIQUE;

CREATE CONSTRAINT ator_nome_unico IF NOT EXISTS
FOR (a:Ator) REQUIRE a.nome IS UNIQUE;

CREATE CONSTRAINT diretor_nome_unico IF NOT EXISTS
FOR (d:Diretor) REQUIRE d.nome IS UNIQUE;

// Usuários
MERGE (:Usuario {nome: 'Alice', email: 'alice@streaming.com', pais: 'Brasil'})
MERGE (:Usuario {nome: 'Bob', email: 'bob@streaming.com', pais: 'Brasil'})
MERGE (:Usuario {nome: 'Carla', email: 'carla@streaming.com', pais: 'Portugal'})
MERGE (:Usuario {nome: 'Daniel', email: 'daniel@streaming.com', pais: 'Brasil'})
MERGE (:Usuario {nome: 'Elena', email: 'elena@streaming.com', pais: 'Argentina'})
MERGE (:Usuario {nome: 'Fábio', email: 'fabio@streaming.com', pais: 'Brasil'})
MERGE (:Usuario {nome: 'Gabriela', email: 'gabriela@streaming.com', pais: 'Brasil'})
MERGE (:Usuario {nome: 'Henrique', email: 'henrique@streaming.com', pais: 'Portugal'})
MERGE (:Usuario {nome: 'Isabela', email: 'isabela@streaming.com', pais: 'Brasil'})
MERGE (:Usuario {nome: 'João', email: 'joao@streaming.com', pais: 'Brasil'});

// Filmes
MERGE (:Filme {titulo: 'Inception', anoLancamento: 2010, duracaoMin: 148})
MERGE (:Filme {titulo: 'Titanic', anoLancamento: 1997, duracaoMin: 195})
MERGE (:Filme {titulo: 'Interstellar', anoLancamento: 2014, duracaoMin: 169})
MERGE (:Filme {titulo: 'The Matrix', anoLancamento: 1999, duracaoMin: 136})
MERGE (:Filme {titulo: 'Parasite', anoLancamento: 2019, duracaoMin: 132})
MERGE (:Filme {titulo: 'Gladiator', anoLancamento: 2000, duracaoMin: 155})
MERGE (:Filme {titulo: 'Pulp Fiction', anoLancamento: 1994, duracaoMin: 154})
MERGE (:Filme {titulo: 'Mad Max: Fury Road', anoLancamento: 2015, duracaoMin: 120})
MERGE (:Filme {titulo: 'The Dark Knight', anoLancamento: 2008, duracaoMin: 152})
MERGE (:Filme {titulo: 'Spirited Away', anoLancamento: 2001, duracaoMin: 125});

// Gêneros, atores e diretores
MERGE (:Genero {nome: 'Ficção Científica'})
MERGE (:Genero {nome: 'Drama'})
MERGE (:Genero {nome: 'Ação'})
MERGE (:Genero {nome: 'Suspense'})
MERGE (:Genero {nome: 'Crime'})
MERGE (:Genero {nome: 'Animação'})

MERGE (:Ator {nome: 'Leonardo DiCaprio'})
MERGE (:Ator {nome: 'Kate Winslet'})
MERGE (:Ator {nome: 'Matthew McConaughey'})
MERGE (:Ator {nome: 'Keanu Reeves'})
MERGE (:Ator {nome: 'Song Kang-ho'})
MERGE (:Ator {nome: 'Russell Crowe'})
MERGE (:Ator {nome: 'Uma Thurman'})
MERGE (:Ator {nome: 'Tom Hardy'})
MERGE (:Ator {nome: 'Christian Bale'})
MERGE (:Ator {nome: 'Rumi Hiiragi'})

MERGE (:Diretor {nome: 'Christopher Nolan'})
MERGE (:Diretor {nome: 'James Cameron'})
MERGE (:Diretor {nome: 'The Wachowskis'})
MERGE (:Diretor {nome: 'Bong Joon-ho'})
MERGE (:Diretor {nome: 'Ridley Scott'})
MERGE (:Diretor {nome: 'Quentin Tarantino'})
MERGE (:Diretor {nome: 'George Miller'})
MERGE (:Diretor {nome: 'Hayao Miyazaki'});

// Relacionamentos
MATCH (f:Filme {titulo: 'Inception'}), (g1:Genero {nome: 'Ficção Científica'}), (g2:Genero {nome: 'Ação'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'Titanic'}), (g1:Genero {nome: 'Drama'})
MERGE (f)-[:PERTENCE_A]->(g1);

MATCH (f:Filme {titulo: 'Interstellar'}), (g1:Genero {nome: 'Ficção Científica'}), (g2:Genero {nome: 'Drama'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'The Matrix'}), (g1:Genero {nome: 'Ficção Científica'}), (g2:Genero {nome: 'Ação'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'Parasite'}), (g1:Genero {nome: 'Drama'}), (g2:Genero {nome: 'Suspense'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'Gladiator'}), (g1:Genero {nome: 'Ação'}), (g2:Genero {nome: 'Drama'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'Pulp Fiction'}), (g1:Genero {nome: 'Crime'}), (g2:Genero {nome: 'Drama'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'Mad Max: Fury Road'}), (g1:Genero {nome: 'Ação'}), (g2:Genero {nome: 'Ficção Científica'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'The Dark Knight'}), (g1:Genero {nome: 'Ação'}), (g2:Genero {nome: 'Crime'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

MATCH (f:Filme {titulo: 'Spirited Away'}), (g1:Genero {nome: 'Animação'}), (g2:Genero {nome: 'Drama'})
MERGE (f)-[:PERTENCE_A]->(g1)
MERGE (f)-[:PERTENCE_A]->(g2);

// Elenco
MATCH (a:Ator {nome: 'Leonardo DiCaprio'}), (f1:Filme {titulo: 'Inception'}), (f2:Filme {titulo: 'Titanic'})
MERGE (a)-[:ATUOU_EM]->(f1)
MERGE (a)-[:ATUOU_EM]->(f2);

MATCH (a:Ator {nome: 'Kate Winslet'}), (f:Filme {titulo: 'Titanic'})
MERGE (a)-[:ATUOU_EM]->(f);

MATCH (a:Ator {nome: 'Matthew McConaughey'}), (f:Filme {titulo: 'Interstellar'})
MERGE (a)-[:ATUOU_EM]->(f);

MATCH (a:Ator {nome: 'Keanu Reeves'}), (f:Filme {titulo: 'The Matrix'})
MERGE (a)-[:ATUOU_EM]->(f);

MATCH (a:Ator {nome: 'Song Kang-ho'}), (f:Filme {titulo: 'Parasite'})
MERGE (a)-[:ATUOU_EM]->(f);

MATCH (a:Ator {nome: 'Russell Crowe'}), (f:Filme {titulo: 'Gladiator'})
MERGE (a)-[:ATUOU_EM]->(f);

MATCH (a:Ator {nome: 'Uma Thurman'}), (f:Filme {titulo: 'Pulp Fiction'})
MERGE (a)-[:ATUOU_EM]->(f);

MATCH (a:Ator {nome: 'Tom Hardy'}), (f1:Filme {titulo: 'Mad Max: Fury Road'}), (f2:Filme {titulo: 'Inception'})
MERGE (a)-[:ATUOU_EM]->(f1)
MERGE (a)-[:ATUOU_EM]->(f2);

MATCH (a:Ator {nome: 'Christian Bale'}), (f:Filme {titulo: 'The Dark Knight'})
MERGE (a)-[:ATUOU_EM]->(f);

MATCH (a:Ator {nome: 'Rumi Hiiragi'}), (f:Filme {titulo: 'Spirited Away'})
MERGE (a)-[:ATUOU_EM]->(f);

// Direção 
MATCH (d:Diretor {nome: 'Christopher Nolan'}), (f1:Filme {titulo: 'Inception'}), (f2:Filme {titulo: 'Interstellar'}), (f3:Filme {titulo: 'The Dark Knight'})
MERGE (d)-[:DIRIGIU]->(f1)
MERGE (d)-[:DIRIGIU]->(f2)
MERGE (d)-[:DIRIGIU]->(f3);

MATCH (d:Diretor {nome: 'James Cameron'}), (f:Filme {titulo: 'Titanic'})
MERGE (d)-[:DIRIGIU]->(f);

MATCH (d:Diretor {nome: 'The Wachowskis'}), (f:Filme {titulo: 'The Matrix'})
MERGE (d)-[:DIRIGIU]->(f);

MATCH (d:Diretor {nome: 'Bong Joon-ho'}), (f:Filme {titulo: 'Parasite'})
MERGE (d)-[:DIRIGIU]->(f);

MATCH (d:Diretor {nome: 'Ridley Scott'}), (f:Filme {titulo: 'Gladiator'})
MERGE (d)-[:DIRIGIU]->(f);

MATCH (d:Diretor {nome: 'Quentin Tarantino'}), (f:Filme {titulo: 'Pulp Fiction'})
MERGE (d)-[:DIRIGIU]->(f);

MATCH (d:Diretor {nome: 'George Miller'}), (f:Filme {titulo: 'Mad Max: Fury Road'})
MERGE (d)-[:DIRIGIU]->(f);

MATCH (d:Diretor {nome: 'Hayao Miyazaki'}), (f:Filme {titulo: 'Spirited Away'})
MERGE (d)-[:DIRIGIU]->(f);

// Histórico
MATCH (u:Usuario {nome: 'Alice'}), (f:Filme {titulo: 'Inception'})
MERGE (u)-[:ASSISTIU {avaliacao: 5.0}]->(f);
MATCH (u:Usuario {nome: 'Alice'}), (f:Filme {titulo: 'The Matrix'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.8}]->(f);

MATCH (u:Usuario {nome: 'Bob'}), (f:Filme {titulo: 'Inception'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.5}]->(f);
MATCH (u:Usuario {nome: 'Bob'}), (f:Filme {titulo: 'Interstellar'})
MERGE (u)-[:ASSISTIU {avaliacao: 5.0}]->(f);

MATCH (u:Usuario {nome: 'Carla'}), (f:Filme {titulo: 'Titanic'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.9}]->(f);
MATCH (u:Usuario {nome: 'Carla'}), (f:Filme {titulo: 'Parasite'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.7}]->(f);

MATCH (u:Usuario {nome: 'Daniel'}), (f:Filme {titulo: 'Gladiator'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.6}]->(f);
MATCH (u:Usuario {nome: 'Daniel'}), (f:Filme {titulo: 'The Dark Knight'})
MERGE (u)-[:ASSISTIU {avaliacao: 5.0}]->(f);

MATCH (u:Usuario {nome: 'Elena'}), (f:Filme {titulo: 'Pulp Fiction'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.8}]->(f);
MATCH (u:Usuario {nome: 'Elena'}), (f:Filme {titulo: 'Spirited Away'})
MERGE (u)-[:ASSISTIU {avaliacao: 5.0}]->(f);

MATCH (u:Usuario {nome: 'Fábio'}), (f:Filme {titulo: 'Mad Max: Fury Road'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.7}]->(f);
MATCH (u:Usuario {nome: 'Fábio'}), (f:Filme {titulo: 'Inception'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.4}]->(f);

MATCH (u:Usuario {nome: 'Gabriela'}), (f:Filme {titulo: 'Interstellar'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.9}]->(f);
MATCH (u:Usuario {nome: 'Gabriela'}), (f:Filme {titulo: 'Spirited Away'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.8}]->(f);

MATCH (u:Usuario {nome: 'Henrique'}), (f:Filme {titulo: 'Parasite'})
MERGE (u)-[:ASSISTIU {avaliacao: 5.0}]->(f);
MATCH (u:Usuario {nome: 'Henrique'}), (f:Filme {titulo: 'Pulp Fiction'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.6}]->(f);

MATCH (u:Usuario {nome: 'Isabela'}), (f:Filme {titulo: 'Titanic'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.5}]->(f);
MATCH (u:Usuario {nome: 'Isabela'}), (f:Filme {titulo: 'Gladiator'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.7}]->(f);

MATCH (u:Usuario {nome: 'João'}), (f:Filme {titulo: 'The Dark Knight'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.9}]->(f);
MATCH (u:Usuario {nome: 'João'}), (f:Filme {titulo: 'Mad Max: Fury Road'})
MERGE (u)-[:ASSISTIU {avaliacao: 4.6}]->(f);