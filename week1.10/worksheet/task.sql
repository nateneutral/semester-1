-- W1
SELECT m.membership, COUNT(*) AS n, ROUND(SUM(t.cost),2) AS c FROM members m 
JOIN trips t ON t.member_id = m.member_id GROUP BY m.membership ORDER BY n DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS n FROM members m 
JOIN trips t ON t.member_id = m.member_id GROUP BY m.member_id HAVING n >10 ORDER BY n DESC, m.last_name ASC;
-- W3

SELECT t.trip_id,m.last_name, s.name , t.duration_mins AS d FROM members m 
JOIN trips t, stations s ON t.member_id = m.member_id AND t.start_station = s.station_id GROUP BY t.trip_id HAVING d >60 ORDER BY d DESC;
-- W4


SELECT s.name,  COUNT(t.trip_id) AS n FROM trips t 
JOIN stations s ON t.start_station = s.station_id  WHERE t.start_time LIKE '2026-11%' 
GROUP BY s.name HAVING n > 5  ORDER BY n DESC, s.name ASC;
-- W5
--5. Electric Bike - Biggest Spenders.

--For every member who has spent more than £50 in total on trips using electric bikes, show:

--1. their last name
--2. that total, rounded to 2 decimal places

--Show **the biggest spender first**.

SELECT m.last_name, ROUND(SUM(t.cost),2) as c FROM trips t
JOIN members m, bikes b ON m.member_id = t.member_id AND t.bike_id = b.bike_id WHERE b.bike_type = 'electric' 
GROUP BY m.member_id HAVING c >50 ORDER BY c DESC;
--SELECT start_time FROM trips