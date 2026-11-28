// Recomendação por Gênero
MATCH (u:Usuario {nome: 'Alice'})-[:ASSISTIU]->(vistos:Filme)-[:PERTENCE_A]->(g:Genero)
MATCH (recomendado:Filme)-[:PERTENCE_A]->(g)
WHERE NOT (u)-[:ASSISTIU]->(recomendado)
OPTIONAL MATCH (:Usuario)-[a:ASSISTIU]->(recomendado)
RETURN DISTINCT recomendado.titulo AS titulo,
       collect(DISTINCT g.nome) AS generos_em_comum,
       round(avg(a.avaliacao), 2) AS media_avaliacao
ORDER BY media_avaliacao DESC, titulo ASC;

// ==========================================
// 2. RECOMENDAÇÃO POR ATOR (FILMES BEM AVALIADOS)
// ==========================================
MATCH (u:Usuario {nome: 'Alice'})-[a:ASSISTIU]->(filme:Filme)<-[:ATUOU_EM]-(ator:Ator)
WHERE a.avaliacao >= 4.5
MATCH (ator)-[:ATUOU_EM]->(sugestao:Filme)
WHERE NOT (u)-[:ASSISTIU]->(sugestao)
RETURN sugestao.titulo AS titulo,
       collect(DISTINCT ator.nome) AS atores_favoritos
ORDER BY size(atores_favoritos) DESC, titulo ASC;

// ==========================================
// 3. RECOMENDAÇÃO POR DIRETOR
// ==========================================
MATCH (u:Usuario {nome: 'Alice'})-[a:ASSISTIU]->(filme:Filme)<-[:DIRIGIU]-(diretor:Diretor)
WHERE a.avaliacao >= 4.5
MATCH (diretor)-[:DIRIGIU]->(sugestao:Filme)
WHERE NOT (u)-[:ASSISTIU]->(sugestao)
RETURN sugestao.titulo AS titulo,
       collect(DISTINCT diretor.nome) AS diretores
ORDER BY titulo ASC;

// ==========================================
// 4. USUÁRIOS SIMILARES ("QUEM ASSISTIU TAMBÉM ASSISTIU")
// ==========================================
MATCH (u:Usuario {nome: 'Alice'})-[:ASSISTIU]->(comum:Filme)<-[:ASSISTIU]-(outro:Usuario)-[a:ASSISTIU]->(outroFilme:Filme)
WHERE u <> outro
  AND NOT (u)-[:ASSISTIU]->(outroFilme)
  AND a.avaliacao >= 4.0
RETURN outroFilme.titulo AS titulo,
       count(DISTINCT outro) AS usuarios_similares,
       round(avg(a.avaliacao), 2) AS media_nota
ORDER BY usuarios_similares DESC, media_nota DESC;

// ==========================================
// 5. FILMES MAIS BEM AVALIADOS DA PLATAFORMA
// ==========================================
MATCH (:Usuario)-[a:ASSISTIU]->(f:Filme)
RETURN f.titulo AS titulo,
       f.anoLancamento AS ano,
       count(a) AS total_avaliacoes,
       round(avg(a.avaliacao), 2) AS media_avaliacao
ORDER BY media_avaliacao DESC, total_avaliacoes DESC;