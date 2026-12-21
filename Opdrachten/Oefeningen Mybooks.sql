use MyBooks

/*Toon de boeken die duurder zijn dan de gemiddelde boekprijs.*/

select *
from Books
where price > (select avg(price)
               from Books)


/*Toon de titels van boeken geschreven door de auteur met de naam 'Jane Austen'. Gebruik een subquery om de
author_id te vinden.*/

select title
from Books
where bookId in
      (select authorId
       from BooksAuthors
       where authorId =
             (select authorId
              from Authors
              where firstname = 'Jane' and lastname = 'Austen'))




/*geef de titels van alle boeken die bij meer dan één auteur horen, gesorteerd op titel alfabetisch*/

select title
from Books
where bookId in (select bookId
                 from BooksAuthors
                 group by bookId
                 having count(*) > 1)
order by title

/*geef de volledige namen van auteurs die helemaal geen boek in de databank hebben*/

-- ik wil alle namen van de auteurs dus de voornaam en achternaam die geen boek hebben in de databank

select *
from Authors
where not exists(select 1
                 from BooksAuthors
                 where BooksAuthors.authorId = Authors.authorId)

select *
from Authors as A
left join BooksAuthors BA on A.authorId = BA.authorId