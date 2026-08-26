/* ============================================================
   SQL MURDER MYSTERY
   Investigation
   ============================================================ */

/*
A crime has taken place and the detective needs your help.

The detective gave you the crime scene report, but you somehow lost it. 
You vaguely remember that the crime was a ​murder​ that occurred sometime on Jan.15, 2018​ and that it took place in SQL City​. 

Start by retrieving the corresponding crime scene report from the police department’s database.
*/



/* ============================================================
   STEP 1 - Identify the murder case
   ============================================================ */

SELECT *
FROM crime_scene_report
WHERE type = 'murder'
  AND city = 'SQL City';


/*
Clues:

- There were two witnesses.
- Witness #1 lives at the last house on Northwestern Dr.
- Witness #2 is named Annabel and lives on Franklin Ave.
*/


/* ============================================================
   STEP 2 - Identify the witnesses
   ============================================================ */

SELECT *
FROM person
WHERE (address_street_name = 'Franklin Ave'
       AND name LIKE 'Annabel%')
   OR address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC;


/*
Results:

14887 | Morty Schapiro | 4919 Northwestern Dr
16371 | Annabel Miller | 103 Franklin Ave
*/


/* ============================================================
   STEP 3 - Analyze witness interviews
   ============================================================ */

SELECT *
FROM interview
WHERE person_id IN ('14887', '16371');


/*
Witness #1:

- Saw a man running away after hearing a gunshot.
- The man had a Get Fit Now Gym bag.
- Membership number started with "48Z".
- Only gold members had those bags.
- Vehicle license plate contained "H42W".

Witness #2:

- Saw the murder.
- Recognized the killer from the gym.
- Saw the killer working out on January 9.
*/


/* ============================================================
   STEP 4 - Identify potential gym suspects
   ============================================================ */

SELECT m.id,
       m.name,
       m.person_id,
       m.membership_status,
       c.check_in_date
FROM get_fit_now_member AS m
JOIN get_fit_now_check_in AS c
    ON m.id = c.membership_id
WHERE m.id LIKE '48Z%'
  AND m.membership_status = 'gold'
  AND c.check_in_date = 20180109;


/*
Potential suspects:

48Z7A | Joe Germuska   | 28819
48Z55 | Jeremy Bowers  | 67318
*/


/* ============================================================
   STEP 5 - Match the license plate
   ============================================================ */

SELECT *
FROM drivers_license
WHERE plate_number LIKE '%H42W%';


/*
Potential vehicles:

183779 | Toyota Prius       | H42W0X
423327 | Chevrolet Spark LS | 0H42W2
664760 | Nissan Altima      | 4H42WR
*/


/* ============================================================
   STEP 6 - Cross-reference suspects
   ============================================================ */

SELECT p.id,
       p.name,
       p.license_id
FROM person AS p
JOIN drivers_license AS dl
    ON p.license_id = dl.id
WHERE p.license_id IN ('664760', '423327', '183779')
  AND p.name IN ('Jeremy Bowers', 'Joe Germuska');


/*
Result:

67318 | Jeremy Bowers | 423327
*/


/* ============================================================
   CONCLUSION
   ============================================================ */

/*
Based on the available evidence, Jeremy Bowers is identified
as the murderer.

Evidence:

1. He was a gold member of Get Fit Now Gym.
2. His membership ID started with 48Z.
3. He checked into the gym on January 9.
4. His vehicle's license plate contained H42W.
5. His driver's license matched one of the vehicles identified
   from the witness description.
*/
