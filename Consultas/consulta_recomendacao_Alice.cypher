MATCH p = (u:Usuario {nome: 'Alice'})-[:ASSISTIU]->(vistos:Filme)-[:PERTENCE_A]->(g:Genero)<-[:PERTENCE_A]-(recomendado:Filme)
WHERE NOT (u)-[:ASSISTIU]->(recomendado)
RETURN p;