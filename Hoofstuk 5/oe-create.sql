USE Library

GO
-- Maken van een view

CREATE VIEW vPublishersBooksAuthors
AS
SELECT P.publisherId, publisher, bookId, title, lastname, firstname
FROM Publishers P
         LEFT JOIN Books B ON P.publisherId = B.publisherId
         LEFT JOIN Authors A ON A.authorId = B.authorId

GO

SELECT *
FROM vPublishersBooksAuthors

-- View wijzigen
    ALTER VIEW vPublishersBooksAuthors
as SELECT P.publisherId, publisher, bookId, title, lastname, firstname
   FROM Publishers P
            LEFT JOIN Books B ON P.publisherId = B.publisherId
            LEFT JOIN Authors A ON A.authorId = B.authorId

-- Zorgt dat bestaande view wordt overschreven
CREATE OR ALTER VIEW vNumberOfBookPerPublisher
as
select P.publisherId,count(bookId) numberOfBooks
from Publishers P
left join Books B on P.publisherId = B.publisherId
group by P.publisherId


-- Een view bevragen
select *
from vPublishersBooksAuthors
order by publisher

-- Welke uitgever heeft het grootste aantal boeken uitgegeven

select top 1 with ties *
from vNumberOfBookPerPublisher vNB
join Publishers P on vNB.publisherId = P.publisherId
order by numberOfBooks desc


-- Een view verwijderen
drop view vNumberOfBookPerPublisher
drop view if exists vNumberOfBookPerPublisher2

-- Wijzigen
update vPublishersBooksAuthors
set title = 'MSSQL Fundamentals'
where bookId = 10

select *
from books
where bookId = 10

-- View met books tussen 80 en 90

create or alter view vBooks8090
as
select * 
from Books
where yearPublication between 1980 and 1990
with check option

select *
from vBooks8090

update vBooks8090
set yearPublication = 1989
where bookId = 4

create view vBooks
as
select title,yearPublication
from Books

select *
from vBooks

-- Verwijder boek met titel 'Kaas'
delete from vBooks
where title = 'Kaas'

create or alter view vPublishers
as
select *
from Publishers

select *
from vPublishers

insert into vPublishers(publisherId, publisher)
values (88,'Prometheus')