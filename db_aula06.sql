--Criação de tabelas
create table cursos
(
	id_cur		serial primary key,
	nome_cur	varchar(100) not null,
	duracao_cur int
);
create table alunos
(
	rgm_alu		numeric(11) primary key,
	nome_alu	varchar(100),
	id_cur		int references cursos(id_cur)
);
--inserção de tabelas
insert into cursos (nome_cur, duracao_cur) values ('TADS',4),('CCP',8);
insert into alunos (rgm_alu,nome_alu, id_cur) values
										(1111100000, 'Pedro Paulo',1),
										(1111111111, 'Ana Paula', 2),
										(1111100100, 'Jessé',1);


--selecionar os dados
--SELECIONE TODOS OS NOMES DOS CURSOS CADASTRADOS EM ORDEM DECRESCENTE
select nome_cur as curso
from cursos
order by nome_cur desc;
--SELECIONE O CODIGO DO CURSO CHAMADO CCP
select id_cur
from cursos
where nome_cur = 'ccp' or nome_cur = 'CCP';
--OUTRA FORMA
select id_cur
from cursos
where nome_cur in ('ccp','CCP');
--SELECIONE TODOS OS CURSO QUE ESTÃO COM DURAÇÃO ENTRE 2 E 4
select * from cursos where duracao_cur >= 2 and duracao_cur <= 4;
--OUTRA FORMA
select * from cursos where duracao_cur between 2 and 4;
--SELECIONE O NOME DOS ALUNOS QUE CURSAM TADS EM ORDEM CRESCENTE
select nome_alu
from alunos
where id_cur = 1
order by nome_alu asc;
-- OUTRA FORMA
select nome_alu
from alunos, cursos
where cursos.id_cur = alunos.id_cur and nome_cur = 'TADS'
order by nome_alu asc;
--INTEGRIDADE REFERENCIAL E QUANDO VERIFICAMOS SE A PRIMARY KEY = FOREIGN KEY
--SELECIONE O NOME DO ALUNO QUE TEM A LETRA E NO FINAL DO NOME
select nome_alu from alunos where nome_alu ilike '%É';
--SELECIONE O NOME DO ALUNO QUE TEM PAULO OU PAULA NO NOME
select nome_alu, rgm_alu
from alunos
where nome_alu ilike '%PAUL_%'
-- SELECIONE O NOME DOS ALUNOS QUE POSSUI A LETRA A NO INICIO DO NOME
select nome_alu
from alunos
where nome_alu ilike 'a%';
--SELECIONE O NOME DO CURSO QUE POSSUI A ALUNA CHAMADA 'ANA PAULA'
select nome_cur
from cursos, alunos
where nome_alu = 'Ana Paula' and cursos.id_cur = alunos.id_cur;

--SELECIONE O NOME DOS ALUNOS QUE POSSUI A LETRA A NO FINAL



















