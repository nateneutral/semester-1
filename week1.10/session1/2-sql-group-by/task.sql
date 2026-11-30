.headers on
.mode column

SELECT COUNT(restaurant_id), cuisine FROM restaurants GROUP BY cuisine;
SELECT restaurant_id, COUNT(item_id) FROM menu_items GROUP BY restaurant_id;
SELECT AVG(price), restaurant_id FROM menu_items GROUP BY restaurant_id;