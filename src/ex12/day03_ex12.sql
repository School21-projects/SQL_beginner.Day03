INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT (
        SELECT MAX(person_order.id)
        FROM person_order
    ) + list AS id,
    person.id AS person_id,
    menu.id AS menu_id,
    '2022-02-25' AS order_date
FROM menu
    CROSS JOIN person
    JOIN generate_series(
        1,
        (
            SELECT MAX(id)
            FROM person
        )
    ) AS list ON list = person.id
WHERE menu.pizza_name = 'greek pizza';