
-- ============================================
-- TRENDPULSE: PART 4
-- SQL DATABASE AND TABLE CREATION
-- ============================================

CREATE DATABASE IF NOT EXISTS trendpulse_db;

USE trendpulse_db;

-- Remove existing tables before recreating
DROP TABLE IF EXISTS trending_records;
DROP TABLE IF EXISTS videos;
DROP TABLE IF EXISTS categories;

-- TABLE 1: CATEGORIES
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- TABLE 2: VIDEOS
CREATE TABLE videos (
    video_id VARCHAR(50) PRIMARY KEY,
    title TEXT,
    channel_title VARCHAR(255),
    category_id INT,
    publish_time DATETIME,

    CONSTRAINT fk_videos_categories
    FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
);

-- TABLE 3: TRENDING RECORDS
CREATE TABLE trending_records (
    record_id INT PRIMARY KEY,
    video_id VARCHAR(50) NOT NULL,
    country VARCHAR(10),
    trending_date DATE,
    views BIGINT,
    likes BIGINT,
    dislikes BIGINT,
    comment_count BIGINT,

    CONSTRAINT fk_trending_videos
    FOREIGN KEY (video_id)
    REFERENCES videos(video_id)
);

-- VERIFY TABLES
SHOW TABLES;


-- TABLE ROW COUNTS

USE trendpulse_db;

SELECT 'categories' AS table_name, COUNT(*) AS total_rows
FROM categories

UNION ALL

SELECT 'videos', COUNT(*)
FROM videos

UNION ALL

SELECT 'trending_records', COUNT(*)
FROM trending_records;


-- ==========================================
-- TRENDPULSE: ANALYSIS QUERIES
-- ==========================================


-- QUERY 1 - SELECT WHERE
SELECT
    video_id,
    country,
    views,
    likes
FROM trending_records
WHERE country = 'IN'
AND views > 1000000;


-- QUERY 2 - ORDER BY LIMIT
SELECT
    video_id,
    country,
    views
FROM trending_records
ORDER BY views DESC
LIMIT 10;


-- QUERY 3 - DISTINCT
SELECT DISTINCT
    country AS Country_Name
FROM trending_records
ORDER BY country;


-- QUERY 4 - GROUP BY AGGREGATE
SELECT
    country AS Country,
    COUNT(*) AS Total_Records,
    AVG(views) AS Average_Views,
    SUM(views) AS Total_Views
FROM trending_records
GROUP BY country
ORDER BY Average_Views DESC;


-- QUERY 5 - GROUP BY HAVING INNER JOIN
SELECT
    c.category_name,
    COUNT(v.video_id) AS Total_Videos,
    AVG(tr.views) AS Average_Views
FROM categories c
INNER JOIN videos v
    ON c.category_id = v.category_id
INNER JOIN trending_records tr
    ON v.video_id = tr.video_id
GROUP BY c.category_id, c.category_name
HAVING AVG(tr.views) > 1000000
ORDER BY Average_Views DESC;


-- QUERY 6 - THREE TABLE INNER JOIN
SELECT
    tr.record_id,
    v.title,
    v.channel_title,
    c.category_name,
    tr.country,
    tr.views
FROM trending_records tr
INNER JOIN videos v
    ON tr.video_id = v.video_id
INNER JOIN categories c
    ON v.category_id = c.category_id
LIMIT 20;


-- QUERY 7 - LEFT JOIN
SELECT
    c.category_id,
    c.category_name,
    v.video_id,
    v.title
FROM categories c
LEFT JOIN videos v
    ON c.category_id = v.category_id
WHERE v.video_id IS NULL;


-- QUERY 8 - RIGHT JOIN
SELECT
    v.video_id,
    v.title,
    tr.record_id,
    tr.country,
    tr.views
FROM trending_records tr
RIGHT JOIN videos v
    ON tr.video_id = v.video_id;
