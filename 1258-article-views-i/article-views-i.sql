SELECT * FROM (SELECT DISTINCT(author_id) AS id FROM Views
WHERE author_id = viewer_id) t
ORDER BY  t.id 