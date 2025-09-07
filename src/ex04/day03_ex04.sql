SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
    JOIN (
        SELECT menu.pizzeria_id,
            COUNT(person_order.person_id) AS f_count
        FROM menu
            JOIN person_order ON menu.id = person_order.menu_id
            JOIN person ON person.id = person_order.person_id
        WHERE person.gender = 'female'
        GROUP BY menu.pizzeria_id
    ) AS f ON pizzeria.id = f.pizzeria_id
    JOIN (
        SELECT menu.pizzeria_id,
            COUNT(person_order.person_id) AS t_count
        FROM menu
            JOIN person_order ON menu.id = person_order.menu_id
        GROUP BY menu.pizzeria_id
    ) AS total ON pizzeria.id = total.pizzeria_id
WHERE total.t_count - f.f_count = 0
UNION
SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
    JOIN (
        SELECT menu.pizzeria_id,
            COUNT(person_order.person_id) AS m_count
        FROM menu
            JOIN person_order ON menu.id = person_order.menu_id
            JOIN person ON person.id = person_order.person_id
        WHERE person.gender = 'male'
        GROUP BY menu.pizzeria_id
    ) AS m ON pizzeria.id = m.pizzeria_id
    JOIN (
        SELECT menu.pizzeria_id,
            COUNT(person_order.person_id) AS t_count
        FROM menu
            JOIN person_order ON menu.id = person_order.menu_id
        GROUP BY menu.pizzeria_id
    ) AS total ON pizzeria.id = total.pizzeria_id
WHERE total.t_count - m.m_count = 0
ORDER BY 1;