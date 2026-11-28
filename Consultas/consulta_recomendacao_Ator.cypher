MATCH p = (u:Usuario {nome: 'Alice'})-[a:ASSISTIU]->(filme:Filme)<-[:ATUOU_EM]-(ator:Ator)-[:ATUOU_EM]->(sugestao:Filme)
WHERE a.avaliacao >= 4.5
  AND NOT (u)-[:ASSISTIU]->(sugestao)
RETURN p;