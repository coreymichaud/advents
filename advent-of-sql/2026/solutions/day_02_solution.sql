-- THE CHALLENGE: Show the presents without the elf who made them, and with the weight in grams instead of kilograms.

USE day_01_2026;

SELECT
    * EXCLUDE (elf)
    REPLACE (kg * 1000)::INT AS kg
FROM presents;


-- THE CHALLENGE: Every present next to the child who gets it: all the columns of both tables, but the child's name only once, and instead of the list of wishes how many wishes there are.

SELECT
    p.*,
    c.* EXCLUDE ("name", wishes),
    array_length(c.wishes) AS wishes
FROM
  presents AS p
JOIN
  children AS c
ON 
  p.child = c."name";