-- Geef de titel van de boeken weer die uitgeleend werden uit de category fictie en wetenschappelijk in 2023

select title
from Books as B
join Lendings L on B.bookId = L.bookId
join Categories as C on B.categoryId = C.categoryId
where (category = 'fictie' or category = 'wetenschappelijk') and year(lendingDate) = 2013

select title
from Books as B
         join Lendings as L on B.bookId = L.bookId
         join Categories as C on B.categoryId = C.categoryId
where category in( 'fictie','wetenschappelijk') and year(lendingDate) = 2013

-- Geef de gegevens van de klanten die een boek ontleenden van de auteur Breemeersh

select C.*
from Customers as C
join Lendings as L on C.customerId = L.customerId
join Books as B on L.bookId = B.bookId
join Authors as A on A.authorId = B.authorId
where A.lastname = 'breemeersch'

-- JOIN op dezelfde tabel
-- Geef de klanten met een naamgenoot (dezelfde familienaam)
select *
from Customers as C1
join Customers as C2 on C1.lastname = C2.lastname
and C1.customerId != C2.customerId

-- Outer join

-- Geef alle klantgegevens en hun uitleengegevens
SELECT *
FROM Customers C
    LEFT JOIN Lendings L ON C.customerId = L.customerId

SELECT DISTINCT C.customerId
FROM Customers C
LEFT JOIN Lendings L ON C.customerId = L.customerId

-- Geef per klant hoeveel boeken er werden uitgeleend 
SELECT C.customerId, lastname, firstname, COUNT (bookId) as Lendings
FROM Customers C
LEFT JOIN Lendings L ON C.customerId = L.customerId
GROUP BY C.customerId, lastname, firstname

-- Geef alle uitgevers en hun boeken, als de uitgever geen boek heeft in de bibliotheek moet deze ook weergegeven worden.

select *
from Publishers as P
left join Books as B on B.publisherId = P.publisherId

select *
from Books as B
right join Publishers P on B.publisherId = P.publisherId

-- Geef alle publishers weer,
-- alsook het aantal boeken in de bibliotheek

select publisher, count(bookId)
from Books as B
right join Publishers as P on B.publisherId = P.publisherId
group by publisher