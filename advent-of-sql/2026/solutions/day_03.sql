-- THE CHALLENGE: How many presents did each elf make, and how many kilograms is that together? (elf, presents, kg)

SELECT
    elf,
    COUNT(gift) AS present_count,
    SUM(kg) AS total_kg
FROM
    presents
GROUP BY
    elf;
