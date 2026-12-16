USE forma;
-- 1. Ficha por variante
SELECT m.referencia,t.numero,c.nome componente,ma.nome material,e.quantidade,e.unidade FROM estrutura e JOIN variante v ON v.id=e.variante_id JOIN modelo m ON m.id=v.modelo_id JOIN tamanho t ON t.id=v.tamanho_id JOIN componente c ON c.id=e.componente_id JOIN material ma ON ma.id=e.material_id WHERE v.id=1;
-- 2. Numerações por modelo
SELECT m.nome,t.numero FROM modelo m JOIN variante v ON v.modelo_id=m.id JOIN tamanho t ON t.id=v.tamanho_id ORDER BY m.id,t.numero;
-- 3. Modelos por coleção
SELECT c.nome,COUNT(m.id) total FROM colecao c LEFT JOIN modelo m ON m.colecao_id=c.id GROUP BY c.id,c.nome;
-- 4. Componentes por variante
SELECT v.id,COUNT(e.id) total FROM variante v LEFT JOIN estrutura e ON e.variante_id=v.id GROUP BY v.id;
-- 5. Consumo por material e unidade
SELECT m.nome,e.unidade,SUM(e.quantidade) total FROM estrutura e JOIN material m ON m.id=e.material_id GROUP BY m.id,m.nome,e.unidade;
-- 6. Variação de consumo
SELECT m.nome,c.nome componente,MIN(e.quantidade) minimo,MAX(e.quantidade) maximo FROM estrutura e JOIN variante v ON v.id=e.variante_id JOIN modelo m ON m.id=v.modelo_id JOIN componente c ON c.id=e.componente_id GROUP BY m.id,m.nome,c.id,c.nome HAVING MIN(e.quantidade)<>MAX(e.quantidade);
-- 7. Variantes sem estrutura
SELECT v.id FROM variante v LEFT JOIN estrutura e ON e.variante_id=v.id WHERE e.id IS NULL;
-- 8. Materiais sem utilização
SELECT m.nome FROM material m LEFT JOIN estrutura e ON e.material_id=m.id WHERE e.id IS NULL;
-- 9. Componentes usados em vários modelos
SELECT c.nome,COUNT(DISTINCT v.modelo_id) total FROM componente c JOIN estrutura e ON e.componente_id=c.id JOIN variante v ON v.id=e.variante_id GROUP BY c.id,c.nome HAVING COUNT(DISTINCT v.modelo_id)>1;
-- 10. Modelos com três tamanhos
SELECT m.nome,COUNT(v.id) total FROM modelo m JOIN variante v ON v.modelo_id=m.id GROUP BY m.id,m.nome HAVING COUNT(v.id)>=3;
-- 11. Ficha comparativa
SELECT t.numero,e.quantidade,e.unidade FROM estrutura e JOIN variante v ON v.id=e.variante_id JOIN tamanho t ON t.id=v.tamanho_id WHERE v.modelo_id=1 AND e.componente_id=3 ORDER BY t.numero;
-- 12. Catálogo
SELECT m.referencia,m.nome,c.nome colecao FROM modelo m JOIN colecao c ON c.id=m.colecao_id ORDER BY m.referencia;