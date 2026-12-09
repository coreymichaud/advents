-- THE CHALLENGE: Every present goes on a shelf: toys on 'A', books on 'B', everything else on 'C'. (gift, shelf)

SELECT
    gift,
    CASE kind
        WHEN 'toy' THEN 'A'
        WHEN 'book' THEN 'B'
        ELSE 'C'
    END AS shelf
FROM
    presents;