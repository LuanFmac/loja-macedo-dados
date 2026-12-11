-- Faturamento líquido por mês (só pedidos entregues)
SELECT to_char(p.data_pedido, 'YYYY-MM') AS mes,
       round(sum(i.qtd * i.preco_unit * (1 - coalesce(i.desconto, 0))), 2) AS faturamento
FROM pedidos p
JOIN itens_pedido i ON i.id_pedido = p.id_pedido
WHERE p.status = 'entregue'
GROUP BY 1
ORDER BY 1;
