/* Projeto 3: Loja online (dados fictícios)
   Receita = quantidade x preço, contando só pedidos com status Entregue */

-- 1. Quais clientes são de SP?
SELECT nome, cidade
FROM clientes
WHERE estado = 'SP'
ORDER BY nome;
-- Resposta: 25 clientes são de SP.

-- 2. Quantos pedidos há em cada status?
SELECT status, COUNT(*) AS total
FROM pedidos
GROUP BY status
ORDER BY total DESC;
-- Resposta: Entregue 258, Cancelado 34 e Devolvido 8.

-- 3. Qual é o preço médio por categoria?
SELECT categoria, ROUND(AVG(preco), 2) AS preco_medio
FROM produtos
GROUP BY categoria
ORDER BY preco_medio DESC;
-- Resposta: Eletrônicos R$ 116,57, Acessórios R$ 114,90, Casa R$ 58,23 e Papelaria R$ 22,40.

-- 4. Qual foi a receita total?
SELECT ROUND(SUM(i.quantidade * pr.preco), 2) AS receita
FROM pedidos pe
JOIN itens i ON i.id_pedido = pe.id_pedido
JOIN produtos pr ON pr.id_produto = i.id_produto
WHERE pe.status = 'Entregue';
-- Resposta: R$ 47.078,10.

-- 5. Qual foi a receita por categoria?
SELECT pr.categoria, ROUND(SUM(i.quantidade * pr.preco), 2) AS receita
FROM pedidos pe
JOIN itens i ON i.id_pedido = pe.id_pedido
JOIN produtos pr ON pr.id_produto = i.id_produto
WHERE pe.status = 'Entregue'
GROUP BY pr.categoria
ORDER BY receita DESC;
-- Resposta: Eletrônicos lidera com R$ 21.642,10. Depois vêm Acessórios (R$ 13.089,00),
-- Casa (R$ 9.947,50) e Papelaria (R$ 2.399,50).

-- 6. Quem são os 5 clientes que mais gastaram?
SELECT cl.nome, ROUND(SUM(i.quantidade * pr.preco), 2) AS gasto
FROM pedidos pe
JOIN itens i ON i.id_pedido = pe.id_pedido
JOIN produtos pr ON pr.id_produto = i.id_produto
JOIN clientes cl ON cl.id_cliente = pe.id_cliente
WHERE pe.status = 'Entregue'
GROUP BY cl.id_cliente
ORDER BY gasto DESC
LIMIT 5;
-- Resposta: Isabela Esteves (R$ 2.781,40), Fábio Esteves (R$ 2.432,50), Isabela Costa (R$ 2.362,30),
-- Ana Freitas (R$ 2.182,70) e João Barros (R$ 1.878,10).

-- 7. Quais clientes nunca fizeram um pedido?
SELECT cl.nome
FROM clientes cl
LEFT JOIN pedidos pe ON pe.id_cliente = cl.id_cliente
WHERE pe.id_pedido IS NULL
ORDER BY cl.nome;
-- Resposta: 11 clientes.

-- 8. Qual mês teve a maior receita?
SELECT strftime('%m', pe.data) AS mes, ROUND(SUM(i.quantidade * pr.preco), 2) AS receita
FROM pedidos pe
JOIN itens i ON i.id_pedido = pe.id_pedido
JOIN produtos pr ON pr.id_produto = i.id_produto
WHERE pe.status = 'Entregue'
GROUP BY mes
ORDER BY receita DESC;
-- Resposta: Janeiro, com R$ 5.383,90.

-- Extra: quais produtos custam mais de R$ 100?
SELECT produto, preco
FROM produtos
WHERE preco > 100
ORDER BY preco DESC;
-- Resposta: Mochila R$ 159,90, Fone Bluetooth R$ 149,90 e Teclado R$ 119,90.

/* Recomendações

   1. Como 11 dos 60 clientes cadastrados nunca fizeram um pedido, sugiro enviar a eles um cupom
      de primeira compra, para tentar transformar cadastro em venda.
   2. Como 14% dos pedidos foram cancelados ou devolvidos, o equivalente a R$ 6.421 em produtos,
      sugiro registrar o motivo de cada caso, para descobrir o que precisa ser corrigido.
   3. Como os 5 maiores clientes representam 25% da receita, sugiro criar um benefício exclusivo
      para eles, para reduzir o risco de perder essas vendas. */
