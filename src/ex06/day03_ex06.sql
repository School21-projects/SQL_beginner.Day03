SELECT list1.pizza_name,
    list1.pizzeria_name AS pizzeria_name_1,
    list2.pizzeria_name AS pizzeria_name_2,
    list1.price
FROM (
        SELECT menu.pizza_name,
            pizzeria.name AS pizzeria_name,
            menu.price
        FROM pizzeria
            JOIN menu ON pizzeria.id = menu.pizzeria_id
    ) AS list1,
    (
        SELECT menu.pizza_name,
            pizzeria.name AS pizzeria_name,
            menu.price
        FROM pizzeria
            JOIN menu ON pizzeria.id = menu.pizzeria_id
    ) AS list2
WHERE list1.pizza_name = list2.pizza_name
    AND list1.pizzeria_name != list2.pizzeria_name
    AND list1.price = list2.price
    AND list1.pizzeria_name < list2.pizzeria_name
ORDER BY 1;