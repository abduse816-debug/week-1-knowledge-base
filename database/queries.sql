-- 1. Count documents created by each user, including users with none.
SELECT u.username, COUNT(d.id) AS document_count
FROM users AS u
    LEFT JOIN documents AS d ON d.user_id = u.id
GROUP BY
    u.id,
    u.username
ORDER BY document_count DESC, u.username;

-- 2. Count documents in each category, including empty categories.
SELECT c.name AS category, COUNT(d.id) AS document_count
FROM categories AS c
    LEFT JOIN documents AS d ON d.category_id = c.id
GROUP BY
    c.id,
    c.name
ORDER BY document_count DESC, c.name;

-- 3. Show the most frequently used tags.
SELECT t.name AS tag, COUNT(dt.document_id) AS usage_count
FROM tags AS t
    LEFT JOIN document_tags AS dt ON dt.tag_id = t.id
GROUP BY
    t.id,
    t.name
ORDER BY usage_count DESC, t.name;

-- 4. Find users who have created more than three documents.
SELECT u.username, COUNT(d.id) AS document_count
FROM users AS u
    JOIN documents AS d ON d.user_id = u.id
GROUP BY
    u.id,
    u.username
HAVING
    COUNT(d.id) > 3
ORDER BY document_count DESC, u.username;

-- 5. Count published documents associated with each tag.
SELECT
    t.name AS tag,
    COUNT(DISTINCT d.id) AS published_document_count
FROM
    tags AS t
    LEFT JOIN document_tags AS dt ON dt.tag_id = t.id
    LEFT JOIN documents AS d ON d.id = dt.document_id
    AND d.is_published = TRUE
GROUP BY
    t.id,
    t.name
ORDER BY published_document_count DESC, t.name;