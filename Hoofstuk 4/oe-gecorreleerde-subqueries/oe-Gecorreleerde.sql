use Firm
-- 1. Geef van alle vestigingen alle gegevens samen met het aantal werknemers uit die
-- vestiging. Zorg dat de lijst gesorteerd wordt volgens dalend aantal werknemers. Indien
-- er vestigingen zijn met hetzelfde aantal werknemers, sorteer deze alfabetisch op plaats
-- (location).
select *, (select count(*)
           from Employees E
           where E.branchName = B.branchName) numberOfEmployees
from Branches B
order by numberOfEmployees desc,location
    
    
    
    
    
    
    
-- 2. Geef de gegevens van de werknemers die kunnen vervangen worden door een
-- werknemer met een andere functie. Sorteer volgens werknemersnummer.
-- 3. Geef een alfabetische lijst van de werknemers die binnen hun vestiging het minst
-- verdienen.
-- 4. Geef een lijst van de werknemers die binnen hun functie het meest verdienen. Sorteer
-- op functie.
-- 5. Geef een alfabetische lijst van de werknemers die door één werknemer kunnen
-- vervangen worden.
-- 6. Geef de werknemers die meer verdienen dan de Directeur van hun vestiging.
use MyBooks
-- 8. Geef alle gegevens van alle auteurs, samen met het aantal boeken dat ze geschreven
-- hebben. Sorteer volgens dalend aantal boeken en vervolgens op naam van auteur.
select *, (select count(*)
           from BooksAuthors BA
           where BA.authorId = A.authorId) numberOfBooks

from Authors A
where (select count(*)
       from BooksAuthors BA
       where BA.authorId = A.authorId) < 2
order by numberOfBooks desc, lastname, firstname


-- Select Into
-- Maakt een nieuwe tabel aan
-- Let op: constraints worden niet meegenomen


-- Maak een nieuwe tabel, met bookid ,auteurnaam,titel en uitgiftejaar van alle boeken
use Library

select bookId,lastname,firstname,title,yearPublication
into books2
from Books B
join Authors A on B.authorId = A.authorId