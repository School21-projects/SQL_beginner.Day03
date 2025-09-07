SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
    JOIN (
        SELECT pizzeria_id,
            COUNT(person_id) AS f_count
        FROM person_visits
            JOIN person ON person.id = person_visits.person_id
        WHERE person.gender = 'female'
        GROUP BY pizzeria_id
    ) AS f ON pizzeria.id = f.pizzeria_id
    JOIN (
        SELECT pizzeria_id,
            COUNT(person_id) AS m_count
        FROM person_visits
            JOIN person ON person.id = person_visits.person_id
        WHERE person.gender = 'male'
        GROUP BY pizzeria_id
    ) AS m ON pizzeria.id = m.pizzeria_id
WHERE f.f_count > m.m_count
UNION ALL
SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
    JOIN (
        SELECT pizzeria_id,
            COUNT(person_id) AS f_count
        FROM person_visits
            JOIN person ON person.id = person_visits.person_id
        WHERE person.gender = 'female'
        GROUP BY pizzeria_id
    ) AS f ON pizzeria.id = f.pizzeria_id
    JOIN (
        SELECT pizzeria_id,
            COUNT(person_id) AS m_count
        FROM person_visits
            JOIN person ON person.id = person_visits.person_id
        WHERE person.gender = 'male'
        GROUP BY pizzeria_id
    ) AS m ON pizzeria.id = m.pizzeria_id
WHERE m.m_count > f.f_count
ORDER BY 1;