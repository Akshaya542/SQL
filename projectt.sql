
USE netflix_Project;

-- 1. USERS TABLE
CREATE TABLE IF NOT EXISTS users (
    user_id VARCHAR(50),
    email VARCHAR(255),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    age VARCHAR(50),
    gender VARCHAR(50),
    country VARCHAR(100),
    state_province VARCHAR(100),
    city VARCHAR(150),
    subscription_plan VARCHAR(100),
    subscription_start_date VARCHAR(50),
    is_active VARCHAR(20),
    monthly_spend VARCHAR(50),
    primary_device VARCHAR(100),
    household_size VARCHAR(50),
    created_at VARCHAR(100)
);

-- 2. MOVIES TABLE
CREATE TABLE IF NOT EXISTS movies (
    movie_id VARCHAR(50),
    title VARCHAR(255),
    content_type VARCHAR(100),
    genre_primary VARCHAR(100),
    genre_secondary VARCHAR(100),
    release_year VARCHAR(50),
    duration_minutes VARCHAR(50),
    rating VARCHAR(50),
    language VARCHAR(100),
    country_of_origin VARCHAR(100),
    imdb_rating VARCHAR(50),
    production_budget VARCHAR(50),
    box_office_revenue VARCHAR(50),
    number_of_seasons VARCHAR(50),
    number_of_episodes VARCHAR(50),
    is_netflix_original VARCHAR(20),
    added_to_platform VARCHAR(50),
    content_warning VARCHAR(20)
);

-- 3. WATCH HISTORY TABLE
CREATE TABLE IF NOT EXISTS watch_history (
    session_id VARCHAR(50),
    user_id VARCHAR(50),
    movie_id VARCHAR(50),
    watch_date VARCHAR(50),
    device_type VARCHAR(100),
    watch_duration_minutes VARCHAR(50),
    progress_percentage VARCHAR(50),
    action VARCHAR(50),
    quality VARCHAR(50),
    location_country VARCHAR(100),
    is_download VARCHAR(20),
    user_rating VARCHAR(50)
);

-- 4. REVIEWS TABLE
CREATE TABLE IF NOT EXISTS reviews (
    review_id VARCHAR(50),
    user_id VARCHAR(50),
    movie_id VARCHAR(50),
    rating VARCHAR(50),
    review_date VARCHAR(50),
    device_type VARCHAR(100),
    is_verified_watch VARCHAR(20),
    helpful_votes VARCHAR(50),
    total_votes VARCHAR(50),
    review_text TEXT,
    sentiment VARCHAR(50),
    sentiment_score VARCHAR(50)
);

-- 5. SEARCH LOGS TABLE
CREATE TABLE IF NOT EXISTS search_logs (
    search_id VARCHAR(50),
    user_id VARCHAR(50),
    search_query VARCHAR(500),
    search_date VARCHAR(50),
    results_returned VARCHAR(50),
    clicked_result_position VARCHAR(50),
    device_type VARCHAR(100),
    search_duration_seconds VARCHAR(50),
    had_typo VARCHAR(20),
    used_filters VARCHAR(20),
    location_country VARCHAR(100)
);

-- 6. RECOMMENDATION LOGS TABLE
CREATE TABLE IF NOT EXISTS recommendation_logs (
    recommendation_id VARCHAR(50),
    user_id VARCHAR(50),
    movie_id VARCHAR(50),
    recommendation_date VARCHAR(50),
    recommendation_type VARCHAR(100),
    recommendation_score VARCHAR(50),
    was_clicked VARCHAR(20),
    position_in_list VARCHAR(50),
    device_type VARCHAR(100),
    time_of_day VARCHAR(50),
    algorithm_version VARCHAR(50)
);
SHOW VARIABLES LIKE 'local_infile';




LOAD DATA LOCAL INFILE
"C:\Users\Akshaya\Downloads\archive (5) extracted\users.csv"
INTO TABLE users
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:\Users\Akshaya\Downloads\archive (5).zip'
INTO TABLE movies
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:/Users/YourName/Downloads/netflix_data/watch_history.csv'
INTO TABLE watch_history
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:\Users\Akshaya\Downloads\archive (5).zip'
INTO TABLE reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:\Users\Akshaya\Downloads\archive (5).zip'
INTO TABLE search_logs
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:\Users\Akshaya\Downloads\archive (5).zip'
INTO TABLE recommendation_logs
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
LOAD DATA LOCAL INFILE
'C:/Users/Akshaya/Downloads/archive (5) extracted/users.csv'
INTO TABLE users
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM users;
select * from users;
LOAD DATA LOCAL INFILE
'C:/Users/Akshaya/Downloads/archive (5) extracted/movies.csv'
INTO TABLE movies
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM movies;

LOAD DATA LOCAL INFILE
'C:/Users/Akshaya/Downloads/archive (5) extracted/watch_history.csv'
INTO TABLE watch_history
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:/Users/Akshaya/Downloads/archive (5) extracted/reviews.csv'
INTO TABLE reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:/Users/Akshaya/Downloads/archive (5) extracted/search_logs.csv'
INTO TABLE search_logs
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE
'C:/Users/Akshaya/Downloads/archive (5) extracted/recommendation_logs.csv'
INTO TABLE recommendation_logs
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


USE netflix_analytics;

SHOW TABLES;

SELECT 'users' AS table_name, COUNT(*) AS total_records FROM users
UNION ALL
SELECT 'movies', COUNT(*) FROM movies
UNION ALL
SELECT 'watch_history', COUNT(*) FROM watch_history
UNION ALL
SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL
SELECT 'search_logs', COUNT(*) FROM search_logs
UNION ALL
SELECT 'recommendation_logs', COUNT(*) FROM recommendation_logs;

SELECT * FROM users LIMIT 5;

SELECT * FROM movies LIMIT 5;

SELECT * FROM watch_history LIMIT 5;

SELECT * FROM reviews LIMIT 5;

SELECT * FROM search_logs LIMIT 5;

SELECT * FROM recommendation_logs LIMIT 5;

DESCRIBE users;
DESCRIBE movies;
DESCRIBE watch_history;
DESCRIBE reviews;
DESCRIBE search_logs;
DESCRIBE recommendation_logs;

-- Phase 3  (Cleaning)

SELECT
    COUNT(*) AS total_records,
    SUM(user_id IS NULL OR user_id = '') AS missing_user_id,
    SUM(email IS NULL OR email = '') AS missing_email,
    SUM(age IS NULL OR age = '') AS missing_age,
    SUM(country IS NULL OR country = '') AS missing_country,
    SUM(subscription_plan IS NULL OR subscription_plan = '') AS missing_plan,
    SUM(monthly_spend IS NULL OR monthly_spend = '') AS missing_monthly_spend
FROM users;

SELECT *
FROM users
WHERE age IS NULL OR age = ''
   OR monthly_spend IS NULL OR monthly_spend = ''
LIMIT 20;

DESCRIBE users;
SET SQL_SAFE_UPDATES = 0;

UPDATE users
SET age = NULL
WHERE TRIM(age) = '';

UPDATE users
SET monthly_spend = NULL
WHERE TRIM(monthly_spend) = '';


SELECT
    SUM(age IS NULL) AS missing_age,
    SUM(monthly_spend IS NULL) AS missing_monthly_spend
FROM users;

SELECT
    user_id,
    COUNT(*) AS duplicate_count
FROM users
GROUP BY user_id
HAVING COUNT(*) > 1;

SELECT
    email,
    COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS total_users
FROM users;


SELECT *
FROM users
WHERE user_id = 'user_00444';

SELECT
    user_id,
    email,
    first_name,
    last_name,
    age,
    COUNT(*) AS occurrences
FROM users
GROUP BY
    user_id, email, first_name, last_name, age,
    gender, country, state_province, city,
    subscription_plan, subscription_start_date,
    is_active, monthly_spend, primary_device,
    household_size, created_at
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) AS duplicate_user_id_groups
FROM (
    SELECT user_id
    FROM users
    GROUP BY user_id
    HAVING COUNT(*) > 1
) AS duplicates;

CREATE TABLE users_backup AS
SELECT * FROM users;

SELECT COUNT(*) AS backup_records
FROM users_backup;

SELECT SUM(occurrences - 1) AS exact_duplicate_rows
FROM (
    SELECT COUNT(*) AS occurrences
    FROM users
    GROUP BY
        user_id, email, first_name, last_name, age,
        gender, country, state_province, city,
        subscription_plan, subscription_start_date,
        is_active, monthly_spend, primary_device,
        household_size, created_at
    HAVING COUNT(*) > 1
) AS duplicate_records;


CREATE TABLE users_cleaned AS
SELECT DISTINCT *
FROM users;

SELECT COUNT(*) AS cleaned_records
FROM users_cleaned;

SELECT COUNT(*) AS remaining_duplicate_groups
FROM (
    SELECT user_id, email, first_name, last_name, age,
           gender, country, state_province, city,
           subscription_plan, subscription_start_date,
           is_active, monthly_spend, primary_device,
           household_size, created_at
    FROM users_cleaned
    GROUP BY
           user_id, email, first_name, last_name, age,
           gender, country, state_province, city,
           subscription_plan, subscription_start_date,
           is_active, monthly_spend, primary_device,
           household_size, created_at
    HAVING COUNT(*) > 1
) AS duplicates;


SELECT
    user_id,
    COUNT(*) AS occurrences
FROM users_cleaned
GROUP BY user_id
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT user_id) AS unique_user_ids
FROM users_cleaned;

SELECT COUNT(*) AS duplicate_id_groups
FROM (
    SELECT user_id
    FROM users_cleaned
    GROUP BY user_id
    HAVING COUNT(*) > 1
) AS d;

SELECT user_id, COUNT(*) AS occurrences
FROM users_cleaned
GROUP BY user_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;


SELECT *
FROM users_cleaned
WHERE user_id = 'user_00490';


SELECT user_id, COUNT(*) AS records
FROM users_cleaned
GROUP BY user_id
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS exact_duplicate_groups
FROM (
    SELECT *
    FROM users_cleaned
    GROUP BY
        user_id, email, first_name, last_name, age,
        gender, country, state_province, city,
        subscription_plan, subscription_start_date,
        is_active, monthly_spend, primary_device,
        household_size, created_at
    HAVING COUNT(*) > 1
) AS d;


-- movies
SELECT COUNT(*) AS total_movies
FROM movies;

SELECT
    SUM(movie_id IS NULL OR TRIM(movie_id) = '') AS missing_movie_id,
    SUM(title IS NULL OR TRIM(title) = '') AS missing_title,
    SUM(content_type IS NULL OR TRIM(content_type) = '') AS missing_content_type,
    SUM(genre_primary IS NULL OR TRIM(genre_primary) = '') AS missing_genre,
    SUM(release_year IS NULL OR TRIM(release_year) = '') AS missing_release_year,
    SUM(duration_minutes IS NULL OR TRIM(duration_minutes) = '') AS missing_duration,
    SUM(imdb_rating IS NULL OR TRIM(imdb_rating) = '') AS missing_imdb_rating
FROM movies;


SELECT movie_id, COUNT(*) AS occurrences
FROM movies
GROUP BY movie_id
HAVING COUNT(*) > 1;

SELECT *
FROM movies
WHERE movie_id IN (
    'movie_0034',
    'movie_0035',
    'movie_0043',
    'movie_0055',
    'movie_0056',
    'movie_0088',
    'movie_0089',
    'movie_0138'
)
ORDER BY movie_id;


CREATE TABLE movies_cleaned AS
SELECT DISTINCT *
FROM movies;
DESCRIBE movies;
SELECT movie_id, COUNT(*) AS occurrences
FROM movies_cleaned
GROUP BY movie_id
HAVING COUNT(*) > 1;

SELECT
    SUM(title IS NULL OR TRIM(title) = '') AS missing_title,
    SUM(genre_primary IS NULL OR TRIM(genre_primary) = '') AS missing_genre,
    SUM(release_year IS NULL OR TRIM(release_year) = '') AS missing_year,
    SUM(duration_minutes IS NULL OR TRIM(duration_minutes) = '') AS missing_duration,
    SUM(imdb_rating IS NULL OR TRIM(imdb_rating) = '') AS missing_imdb_rating
FROM movies_cleaned;

SELECT movie_id, title, imdb_rating
FROM movies_cleaned
WHERE imdb_rating IS NOT NULL
  AND TRIM(imdb_rating) <> ''
  AND (
      CAST(imdb_rating AS DECIMAL(4,2)) < 0
      OR CAST(imdb_rating AS DECIMAL(4,2)) > 10
  );
  SELECT movie_id, title, duration_minutes
FROM movies_cleaned
WHERE duration_minutes IS NOT NULL
  AND TRIM(duration_minutes) <> ''
  AND CAST(duration_minutes AS DECIMAL(10,2)) <= 0;
  
  UPDATE movies_cleaned
SET duration_minutes = NULL
WHERE movie_id = 'movie_0251'
  AND CAST(duration_minutes AS DECIMAL(10,2)) <= 0;
  
  
  SELECT movie_id, title, release_year
FROM movies_cleaned
WHERE release_year IS NOT NULL
  AND TRIM(release_year) <> ''
  AND (
      CAST(release_year AS UNSIGNED) < 1900
      OR CAST(release_year AS UNSIGNED) > 2026
  );
  
  SELECT *
FROM movies_cleaned
WHERE movie_id = 'movie_0251';

SELECT COUNT(*) AS total_movies
FROM movies_cleaned;

-- watch history
DESCRIBE watch_history;

SELECT
    SUM(watch_duration_minutes IS NULL OR TRIM(watch_duration_minutes) = '') AS missing_duration,
    SUM(watch_date IS NULL OR TRIM(watch_date) = '') AS missing_date,
    SUM(user_rating IS NULL OR TRIM(user_rating) = '') AS missing_rating,
    SUM(user_id IS NULL OR TRIM(user_id) = '') AS missing_user_id,
    SUM(session_id IS NULL OR TRIM(session_id) = '') AS missing_session_id,
    SUM(movie_id IS NULL OR TRIM(movie_id) = '') AS missing_movie_id,
    SUM(device_type IS NULL OR TRIM(device_type) = '') AS missing_device
FROM watch_history;


SELECT session_id, COUNT(*) AS occurrences
FROM watch_history
GROUP BY session_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 20;

SELECT *
FROM watch_history
WHERE session_id IN (
    'session_016880',
    'session_017507',
    'session_000015',
    'session_000355',
    'session_001274',
    'session_001308',
    'session_002396',
    'session_002995',
    'session_003533',
    'session_003663'
)
ORDER BY session_id;


CREATE TABLE watch_history_cleaned AS
SELECT DISTINCT *
FROM watch_history;

SELECT COUNT(*) AS remaining_duplicates
FROM (
    SELECT *
    FROM watch_history_cleaned
    GROUP BY
        watch_duration_minutes, watch_date, user_rating,
        user_id, session_id, quality, progress_percentage,
        movie_id, location_country, is_download,
        device_type, action
    HAVING COUNT(*) > 1
) AS d;


SELECT session_id, watch_duration_minutes
FROM watch_history_cleaned
WHERE watch_duration_minutes IS NOT NULL
  AND TRIM(watch_duration_minutes) <> ''
  AND CAST(watch_duration_minutes AS DECIMAL(10,2)) < 0;
  
  SELECT session_id, progress_percentage
FROM watch_history_cleaned
WHERE progress_percentage IS NOT NULL
  AND TRIM(progress_percentage) <> ''
  AND (
      CAST(progress_percentage AS DECIMAL(10,2)) < 0
      OR CAST(progress_percentage AS DECIMAL(10,2)) > 100
  );
  
  SELECT session_id, user_rating
FROM watch_history_cleaned
WHERE user_rating IS NOT NULL
  AND TRIM(user_rating) <> ''
  AND (
      CAST(user_rating AS DECIMAL(10,2)) < 1
      OR CAST(user_rating AS DECIMAL(10,2)) > 5
  );
  
  SELECT session_id, watch_date
FROM watch_history_cleaned
WHERE watch_date IS NOT NULL
  AND TRIM(watch_date) <> ''
  AND STR_TO_DATE(watch_date, '%Y-%m-%d') IS NULL;
  
  SELECT COUNT(*) AS total_watch_records
FROM watch_history_cleaned;

-- reviews

DESCRIBE reviews;

SELECT
    SUM(review_id IS NULL OR TRIM(review_id) = '') AS missing_review_id,
    SUM(user_id IS NULL OR TRIM(user_id) = '') AS missing_user_id,
    SUM(movie_id IS NULL OR TRIM(movie_id) = '') AS missing_movie_id,
    SUM(rating IS NULL OR TRIM(rating) = '') AS missing_rating,
    SUM(review_date IS NULL OR TRIM(review_date) = '') AS missing_date,
    SUM(review_text IS NULL OR TRIM(review_text) = '') AS missing_review_text,
    SUM(sentiment IS NULL OR TRIM(sentiment) = '') AS missing_sentiment
FROM reviews;

SELECT review_id, COUNT(*) AS occurrences
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1;

SELECT review_id, COUNT(*)
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1;
CREATE TABLE reviews_cleaned AS
SELECT DISTINCT *
FROM reviews;

SELECT *
FROM reviews_cleaned
WHERE rating IS NOT NULL
AND TRIM(rating) <> ''
AND (
    CAST(rating AS DECIMAL(10,2)) < 1
    OR CAST(rating AS DECIMAL(10,2)) > 5
);
SELECT *
FROM reviews_cleaned
WHERE review_date IS NOT NULL
AND TRIM(review_date) <> ''
AND STR_TO_DATE(review_date, '%Y-%m-%d') IS NULL;

SELECT COUNT(*) AS total_reviews
FROM reviews_cleaned;

-- search logs
DESCRIBE search_logs;

SELECT
    SUM(search_id IS NULL OR TRIM(search_id) = '') AS missing_id,
    SUM(user_id IS NULL OR TRIM(user_id) = '') AS missing_user,
    SUM(search_query IS NULL OR TRIM(search_query) = '') AS missing_query,
    SUM(search_date IS NULL OR TRIM(search_date) = '') AS missing_date,
    SUM(device_type IS NULL OR TRIM(device_type) = '') AS missing_device
FROM search_logs;
CREATE TABLE search_logs_cleaned AS
SELECT DISTINCT *
FROM search_logs;
SELECT search_id, COUNT(*) AS occurrences
FROM search_logs_cleaned
GROUP BY search_id
HAVING COUNT(*) > 1;
SELECT *
FROM search_logs_cleaned
WHERE search_date IS NOT NULL
AND TRIM(search_date) <> ''
AND STR_TO_DATE(search_date, '%Y-%m-%d') IS NULL;
SELECT *
FROM search_logs_cleaned
WHERE CAST(search_duration_seconds AS DECIMAL(10,2)) < 0;
SELECT COUNT(*) AS total_search_records
FROM search_logs_cleaned;
-- recommendation logs
DESCRIBE recommendation_logs;
SELECT
    SUM(recommendation_id IS NULL OR TRIM(recommendation_id) = '') AS missing_id,
    SUM(user_id IS NULL OR TRIM(user_id) = '') AS missing_user,
    SUM(movie_id IS NULL OR TRIM(movie_id) = '') AS missing_movie,
    SUM(recommendation_date IS NULL OR TRIM(recommendation_date) = '') AS missing_date,
    SUM(recommendation_type IS NULL OR TRIM(recommendation_type) = '') AS missing_type,
    SUM(recommendation_score IS NULL OR TRIM(recommendation_score) = '') AS missing_score,
    SUM(was_clicked IS NULL OR TRIM(was_clicked) = '') AS missing_click_status
FROM recommendation_logs;

CREATE TABLE recommendation_logs_cleaned AS
SELECT DISTINCT *
FROM recommendation_logs;
SELECT *
FROM recommendation_logs_cleaned
WHERE recommendation_score IS NOT NULL
AND TRIM(recommendation_score) <> ''
AND (
    CAST(recommendation_score AS DECIMAL(10,4)) < 0
    OR CAST(recommendation_score AS DECIMAL(10,4)) > 1
);

SELECT *
FROM recommendation_logs_cleaned
WHERE recommendation_date IS NOT NULL
AND TRIM(recommendation_date) <> ''
AND STR_TO_DATE(recommendation_date, '%Y-%m-%d') IS NULL;

SELECT COUNT(*) AS total_recommendations
FROM recommendation_logs_cleaned;

-- joins
SELECT COUNT(*) AS unmatched_users
FROM watch_history_cleaned w
LEFT JOIN users_cleaned u
ON w.user_id = u.user_id
WHERE u.user_id IS NULL;

SELECT COUNT(DISTINCT w.user_id) AS unmatched_user_ids
FROM watch_history_cleaned w
LEFT JOIN users_cleaned u
ON w.user_id = u.user_id
WHERE u.user_id IS NULL;

SELECT COUNT(DISTINCT user_id) AS unique_users
FROM users_cleaned;

SELECT COUNT(DISTINCT w.user_id) AS unmatched_in_original
FROM watch_history_cleaned w
LEFT JOIN users u
ON w.user_id = u.user_id
WHERE u.user_id IS NULL;

SELECT COUNT(DISTINCT w.movie_id) AS unmatched_movie_ids
FROM watch_history_cleaned w
LEFT JOIN movies_cleaned m
ON w.movie_id = m.movie_id
WHERE m.movie_id IS NULL;
SELECT COUNT(DISTINCT r.user_id) AS unmatched_review_users
FROM reviews_cleaned r
LEFT JOIN users_cleaned u
ON r.user_id = u.user_id
WHERE u.user_id IS NULL;
SELECT COUNT(DISTINCT r.movie_id) AS unmatched_review_movies
FROM reviews_cleaned r
LEFT JOIN movies_cleaned m
ON r.movie_id = m.movie_id
WHERE m.movie_id IS NULL;

SELECT COUNT(DISTINCT s.user_id) AS unmatched_search_users
FROM search_logs_cleaned s
LEFT JOIN users_cleaned u
ON s.user_id = u.user_id
WHERE u.user_id IS NULL;


SELECT COUNT(DISTINCT r.user_id) AS unmatched_recommendation_users
FROM recommendation_logs_cleaned r
LEFT JOIN users_cleaned u
ON r.user_id = u.user_id
WHERE u.user_id IS NULL;


SELECT COUNT(DISTINCT r.movie_id) AS unmatched_movies
FROM recommendation_logs_cleaned r
LEFT JOIN movies_cleaned m
ON r.movie_id = m.movie_id
WHERE m.movie_id IS NULL;


SELECT
    u.user_id,
    u.country,
    m.title,
    m.genre_primary,
    w.watch_duration_minutes,
    w.watch_date
FROM watch_history_cleaned w
INNER JOIN users_cleaned u
    ON w.user_id = u.user_id
INNER JOIN movies_cleaned m
    ON w.movie_id = m.movie_id
LIMIT 20;



SELECT
    u.user_id,
    u.country,
    w.movie_id,
    w.watch_duration_minutes
FROM users_cleaned u
LEFT JOIN watch_history_cleaned w
    ON u.user_id = w.user_id
LIMIT 20;


-- udf

DELIMITER //

CREATE FUNCTION rating_category(rating DECIMAL(3,1))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    RETURN CASE
        WHEN rating >= 8 THEN 'Excellent'
        WHEN rating >= 6 THEN 'Good'
        WHEN rating >= 1 THEN 'Average'
        ELSE 'Not Rated'
    END;
END //

SELECT
    title,
    imdb_rating,
    rating_category(
        CASE
            WHEN TRIM(imdb_rating) = '' THEN NULL
            WHEN CAST(imdb_rating AS DECIMAL(3,1)) = 0 THEN NULL
            ELSE CAST(imdb_rating AS DECIMAL(3,1))
        END
    ) AS rating_category
FROM movies_cleaned
LIMIT 20;

-- 2
DELIMITER //

CREATE FUNCTION minutes_to_hours(minutes_watched DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN minutes_watched / 60;
END //

DELIMITER ;


SELECT
    user_id,
    watch_duration_minutes,
    minutes_to_hours(
        CAST(NULLIF(TRIM(watch_duration_minutes), '') AS DECIMAL(10,2))
    ) AS watch_hours
FROM watch_history_cleaned
LIMIT 20;


DELIMITER //

CREATE PROCEDURE get_movies_by_genre(
    IN genre_name VARCHAR(100)
)
BEGIN
    SELECT
        movie_id,
        title,
        genre_primary,
        release_year,
        imdb_rating
    FROM movies_cleaned
    WHERE genre_primary = genre_name;
END //

DELIMITER ;


CALL get_movies_by_genre('Comedy');
-- 2

DELIMITER //

CREATE PROCEDURE get_user_watch_summary(
    IN input_user_id VARCHAR(50)
)
BEGIN
    SELECT
        user_id,
        COUNT(*) AS total_sessions,
        SUM(
            CAST(NULLIF(TRIM(watch_duration_minutes), '') AS DECIMAL(10,2))
        ) AS total_watch_minutes,
        ROUND(
            SUM(
                CAST(NULLIF(TRIM(watch_duration_minutes), '') AS DECIMAL(10,2))
            ) / 60, 2
        ) AS total_watch_hours
    FROM watch_history_cleaned
    WHERE user_id = input_user_id
    GROUP BY user_id;
END //

DELIMITER ;

CALL get_user_watch_summary('user_00441');

-- Find the top 10 most-watched movies
SELECT
    m.movie_id,
    m.title,
    COUNT(w.session_id) AS total_views
FROM watch_history_cleaned w
INNER JOIN movies_cleaned m
    ON w.movie_id = m.movie_id
GROUP BY
    m.movie_id,
    m.title
ORDER BY total_views DESC
LIMIT 10;


-- Find the most popular genres
SELECT
    m.genre_primary,
    COUNT(w.session_id) AS total_views
FROM watch_history_cleaned w
INNER JOIN movies_cleaned m
    ON w.movie_id = m.movie_id
GROUP BY m.genre_primary
ORDER BY total_views DESC;

-- Calculate average IMDb rating by genre
SELECT
    genre_primary,
    ROUND(AVG(CAST(NULLIF(TRIM(imdb_rating), '') AS DECIMAL(3,1))), 2)
        AS average_rating
FROM movies_cleaned
WHERE imdb_rating IS NOT NULL
  AND TRIM(imdb_rating) <> ''
GROUP BY genre_primary
ORDER BY average_rating DESC;
-- Find the top 10 countries by user count
SELECT
    country,
    COUNT(DISTINCT user_id) AS total_users
FROM users_cleaned
GROUP BY country
ORDER BY total_users DESC
LIMIT 10;

-- Calculate average watch time by device
SELECT
    device_type,
    ROUND(
        AVG(CAST(NULLIF(TRIM(watch_duration_minutes), '') AS DECIMAL(10,2))),
        2
    ) AS average_watch_minutes,
    COUNT(*) AS total_sessions
FROM watch_history_cleaned
GROUP BY device_type
ORDER BY average_watch_minutes DESC;
-- Analyze users by subscription plan
SELECT
    subscription_plan,
    COUNT(DISTINCT user_id) AS total_users,
    ROUND(AVG(CAST(NULLIF(TRIM(monthly_spend), '') AS DECIMAL(10,2))), 2)
        AS average_monthly_spend
FROM users_cleaned
GROUP BY subscription_plan
ORDER BY total_users DESC;
SELECT
    search_query,
    COUNT(*) AS total_searches,
    ROUND(
        AVG(CAST(NULLIF(TRIM(search_duration_seconds), '') AS DECIMAL(10,2))),
        2
    ) AS average_search_duration
FROM search_logs_cleaned
WHERE search_query IS NOT NULL
  AND TRIM(search_query) <> ''
GROUP BY search_query
ORDER BY total_searches DESC
LIMIT 10;