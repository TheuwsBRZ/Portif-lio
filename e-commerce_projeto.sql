use e_commerce;
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
select
us.nome,
us.email,
en.cidade,
en.estado
from endereco en
inner join usuario us on en.FK_usuario = us.id
where estado = 'SP';

select 
      en.estado,
      count(estado) as quantidade_clientes
from usuario us
inner join endereco en 
        on en.FK_usuario = us.id
group by 1
having en.estado = 'SP';

select
ca.data_criacao,
pr.nome,
pr.preco,
pr.estoque,
it.quantidade
from item_carrinho it
inner join carrinho ca on it.FK_carrinho = ca.id
inner join produto pr on it.FK_produto = pr.id
where data_criacao between '2025-01-01' and '2025-10-01' and quantidade >= 2 and estoque between 90 and 120;

select
en.id,
us.nome,
ed.cidade,
ed.estado,
pr.nome as produto,
en.transportadora,
en.status_
from entrega en
inner join item_pedido it 
        on en.FK_item_pedido = it.id
inner join endereco ed 
        on en.FK_endereco = ed.id
inner join produto pr 
        on it.FK_produto = pr.id
inner join usuario us 
        on ed.FK_usuario = us.id
where transportadora = 'FedEx Brasil' 
        and en.status_ = ('entregue')
        
update entrega
set status_ = case
                when status_ = 'nao_entregue' then 'entregue'
                else status_
              end
where transportadora = 'Braspress' 
limit 7

update entrega 
set status_ = 'entregue'
where transportadora = 'FedEx Brasil' and id in(213, 237, 261, 269, 233)
limit 14


create view Avaliacao_cliente as 
select 
      us.nome as Cliente,
      av.nota,
      av.comentario,
      pr.nome as Produto,
      ca.nome as Tipo_Produto,
      it.quantidade as Qnt
from avaliacoes_produto av
inner join usuario us on av.FK_usuario = us.id
inner join item_pedido it on av.FK_item_pedido = it.id
inner join produto pr on it.FK_produto = pr.id
inner join categorias ca on pr.FK_categoria = ca.id

 
select * from Avaliacao_cliente
where Tipo_produto = 'Livros'  and nota between 4 and 5 and Qnt = 2

select 
us.nome,
ca.nome as categoria,
pr.nome as Produto,
it.quantidade,
av.nota,
av.comentario,
    extract(day from p.data_) as dia_da_compra
from item_pedido it
inner join avaliacoes_produto av on av.FK_item_pedido = it.id
inner join produto pr on it.FK_produto = pr.id
inner join pedidos p on it.FK_pedido = p.id
inner join usuario us on av.FK_usuario = us.id
inner join categorias ca on pr.FK_categoria = ca.id
where date_format(data_, '%d/%m') between '03/09' and '14/09';

select data_ 
from pedidos


select 
      nome
from produto
where FK_categoria = (select id from categorias where nome = "Livros")

      
select nome, preco
from produto
where FK_categoria = (select id from categorias where nome = "Livros")
and preco > (select avg(preco) from produto where FK_categoria = (select id from categorias where nome = "Livros"));      
      
      
select distinct u.nome
from usuario u
join carrinho c on FK_usuario = u.id
where c.data_criacao > (select min(data_criacao) from carrinho);    

select 
c.nome as categoria,
count(p.nome) as Qntd
from categorias c
join produto p on FK_categoria = c.id
where status_ = "Disponivel" 
group by 1


select 
p.nome as produto,
p.preco,
c.nome as categoria,
p.Estoque
from produto p
inner join categorias c on p.FK_categoria = c.id
where c.nome = "Eletrônicos" and Estoque between 10 and 40


select 
u.nome,
u.email,
pa.metodo as forma_pagamento,
pa.status_,
pa.data_
from pagamento pa
join pedidos p 
on pa.FK_pedido = p.id
join usuario u 
on p.FK_usuario = u.id
where pa.metodo = "Pix" and pa.status_ = "Pendente" 


select
p.nome,
p.preco,
p.Status_,
m.media_preco
from(
select avg(preco) as media_preco
from produto
) as m
join produto p on p.preco > m.media_preco
where p.status_ = "Disponivel"


select 
us.nome,
pro.preco,
en.rua,
en.cidade,
en.estado,
en.cep,
ent.Transportadora,
ent.codigo_rastreio,
item.quantidade,
pe.status_
from entrega ent
join endereco en on ent.Fk_endereco = en.id
join usuario us on en.FK_usuario = us.id
join  item_pedido item on ent.FK_item_pedido = item.id
join pedidos pe on item.FK_pedido = pe.id
join produto pro on item.FK_produto = pro.id
where preco > (select avg(preco) from produto) 
and estado = 'SP' 
and pe.status_ in ('Entregue', 'Enviado');


select nome, preco, (select max(preco) from produto) preco_maximo
from produto;

select *
from (select nome, preco from produto where preco > 100) as produtos_caros

select * from categorias

select ca.nome as tipo_produto, sum(estoque) as estoque
from produto pro
join categorias ca on pro.FK_categoria = ca.id
group by 1

select tb.nome, tb.total_valor_estoque
from (
        select nome, (preco * estoque) as total_valor_estoque
        from produto
) as tb



      
      

      
select 
us.nome,
us.email,
pr.nome 'produto',
pr.preco,
it.quantidade,
ca.data_criacao
from item_carrinho it 
inner join carrinho ca on it.FK_carrinho = ca.id
inner join produto pr on it.FK_produto = pr.id
inner join usuario us on ca.FK_usuario = us.id
where preco > (select avg(preco) from produto)
order by nome;

 
select tb.nome, tb.calculo_preco
from (
        select nome, sum(preco) as calculo_preco
        from produto
        group by nome
        order by nome
) as tb


select nome, preco 
from produto
order by nome

/*
Mostrando o nome do usuário e o valor total gasto em todos os produtos do carrinho.
*/
      
select tb.nome, sum(tb.total_gasto)
from (
       select u.nome, (pr.preco * it.quantidade) as total_gasto
       from item_pedido it 
       inner join pedidos p on it.FK_pedido = p.id
       inner join usuario u on p.FK_usuario = u.id
       inner join produto pr on it.FK_produto = pr.id 
) as tb    
group by tb.nome
order by tb.nome;


/*
Mostrando o nome do usuário e o preço médio dos produtos que ele colocou no carrinho.
*/

select tb.nome, tb.preco_medio_no_carrinho
from(
      select us.nome, sum(pro.preco * it.quantidade) / sum(it.quantidade) as preco_medio_no_carrinho
      from item_carrinho it
      join carrinho ca on it.FK_carrinho = ca.id
      join produto pro on it.FK_produto = pro.id
      join usuario us on ca.FK_usuario = us.id
) as tb
order by tb.preco_medio_no_carrinho






select tb.nome, tb.total_items
from(
      select us.nome, Sum(it.quantidade) as total_items
      from item_pedido it 
      join pedidos p on it.FK_pedido = p.id
      join usuario us on p.FK_usuario = us.id
      group by us.nome
) as tb



select * 
from(
        select pr.nome as produto, 
        pr.preco
        from produto pr        
) as tb
where tb.preco > (select avg(preco) from produto);

      
  
         

/*
Mostrabdo o nome do usuário e a data da última compra 
usando uma subquery no FROM.
*/
select tb.nome, tb.ultima_compra
from (
    select 
      us.nome,
      max(ca.data_criacao) as ultima_compra
    from carrinho ca
    inner join usuario us on ca.FK_usuario = us.id
    group by us.nome
) as tb;


/*
Montando uma subquery que calcula o total de cada carrinho, 
e depois seleciona os carrinhos acima de R$100.
*/
select tb.nome, tb.total_carrinho
from(
select 
      us.nome,
      sum(pr.preco * it.quantidade) as total_carrinho
      from item_carrinho it
      inner join carrinho ca on it.FK_carrinho = ca.id
      inner join usuario us on ca.FK_usuario = us.id
      inner join produto pr on it.FK_produto = pr.id
      group by us.nome
) as tb
where tb.total_carrinho > 100;


select us.nome, en.estado
from endereco en
inner join usuario us on en.FK_usuario = us.id
where estado = 'SP' and 

/*
Ticket médio (usando média ponderada)
*/

select sum(pr.preco * it.quantidade) / sum(it.quantidade) as Ticket_médio
from item_pedido it
inner join produto pr on it.FK_produto = pr.id


select sum(tb.soma_vendas)
from (
        select format(preco, 2, "pt_BR") as soma_vendas
        from produto
) as tb


select Sum(quantidade)
from item_pedido





















      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      

