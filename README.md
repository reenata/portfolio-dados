# Portfolio de Análise de dados
# Renata Soares Ferreira | Análise de Dados

Projetos de estudo feitos com dados fictícios.

**Ferramentas:** Excel, SQL e Power BI

# 1. Cafeteria Pingado Legal: Vendas de uma cafeteria

Sábado é o dia que mais fatura (R$ 2.188), e segunda é o mais fraco (R$ 851). Sugeri testar promoções e combos nos dias de baixa procura.

![Dashboard da cafeteria](projeto%201%20-%20cafeteria/cafeteria.png)


Projeto de estudo com dados fictícios, feito no Excel.

## Problema

A dona da cafeteria queria saber o que vende mais e em quais dias.

## Etapas

1. Removi 18 registros repetidos: de 559 linhas para 541 vendas.
2. Padronizei os nomes dos produtos com ARRUMAR e PRI.MAIÚSCULA.
3. Calculei a receita e analisei com tabelas dinâmicas.

## Resultados

- Receita de R$ 7.958,00 em 3 meses, com média de R$ 14,71 por venda.
- Cappuccino é o produto que mais fatura (R$ 1.551).
- Sábado é o dia mais forte (R$ 2.188), e segunda, o mais fraco (R$ 851).

## Recomendação

Em dias que tem baixa procura a empresa possa fazer promoções de produtos ou opção de combos (ex: na compra de 3 pague 2 em opções como pão de queijo ou coxinha; um brownie com suco de laranja por R$ XX,xx visto que ambos tem baixa procura.)

[Baixar a planilha](projeto%201%20-%20cafeteria/projeto1_cafeteria.xlsx)



# 2. Academia Peso Pesado:  Academia Peso Pesado: análise de cancelamentos

61% dos alunos com até 4 visitas por mês cancelaram, contra 13% dos que vão 9 vezes ou mais. Projeto de estudo com dados fictícios, feito no Excel, sugeri entrar em contato com os alunos de baixa frequência.

![Dashboard da academia](projeto%202%20academia/academia.png)

Projeto de estudo com dados fictícios, feito no Excel.

## Objetivo

Descobrir qual perfil de aluno cancela mais e sugerir uma ação para reduzir essas saídas.

## O que fiz:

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

## Arquivo

[Baixar a planilha](projeto%202%20academia/projeto2_academia.xlsx)
