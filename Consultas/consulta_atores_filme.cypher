MATCH p = (a1:Ator)-[:ATUOU_EM]->(f:Filme)<-[:ATUOU_EM]-(a2:Ator)
WHERE elementId(a1) < elementId(a2)
RETURN p;