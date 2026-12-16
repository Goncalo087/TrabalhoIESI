USE forma;
DELIMITER $$
CREATE PROCEDURE ficha(IN p_variante INT)
BEGIN
 SELECT c.nome, m.nome AS material,e.quantidade,e.unidade FROM estrutura e JOIN componente c ON c.id=e.componente_id JOIN material m ON m.id=e.material_id WHERE e.variante_id=p_variante;
END$$
CREATE PROCEDURE adicionar_variante(IN p_id INT,IN p_modelo INT,IN p_tamanho INT)
BEGIN
 INSERT INTO variante VALUES(p_id,p_modelo,p_tamanho);
END$$
CREATE PROCEDURE alterar_quantidade(IN p_id INT,IN p_quantidade DECIMAL(8,3))
BEGIN
 IF p_quantidade IS NULL OR p_quantidade<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Quantidade inválida'; END IF;
 IF NOT EXISTS(SELECT 1 FROM estrutura WHERE id=p_id) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Linha inexistente'; END IF;
 UPDATE estrutura SET quantidade=p_quantidade WHERE id=p_id;
END$$
DELIMITER ;
