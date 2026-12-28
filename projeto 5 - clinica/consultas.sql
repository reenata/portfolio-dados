--Quantas consultas foram de manhã?
SELECT COUNT(*) AS manha
FROM consultas
WHERE periodo = 'Manhã';

--Quais bairros com mais de 30 pacientes?
SELECT bairro, COUNT(*) AS total
FROM pacientes
GROUP BY bairro
HAVING COUNT(*) > 30;

--1. Quantas consultas há em cada status?
SELECT status, COUNT (*) AS total
FROM consultas
GROUP BY status
ORDER BY total DESC;

--2. Qual é a taxa de falta da clínica?
SELECT ROUND(100.0 * SUM(CASE WHEN status = 'Falta' THEN 1 ELSE 0 END) / COUNT(*), 1) AS taxa_falta
FROM consultas
WHERE status <> 'Cancelada';

--3. Qual é a taxa de falta com e sem lembrete?
SELECT lembrete, ROUND(100.0 * SUM(CASE WHEN status = 'Falta' THEN 1 ELSE 0 END) / COUNT(*), 1) AS taxa_falta
FROM consultas
WHERE status <> 'Cancelada'
GROUP BY lembrete;

--4. Quanto a clínica deixou de receber com as faltas?
SELECT sum(m.valor_consulta) as receita_perdida
FROM consultas co
JOIN medicos m ON m.id_medico = co.id_medico
WHERE co.status = 'Falta';

--5. Qual especialidade perdeu mais dinheiro?
SELECT m.especialidade, sum(m.valor_consulta) as receita_perdida
FROM consultas co
JOIN medicos m ON m.id_medico = co.id_medico
WHERE co.status = 'Falta'
GROUP BY m.especialidade
ORDER BY receita_perdida DESC;

--6. Quais pacientes faltaram 5 vezes ou mais?
SELECT p.nome, count(*) As faltas
FROM consultas co
JOIN pacientes p ON p.id_paciente = co.id_paciente
WHERE co.status = 'Falta'
GROUP BY p.id_paciente, p.nome
HAVING count(*) >= 5
ORDER BY faltas DESC;

CREATE VIEW fato_consultas AS
SELECT id_consulta, id_paciente, id_medico, data_consulta, periodo, lembrete, status,
       CAST(julianday(data_consulta) - julianday(data_marcacao) AS INTEGER) AS dias_espera,
       CASE
         WHEN julianday(data_consulta) - julianday(data_marcacao) <= 7 THEN '1. Até 7 dias'
         WHEN julianday(data_consulta) - julianday(data_marcacao) <= 21 THEN '2. De 8 a 21 dias'
         ELSE '3. Mais de 21 dias'
       END AS faixa_espera
FROM consultas;
