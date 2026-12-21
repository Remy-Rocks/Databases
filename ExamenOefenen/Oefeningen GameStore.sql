use GameStore
-- Oefening 1 – Klanten en aankopen (5/10)
-- Geef de voornaam en achternaam van iedere klant samen
-- met het aantal bestellingen dat die klant geplaatst heeft.
-- Toon ook klanten zonder bestellingen.

select C.lastname,C.firstname,count(O.orderId) as Amount
from Customers C
left join Orders O 
    on C.customerId = O.customerId
group by C.lastname,C.firstname
order by Amount, C.lastname,C.firstname