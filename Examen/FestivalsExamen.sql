Use Festival

select A.artistName,A.country, A.formedYear
from Artists A
where A.formedYear is not null
group by A.artistName, A.country, A.formedYear

-- Geef een alfabetische lijst van alle landen waaruit de artiesten afkomstig zijn.
-- Elk land mag maar 1 keer voorkomen.
select distinct A.country
from Artists A

-- Geef de optredens weer waarvoor de fee (nog) niet ingevuld is
-- of die langer dan 100 minuten duurden.
select *
from Performances P
where P.fee is null and P.durationMinutes > 100

-- Geef de 3 optredens met de grootste fee.
-- Als er meerdere optredens dezelfde fee hebben moeten deze ook worden getoond.

select top 3 with ties *
from Performances P
where P.fee is not null
order by P.fee desc

-- Geef de optredens die tussen 50 en 60 minuten duurden
-- (grenzen inbegrepen) én waarvoor meer dan 2000 Euro fee werd betaald.
-- Sorteer aflopend op fee.

select *
from Performances P
where (P.durationMinutes between 50 and 60) 
    and P.fee > 2000
order by P.fee desc

-- Geef de bezoekers met een samengestelde familienaam
-- die begint met 'De ' of 'Van ' (let op de spatie).
-- Sorteer oplopend op familienaam.
select *
from Visitors V
where V.lastname like 'De %' or V.lastname like 'Van %'
order by V.lastname

-- Geef van elke bezoeker de naam en de leeftijd in jaren vandaag.
-- Sorteer van jong naar oud. Bij de berekening hoef je geen rekening
-- te houden met maand of dag.
select V.lastname, year(getdate()) - year(V.birthDate) as age 
from  Visitors V
order by age

-- Geef in 1 rij : Het totaal aantal optredens, x
-- het aantal optredens waarvan de fee gekend is, x
-- de totale fee, de gemiddelde fee en de hoogste fee.
select count(P.performanceId) as AmountPerformed,
       sum(P.fee) as TotalFee,
       avg(P.fee) as Avarage,
       max(P.fee) as HighestFee
from Performances P
where P.fee is not null

-- Maak voor elke artiest met gekend oprichtingsjaar een code : 
-- De eerste 3 letters van de naam in hoofdletters,
-- een koppelteken en het oprichtingsjaar.
-- (vb. NEO-2017). Sorteer de lijst op code.
-- Zorg ervoor dat spaties uit de naam (van de groep) worden weggenomen.
-- (Bv. De Frietrebellen => DEF-2015)
select *,  trim(upper(left(replace(A.artistName, ' ', ''),3))) + '-' + convert(char,A.formedYear) as code
from Artists A
where A.formedYear is not null
order by code

-- Geef het aantal verschillende artiesten
-- die al op het festival gespeeld hebben.
select distinct count(A.formedYear) as DifferentArtistPlayed
from Artists A
where A.formedYear is not null


-- Geef per festivaljaar het aantal verkochte tickets,
-- de totale opbrengst en de gemiddelde ticketprijs.
-- Sorteer aflopend op jaar.
select distinct E.festivalYear, count(T.price) as totalSoldTickets,sum(T.price) as totalRevenue,avg(T.price) as AvarageTicketPrice
from Editions E
join Tickets T on E.festivalYear = T.festivalYear
group by E.festivalYear
order by E.festivalYear desc

-- Geef per tickettype het aantal verkochte tickets, de hoogste en de laagste prijs.
-- Toon enkel de tickettypes waarvan er meer dan 5 tickets werden verkocht.
select distinct T.ticketType, count(T.price) as TotalSoldTickets,max(T.price) as HighestPrice,min(T.price) as LowestPrice
from Tickets T
group by T.ticketType
having count(T.price) > 5
order by T.ticketType

-- Ruben Claeys koopt elk jaar een VIP-ticket.
-- Geef per editie het jaar, het thema en de starttijd en de naam van de artisten die hij op Main Stage kon zien.
-- Sorteer chronologisch.
select distinct E.festivalYear,E.theme,P.startTime,A.artistName,S.stageName
from Visitors V
join Tickets T on V.visitorId = T.visitorId
join Editions E on T.festivalYear = E.festivalYear
join Performances P on E.festivalYear = P.festivalYear
join Artists A on P.artistId = A.artistId
join Stages S on P.stageId = S.stageId
where V.firstname = 'Ruben' and S.stageName = 'Main Stage'
order by E.festivalYear

-- Geef van alle artiesten het artistid,
-- de naam, het aantal optredens en de totale fee.
-- Ook artisten die nooit optraden,
-- moeten in de lijst staan. Sorteer aflopend op de totale fee.
select A.artistId,A.artistName, count(A.formedYear) as AmountPerformed,sum(P.fee) as TotalFee
from Artists A
join Performances P on A.artistId = P.artistId
group by A.artistId, A.artistName
order by TotalFee desc

-- Geef een overzicht van de bezoekers die nog geen ticket kochten.
select *
from Visitors V
where V.email is null

-- SELECT (top, With Ties) -> FROM → JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY



-- TESTING
select distinct E.festivalYear,E.theme,P.startTime,A.artistName,S.stageName
from Visitors V
join Tickets T on V.visitorId = T.visitorId
join Editions E on T.festivalYear = E.festivalYear
join Performances P on E.festivalYear = P.festivalYear
join Artists A on P.artistId = A.artistId
join Stages S on P.stageId = S.stageId
where V.firstname = 'Ruben' and S.stageName = 'Main Stage'
order by E.festivalYear