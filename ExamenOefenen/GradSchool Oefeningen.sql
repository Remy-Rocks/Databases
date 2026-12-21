-- Toon alle cursussen waarvoor minstens 3 studenten zijn ingeschreven.
use GradSchool

select c.courseName,count(SC.studentId) as amountOfStudents
from Courses C
join StudentsCourses SC on C.courseId = SC.courseId
group by C.courseName
having count(SC.studentId) >= 3

--Toon alle studenten die minder betaald hebben dan de totale prijs van hun ingeschreven cursussen.

select S.lastname,S.firstname,S.paid,sum(C.fee) as TotalCourseFee
from Students S
join StudentsCourses SC on S.studentId = SC.studentId
join Courses C on SC.courseId = C.courseId
group by S.studentId,S.lastname,S.firstname,S.paid  
having S.paid < sum(c.fee)

-- Maak een overzicht van alle studenten, inclusief studenten die nog geen enkele cursus volgen.


-- 1. Geef een lijst van alle studenten (firstname en lastname)
-- die geboren zijn na 1 januari 1988.

select S.lastname,S.firstname,S.dateOfBirth
from Students S
where S.dateOfBirth > '01-01-1988'

-- 2. Geef een lijst van alle cursussen (courseName en fee)
-- die minder dan 100 euro kosten.
select C.courseName,C.fee
from Courses C
where C.fee < 100

-- 3. Geef een lijst van alle studenten (firstname en lastname)
-- met de cursussen (courseName) waarvoor ze ingeschreven zijn.
select S.lastname,S.firstname,C.courseName
from Students S
join StudentsCourses SC on S.studentId = SC.studentId
join Courses C on SC.courseId = C.courseId
    
-- 4. Geef een lijst van alle cursussen (courseName) met het aantal
-- studenten dat voor elke cursus ingeschreven is.
select  C.courseName,count(SC.studentId) as Amount
from Courses C
join StudentsCourses SC on C.courseId = SC.courseId
group by C.courseName

-- 5. Geef een lijst van alle studenten (firstname en lastname)
-- die voor geen enkele cursus ingeschreven zijn.
select S.lastname,S.firstname
from Students S
left join StudentsCourses SC on S.studentId = SC.studentId
where SC.studentId is null
    
-- 6. Geef een lijst van alle studenten (firstname en lastname)
-- met het totale bedrag van hun ingeschreven cursussen.
select S.lastname,S.firstname,C.courseName,sum(C.fee) as totalFee
from Students S
join StudentsCourses SC on S.studentId = SC.studentId
join Courses C on SC.courseId = C.courseId
group by S.firstname, S.lastname, C.courseName, C.fee
-- 7. Geef een lijst van alle cursussen (courseName en fee)
-- waarvoor minstens 4 studenten ingeschreven zijn.
select *
from Courses C


-- 8. Geef een lijst van alle studenten (firstname, lastname en paid)
-- die minder betaald hebben dan de totale prijs van hun cursussen.

-- 9. Geef een lijst van alle studenten (firstname en lastname)
-- met het aantal cursussen waarvoor ze ingeschreven zijn.
-- Toon ook studenten die geen cursussen volgen.

-- 10. Geef een lijst van alle cursussen (courseName) waarvoor
-- meer dan 2 studenten ingeschreven zijn en waarvan de cursusprijs
-- minstens 70 euro bedraagt.

-- SELECT (top, With Ties) -> FROM → JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY

-- SELECT (top, With Ties) -> FROM → JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY