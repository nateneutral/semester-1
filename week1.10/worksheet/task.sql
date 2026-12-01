-- W1
SELECT m.membership, COUNT(*) AS n, ROUND(SUM(t.cost),2) AS c FROM members m 
JOIN trips t ON t.member_id = m.member_id GROUP BY m.membership ORDER BY n DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS n FROM members m 
JOIN trips t ON t.member_id = m.member_id GROUP BY m.member_id HAVING n >10 ORDER BY n DESC;
-- W3

-- W4

-- W5