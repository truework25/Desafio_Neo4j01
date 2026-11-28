MATCH (g:Genero {nome: 'Ficção Científica'})<-[r1:PERTENCE_A]-(f:Filme)
OPTIONAL MATCH (d:Diretor)-[r2:DIRIGIU]->(f)
OPTIONAL MATCH (a:Ator)-[r3:ATUOU_EM]->(f)
RETURN g, r1, f, r2, d, r3, a;