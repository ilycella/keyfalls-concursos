USE keyfalls_concursos;
SET SQL_SAFE_UPDATES = 0;

UPDATE respostas_candidato rc
JOIN questoes q ON rc.questao_id = q.id
SET rc.acertou = IF(q.anulada = TRUE OR rc.resposta_marcada = q.gabarito_oficial, TRUE, FALSE);

INSERT INTO notas_prova (inscricao_id, prova_id, qtd_acertos, qtd_erros, percentual_acertos, nota_ponderada, atingiu_minimo)
SELECT * FROM (
    SELECT 
        rc.inscricao_id,
        q.prova_id,
        SUM(IF(rc.acertou = TRUE, 1, 0)) AS qtd_acertos,
        SUM(IF(rc.acertou = FALSE, 1, 0)) AS qtd_erros,
        (SUM(IF(rc.acertou = TRUE, 1, 0)) / COUNT(q.id)) * 100 AS percentual_acertos,
        SUM(IF(rc.acertou = TRUE, 1, 0)) * p.peso AS nota_ponderada,
        IF(((SUM(IF(rc.acertou = TRUE, 1, 0)) / COUNT(q.id)) * 100) >= p.percentual_minimo, TRUE, FALSE) AS atingiu_minimo
    FROM respostas_candidato rc
    JOIN questoes q ON rc.questao_id = q.id
    JOIN provas p ON q.prova_id = p.id
    GROUP BY rc.inscricao_id, q.prova_id, p.peso, p.percentual_minimo
) AS novos
ON DUPLICATE KEY UPDATE
    qtd_acertos = novos.qtd_acertos,
    qtd_erros = novos.qtd_erros,
    percentual_acertos = novos.percentual_acertos,
    nota_ponderada = novos.nota_ponderada,
    atingiu_minimo = novos.atingiu_minimo;

UPDATE inscricoes i
JOIN (
    SELECT 
        np.inscricao_id,
        SUM(np.nota_ponderada) AS total_pontos,
        (SUM(np.qtd_acertos) / SUM(np.qtd_acertos + np.qtd_erros)) * 100 AS perc_geral,
        MIN(np.atingiu_minimo) AS passou_todas
    FROM notas_prova np
    GROUP BY np.inscricao_id
) calc ON i.id = calc.inscricao_id
SET 
    i.nota_final = calc.total_pontos,
    i.percentual_total = calc.perc_geral,
    i.classificado = IF(calc.passou_todas = 1 AND calc.perc_geral >= 60.00, TRUE, FALSE);

SELECT 
    i.numero_inscricao AS Inscricao,
    c.nome AS Candidato,
    cg.nome AS Cargo,
    i.nota_final AS Nota_Final,
    CONCAT(i.percentual_total, '%') AS Aproveitamento
FROM inscricoes i
JOIN candidatos c ON i.candidato_id = c.id
JOIN cargos cg ON i.cargo_id = cg.id
WHERE i.classificado = TRUE
ORDER BY i.nota_final DESC;