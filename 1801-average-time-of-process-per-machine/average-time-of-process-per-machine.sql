WITH temp AS
(SELECT *, LAG(timestamp) OVER(PARTITION BY machine_id, process_id ORDER BY timestamp) AS start_time
FROM Activity),

temp2 AS (SELECT machine_id, (timestamp-start_time) AS time_taken FROM temp
WHERE activity_type = 'end')

SELECT machine_id, ROUND(AVG(time_taken),3) AS processing_time FROM temp2
GROUP BY machine_id