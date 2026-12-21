go
use GradSchool
-- region Question 1
-- 1. Schrijf een SELECT-statement.
-- Geef een lijst van de vrouwelijke studenten (Students.*) die geboren zijn in de huidige maand.
-- Sorteer op het geboortejaar.
-- Indien het geboortejaar hetzelfde is, sorteer dan op geboortedag.
select S.*
from Students S
where S.gender = 'v' 
and month(S.dateOfBirth) = month(getdate())
order by year(S.dateOfBirth),day(S.dateOfBirth);
-- endregion
go
-- region Question 2
    
-- 2. Schrijf een SELECT-statement.
-- Geef een overzicht van de mannelijke studenten (Students.*) met de cursussen (Courses.*) die ze
-- volgen.
-- Let op: ook de mannen die geen cursus volgen, moeten in de lijst voorkomen.
-- Sorteer stijgend op familienaam, voornaam en CourseId.

select S.*
from Students S
join StudentsCourses SC on S.studentId = SC.studentId
join Courses C on SC.courseId = C.courseId
where S.gender = 'm'
order by S.lastname, S.firstname,C.courseId

-- endregion
go
-- region Question 3
    
-- 3. Schrijf een SELECT-statement.
-- Geef het cursusnummer of de cursusnummers van de cursus(sen) met het hoogste aantal
-- inschrijvingen.

select courseId
from StudentsCourses
group by courseId
having count(*) = (select top 1 count(*)
                   from StudentsCourses
                   group by courseId
                   order by count(*) desc);
-- endregion
go
    
-- 4. Schrijf een SELECT-statement.
-- Geef de cursussen waarvoor geen mannen zijn ingeschreven.
-- Sorteer op courseId.
    
-- 5. Schrijf een SELECT-statement.
-- Geef de gegevens van de cursussen (Courses.*) met een inschrijvingsgeld dat groter is dan het
-- gemiddelde inschrijvingsgeld.
-- Sorteer zodat de cursussen met het hoogste inschrijvingsgeld bovenaan de lijst staan.
    
-- 6. Schrijf een SELECT-statement.
-- Geef de gegevens van alle studenten (Students.*) samen met het aantal cursussen dat ze volgen.
-- Sorteer op studentId.
    
-- 7. Schrijf een SELECT-statement.
-- Geef de gegevens van de studenten (Students.*) die cursusnummer 1 volgen, maar niet cursusnummer
-- 3.
-- Sorteer alfabetisch op familienaam en voornaam.
    
-- 8. A. Maak een view vLongNames die de studenten met een lange familienaam, aflevert. Een lange
-- familienaam is een familienaam die bestaat uit meerdere woorden.
-- B. Geef een lijst van deze studenten waarvoor het betaalde bedrag ingevuld is. Sorteer op studnr.
-- Gebruik de eerder gemaakte view.
    
-- 9. A. Maak een stored procedure spIncreaseCourseFee die het inschrijvingsgeld van een opgegeven cursus
-- ophoogt met een opgegeven bedrag.
-- De stored procedure heeft dus 2 inputparameters: @courseId en @amount.
-- B. Voer de stored procedure spIncreaseCourseFee uit om het inschrijvingsgeld van cursusnummer 1 op
-- te hogen met 10 Euro.
    
-- 10. A. Schrijf een functie fNumberOfGender die het aantal studenten aflevert van het opgegeven geslacht.
-- De functie heeft dus 1 parameter: @gender.
-- B. Gebruik de geschreven functie fNumberOfGender om van elk voorkomend geslacht het aantal
-- studenten weer te geven.
    
-- 11. Schrijf een trigger trLimitCourseFee die belet dat er cursussen ingegeven worden
-- met een inschrijvingsgeld hoger dan 1000 Euro.


SELECT Id, ContainerCode, WeightKg, DamagedCorners, IsSealed, ModuleId FROM dbo.CargoContainers;