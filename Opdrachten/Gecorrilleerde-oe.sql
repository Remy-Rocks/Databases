use Library

-- Niet-gecorreleerde subqueries
select *
from Customers
where customerId not in (select customerId
                         from Lendings)

-- Gecorreleerde subqueries

-- Geef van alle klanten hun naamgenott op in andere plaats.

select *
from Customers C1
where C1.lastname in(
    select lastname
    from Customers C2
    where C1.lastname = C2.lastname
    and C1.residence != C2.residence
    )


-- Geef de meest recent uitgegeven boeken per category
select *
from Books B1
join Categories C on C.categoryId = B1.categoryId
where yearPublication = (select max(yearPublication)
                                from Books B2
                                where B1.categoryId = B2.categoryId)

select *
from Books
order by categoryId,yearPublication desc

-- update Books
-- set yearPublication = 2025
-- where bookId = 25

-- Geef de gegevens van de boeken en hoeveel keer ze zij uitgeleend

select *, (select count(*)
           from Lendings L
           where L.bookId = B.bookId) numberOfBooks
from Books B


-- Geef de boeken die het meest zijn uitgeleend

select top 1 *, (select count(*)
                 from Lendings L
                 where L.bookId = B.bookId) numberOfBooks
from Books B
order by numberOfBooks desc

-- Geef een alfabetische lijst van klanten die nooit een boek hebben uitgeleend

select *
from Customers C
where not exists(select *
                 from Lendings L
                 where C.customerId = L.customerId)
order by lastname

-- Geef de auteurs van wie een boek in de database zit
select *
from Authors A
where EXISTS(select *
             from Books B
             where B.authorId = A.authorId)

select distinct A.*
from Authors A
join Books B on B.authorId = A.authorId


-- Geef de auteurs van wie een boek niet in de database zit
select *
from Authors A
where not EXISTS(select *
             from Books B
             where B.authorId = A.authorId)

select *
from Authors A
left join Books B on B.authorId = A.authorId
where bookId is null

