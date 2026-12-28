# Renata Soares Ferreira | Análise de Dados

Projetos de estudo feitos com dados fictícios. Estão na ordem em que foram feitos e mantive as primeiras versões, para mostrar a minha evolução.

**Ferramentas:** Excel, SQL e Power BI (DAX)

**Contato:** [LinkedIn](https://www.linkedin.com/in/renata-soares-ferreira/)

| Projeto | Ferramenta | Principal descoberta |
| --- | --- | --- |
| 1. Cafeteria Pingado Legal | Excel | Sábado é o dia que mais fatura, e segunda é o mais fraco |
| 2. Academia Peso Pesado | Excel | 61% dos alunos de baixa frequência cancelaram |
| 3. Loja online | SQL | 14% dos pedidos foram cancelados ou devolvidos |
| 4. Rede de lojas | Excel e Power BI | A rede atingiu 99,4% da meta, e a loja Norte foi o que mais pesou |
| 5. Clínica Bem Cuidar | SQL e Power BI | Sem lembrete e com mais de 21 dias de espera, 34,8% das consultas têm falta |

# 1. Cafeteria Pingado Legal: análise de vendas

![Dashboard da cafeteria](projeto%201%20-%20cafeteria/cafeteria.png)

## Objetivo

Descobrir quais produtos e dias da semana trazem mais receita e sugerir uma ação para a empresa.

## O que fiz

1. Removi 18 registros repetidos: de 559 linhas para 541 vendas.
2. Padronizei os nomes dos produtos com ARRUMAR e PRI.MAIÚSCULA.
3. Calculei a receita e analisei com tabelas dinâmicas.
4. Apresentei o resultado em um dashboard.

## Resultados

- **Receita:** R$ 7.958,00 em 3 meses, com média de R$ 14,71 por venda.
- **Produto que mais fatura:** cappuccino (R$ 1.551).
- **Dia mais forte:** sábado (R$ 2.188).
- **Dia mais fraco:** segunda-feira (R$ 851).

## Recomendação

Como segunda-feira é o dia de menor faturamento, testar nesse dia um combo de brownie com suco de laranja, os dois produtos menos vendidos, por R$ 20 (R$ 23 separados).

[Baixar a planilha](projeto%201%20-%20cafeteria/projeto1_cafeteria.xlsx)

# 2. Academia Peso Pesado: análise de cancelamentos

![Dashboard da academia](projeto%202%20academia/academia.png)

## Objetivo

Descobrir qual perfil de aluno cancela mais e sugerir uma ação para reduzir essas saídas.

## O que fiz

1. Usei PROCV para trazer o preço de cada plano.
2. Usei a função SE para separar os 400 alunos por frequência.
3. Calculei as taxas de cancelamento com tabelas dinâmicas.
4. Apresentei o resultado em um dashboard.

## Resultados

- **Taxa geral:** 27,3% (109 de 400 alunos cancelaram).
- **Perda mensal:** R$ 12.739,10 em mensalidades.
- **Principal descoberta:** quem treina menos cancela mais.

| Frequência | Visitas por mês | Taxa de cancelamento |
| --- | --- | --- |
| Baixa | Até 4 | 61,3% |
| Média | 5 a 8 | 30,1% |
| Alta | 9 ou mais | 13,4% |

Os dados mostram uma associação entre baixa frequência e cancelamento, mas não provam que uma coisa causa a outra.

## Recomendação

Entrar em contato com os alunos que vão até 4 vezes por mês e convidá-los para eventos e benefícios exclusivos, para incentivar a volta aos treinos.

[Baixar a planilha](projeto%202%20academia/projeto2_academia.xlsx)

# 3. Loja online: análise de vendas com SQL

## Objetivo

Entender a receita, os produtos e o comportamento dos clientes de uma loja online em 2025.

## O que fiz

1. Consultei um banco com quatro tabelas: clientes, produtos, pedidos e itens.
2. Escrevi 8 consultas com filtros, agrupamentos e junção de tabelas (JOIN e LEFT JOIN).
3. Registrei a resposta de cada pergunta junto do código.

## Resultados

- **Receita dos pedidos entregues:** R$ 47.078,10.
- **Categoria que mais fatura:** Eletrônicos, com 46% da receita.
- **Pedidos cancelados ou devolvidos:** 42 de 300 (14%).
- **Clientes que nunca compraram:** 11 de 60.

## Recomendações

1. Registrar o motivo de cada cancelamento e devolução, para descobrir o que precisa ser corrigido.
2. Enviar um cupom de primeira compra aos clientes que nunca fizeram um pedido.
3. Criar um benefício exclusivo para os 5 maiores clientes, que representam 25% da receita.

[Ver as consultas](projeto%203%20-%20Loja%20online/consultas.sql) | [Baixar o banco de dados](projeto%203%20-%20Loja%20online/projeto3_loja.db)

# 4. Rede de lojas: dashboard de metas

![Dashboard em Power BI](Projeto%204%20-%20rede%20de%20lojas/dashboard_powerbi.png)

## Objetivo

Mostrar em uma única tela quais das cinco lojas bateram a meta de 2025.

## O que fiz

1. Somei o faturamento e a meta de cada loja com SOMASES, no Excel.
2. Calculei o atingimento da rede com os totais, e não com a média das lojas.
3. Refiz o dashboard no Power BI, com relacionamento entre tabelas, medidas em DAX e cores automáticas de acordo com a meta.
4. Testei o filtro por loja e corrigi um erro: ele mudava as vendas, mas não a meta.

## Resultados

- **Rede:** 99,4% da meta (R$ 2.943.214 de R$ 2.960.000).
- **Bateram a meta:** Shopping (105,0%) e Sul (102,8%).
- **Maior ponto de atenção:** Norte, com 86,3% e abaixo da meta nos 12 meses.
- **Mês mais forte:** dezembro, com R$ 362 mil.
- **Categoria principal:** Roupas, com 45% do faturamento.

## Recomendação

Comparar a loja Norte com as demais (movimento, equipe e estoque) e revisar se a meta está adequada, antes de definir as próximas metas.

## Versão em Excel

![Dashboard em Excel](Projeto%204%20-%20rede%20de%20lojas/dashboard.png)

[Baixar o arquivo do Power BI](Projeto%204%20-%20rede%20de%20lojas/rede%20de%20lojas.pbix) | [Baixar a planilha](Projeto%204%20-%20rede%20de%20lojas/projeto4_rede_lojas.xlsx)

# 5. Clínica Bem Cuidar: faltas em consultas

A clínica e os pacientes são fictícios.

![Dashboard da clínica](projeto%205%20-%20clinica/dashboard.png)

## Objetivo

Descobrir quanto a clínica perde com faltas, em que tipo de consulta elas mais acontecem e o que fazer primeiro.

## O que fiz

1. Analisei 1.500 consultas em SQL, com JOIN, CASE WHEN e HAVING.
2. Criei uma view que calcula os dias de espera entre a marcação e a consulta.
3. Levei as tabelas para o Power BI e montei um modelo estrela, com calendário e relacionamentos.
4. Criei medidas em DAX com CALCULATE, SUMX e RELATED.
5. Conferi os números do Power BI com os do SQL e corrigi um erro: consultas canceladas estavam entrando na taxa.

## Resultados

- **Receita perdida:** R$ 51.600 em 2025.
- **Taxa de falta:** 18,7% (262 de 1.400 consultas, sem contar as canceladas).
- **Lembrete:** 26,8% de faltas sem lembrete, contra 12,8% com lembrete.

| Lembrete | Até 7 dias | De 8 a 21 dias | Mais de 21 dias |
| --- | --- | --- | --- |
| Não | 21,8% | 26,7% | 34,8% |
| Sim | 6,1% | 12,3% | 25,8% |

Os dados mostram uma associação entre lembrete e menos faltas, mas não provam que uma coisa causa a outra.

## Recomendação

Enviar lembrete primeiro às consultas marcadas há mais de 21 dias e comparar os resultados por dois meses, para confirmar se as faltas diminuem antes de ampliar.

[Ver as consultas](projeto%205%20-%20clinica/consultas.sql) | [Baixar o arquivo do Power BI](projeto%205%20-%20clinica/Clinica.pbix)
