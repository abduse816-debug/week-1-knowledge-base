INSERT INTO
    users (username, email)
VALUES ('amina', 'amina@example.com'),
    ('brian', 'brian@example.com'),
    ('chao', 'chao@example.com'),
    ('diana', 'diana@example.com'),
    ('eli', 'eli@example.com');

INSERT INTO
    categories (name, description)
VALUES (
        'Python',
        'Python programming guides'
    ),
    (
        'Django',
        'Django development and configuration'
    ),
    (
        'PostgreSQL',
        'Database design and PostgreSQL guides'
    ),
    (
        'APIs',
        'API development and authentication'
    ),
    (
        'Testing',
        'Testing practices and tools'
    );

INSERT INTO
    tags (name)
VALUES ('python'),
    ('django'),
    ('postgresql'),
    ('sql'),
    ('api'),
    ('authentication'),
    ('testing'),
    ('database-design'),
    ('security'),
    ('best-practices');

INSERT INTO
    documents (
        user_id,
        category_id,
        title,
        content,
        is_published
    )
VALUES (
        1,
        1,
        'Python Variables and Data Types',
        'A guide to strings, numbers, booleans, and variables in Python.',
        TRUE
    ),
    (
        2,
        1,
        'Python Functions',
        'How to define reusable functions and pass arguments in Python.',
        TRUE
    ),
    (
        3,
        1,
        'Python Error Handling',
        'Use try and except blocks to handle errors safely.',
        TRUE
    ),
    (
        4,
        2,
        'Django Project Structure',
        'An overview of apps, settings, URLs, and project files.',
        TRUE
    ),
    (
        5,
        2,
        'Django Models',
        'Define database tables using Django model classes.',
        TRUE
    ),
    (
        1,
        2,
        'Django Views',
        'Handle web requests and return responses with Django views.',
        TRUE
    ),
    (
        2,
        2,
        'Django Authentication',
        'Configure login, logout, and user permissions in Django.',
        TRUE
    ),
    (
        3,
        3,
        'PostgreSQL Tables',
        'Create relational tables with suitable data types and constraints.',
        TRUE
    ),
    (
        4,
        3,
        'Primary and Foreign Keys',
        'Use keys to identify rows and enforce table relationships.',
        TRUE
    ),
    (
        5,
        3,
        'Database Normalization',
        'Organize relational data to reduce duplication.',
        TRUE
    ),
    (
        1,
        3,
        'Useful SQL Joins',
        'Combine related rows with INNER JOIN and LEFT JOIN.',
        TRUE
    ),
    (
        2,
        4,
        'REST API Basics',
        'Learn resources, HTTP methods, status codes, and JSON responses.',
        TRUE
    ),
    (
        3,
        4,
        'API Authentication',
        'Protect API endpoints with an authentication strategy.',
        TRUE
    ),
    (
        4,
        4,
        'Input Validation',
        'Validate incoming API data before storing or processing it.',
        TRUE
    ),
    (
        5,
        5,
        'Writing Unit Tests',
        'Test small units of application behavior with clear assertions.',
        TRUE
    ),
    (
        1,
        5,
        'Testing Django Views',
        'Check view responses, permissions, and expected page content.',
        TRUE
    ),
    (
        2,
        5,
        'Testing Database Code',
        'Test data access behavior while keeping tests repeatable.',
        TRUE
    ),
    (
        3,
        1,
        'Python Virtual Environments',
        'Keep each Python project dependencies isolated.',
        TRUE
    ),
    (
        4,
        3,
        'Database Indexes',
        'Use indexes to speed up common database lookups.',
        TRUE
    ),
    (
        5,
        4,
        'API Security Checklist',
        'Review authentication, validation, and safe error responses.',
        TRUE
    );

INSERT INTO
    document_tags (document_id, tag_id)
VALUES (1, 1),
    (1, 10),
    (2, 1),
    (2, 10),
    (3, 1),
    (3, 9),
    (4, 2),
    (4, 10),
    (5, 2),
    (5, 8),
    (6, 2),
    (6, 5),
    (7, 2),
    (7, 6),
    (8, 3),
    (8, 4),
    (9, 3),
    (9, 8),
    (10, 8),
    (10, 10),
    (11, 4),
    (11, 3),
    (12, 5),
    (12, 10),
    (13, 5),
    (13, 6),
    (14, 5),
    (14, 9),
    (15, 7),
    (15, 10),
    (16, 7),
    (16, 2),
    (17, 7),
    (17, 3),
    (18, 1),
    (18, 10),
    (19, 3),
    (19, 4),
    (20, 5),
    (20, 9);