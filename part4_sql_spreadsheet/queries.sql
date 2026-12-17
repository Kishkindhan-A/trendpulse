SELECT 'categories' AS table_name, COUNT(*) AS n FROM categories
UNION ALL SELECT 'videos',COUNT(*) FROM videos
UNION ALL SELECT 'trending_records',COUNT(*) FROM trending_records;

SELECT video_id,trending_date,views AS view_count
FROM trending_records WHERE country='US' ORDER BY view_count DESC,record_id LIMIT 10;

SELECT DISTINCT country FROM trending_records ORDER BY country;

SELECT country,COUNT(*) AS n,SUM(views) AS total_views,ROUND(AVG(views),4) AS average_views
FROM trending_records GROUP BY country ORDER BY country;

SELECT channel_title,COUNT(*) AS videos FROM videos
GROUP BY channel_title HAVING COUNT(*)>=5 ORDER BY videos DESC,channel_title LIMIT 12;

SELECT r.country,v.title,c.category_name,r.views FROM trending_records r
INNER JOIN videos v ON v.video_id=r.video_id INNER JOIN categories c ON c.category_id=v.category_id
ORDER BY r.views DESC,r.record_id LIMIT 8;

SELECT c.category_name FROM categories c LEFT JOIN videos v ON v.category_id=c.category_id
WHERE v.video_id IS NULL ORDER BY c.category_name;

SELECT v.video_id,v.title,COUNT(r.record_id) AS india_appearances
FROM trending_records r RIGHT JOIN videos v ON v.video_id=r.video_id AND r.country='IN'
GROUP BY v.video_id,v.title ORDER BY india_appearances,v.video_id LIMIT 8;

SELECT c.category_name,r.country,COUNT(*) AS n,ROUND(AVG(r.views),4) AS average_views
FROM trending_records r INNER JOIN videos v ON v.video_id=r.video_id
INNER JOIN categories c ON c.category_id=v.category_id
GROUP BY c.category_name,r.country ORDER BY c.category_name,r.country;

SELECT COUNT(*) AS n,SUM(views) AS total_views,ROUND(AVG(views),4) AS average_views FROM trending_records;
