SELECT CURRENT_DATABASE();

INSERT INTO public.authors(name)
VALUES ('James Clear'),
		('Cal Newport'),
		('Morgan Housel'),
		('Robert C. Martin'),
		('Wes McKinney');

INSERT INTO public.publishers(name)
VALUES ('Avery'),
		('Grand Central Publishing'),
		('Harriman House'),
		('Prentice Hall'),
		('O''Reilly Media');

INSERT INTO public.categories(name)
VALUES ('Self Development'),
		('Productivity'),
		('Finance'),
		('Programming'),
		('Data Analytics'),
		('Technology');

-- ***********----------------------------------------------------*************


-- Display all authors
SELECT * FROM public.authors
ORDER BY id;

-- Display all publishers
SELECT * FROM public.publishers
ORDER BY id;

-- Display all categories
SELECT * FROM public.categories
ORDER BY id;

-- Count total authors
SELECT COUNT(*) AS total_authors
FROM public.authors;

-- Count total publishers
SELECT COUNT(*) AS total_publishers
FROM public.publishers;

-- Count total categories
SELECT COUNT(*) AS total_categories
FROM public.categories;

-- retrieve all three counts in a single output row
SELECT 
	(SELECT COUNT(*) FROM public.authors)
		AS total_authors,
	(SELECT COUNT(*) FROM public.publishers)
		AS total_publishers,
	(SELECT COUNT(*) FROM public.categories)
		AS total_categories;

-- ***********----------------------------------------------------*************


-- ============================================
-- BOOK EDITIONS - DATA INSERTION
-- ============================================

SELECT CURRENT_DATABASE();

INSERT INTO public.editions (
    isbn13,
    title,
    publisher_id,
    publication_year,
    language_code,
    description
)
VALUES
    ('9780735211292', 'Atomic Habits', 1, 2018, 'en', NULL),
    ('9781455586691', 'Deep Work', 2, 2016, 'en', NULL),
    ('9780857197689', 'The Psychology of Money', 3, 2020, 'en', NULL),
    ('9780132350884', 'Clean Code', 4, 2008, 'en', NULL),
    ('9781098104030', 'Python for Data Analysis', 5, 2022, 'en', NULL);


-- ============================================
-- DATA VALIDATION
-- ============================================

-- 1. Display all book editions.

SELECT *
FROM public.editions
ORDER BY id;


-- 2. Count the total number of editions.

SELECT COUNT(*) AS total_editions
FROM public.editions;


-- 3. Display books published after 2015.

SELECT *
FROM public.editions
WHERE publication_year > 2015;


-- 4. Display books published between 2015 and 2020.

SELECT *
FROM public.editions
WHERE publication_year BETWEEN 2015 AND 2020;


-- 5. Display books in descending order of publication year.

SELECT *
FROM public.editions
ORDER BY publication_year DESC;


-- ============================================
-- VALIDATE IDS FOR JUNCTION TABLES
-- ============================================

-- Edition IDs

SELECT id, title
FROM public.editions
ORDER BY id;


-- Author IDs

SELECT id, name
FROM public.authors
ORDER BY id;


-- Category IDs

SELECT id, name
FROM public.categories
ORDER BY id;


-- ============================================
-- MASTER AND CATALOGUE DATA SUMMARY
-- ============================================


SELECT
    (SELECT COUNT(*) FROM public.editions)
        AS total_editions,
    (SELECT COUNT(*) FROM public.authors)
        AS total_authors,
    (SELECT COUNT(*) FROM public.categories)
        AS total_categories;




SELECT * FROM public.edition_authors

INSERT INTO public.edition_authors (
    edition_id,
    author_id
)
VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5);

SELECT * FROM public.edition_categories


INSERT INTO public.edition_categories (
    edition_id,
    category_id
)
VALUES
    (1, 1),
    (1, 2),
    (2, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (4, 6),
    (5, 4),
    (5, 5),
    (5, 6);


SELECT id, code, name, is_active
FROM public.branches
ORDER BY id;

SELECT * FROM public.physical_copies


INSERT INTO public.physical_copies (
    edition_id,
    branch_id,
    accession_number,
    barcode,
    shelf_location,
    acquisition_cost,
    status
)
VALUES
    -- Central Library
    (1, 1, 'ACC001', 'BC001', 'A-01', 499.00, 'Available'),
    (1, 1, 'ACC002', 'BC002', 'A-01', 499.00, 'Available'),
    (1, 1, 'ACC003', 'BC003', 'A-01', 499.00, 'Available'),
    (2, 1, 'ACC004', 'BC004', 'A-02', 450.00, 'Available'),
    (2, 1, 'ACC005', 'BC005', 'A-02', 450.00, 'Available'),
    (3, 1, 'ACC006', 'BC006', 'B-01', 399.00, 'Available'),
    (3, 1, 'ACC007', 'BC007', 'B-01', 399.00, 'Available'),
    (4, 1, 'ACC008', 'BC008', 'C-01', 650.00, 'Available'),
    (5, 1, 'ACC009', 'BC009', 'C-02', 850.00, 'Available'),
    (5, 1, 'ACC010', 'BC010', 'C-02', 850.00, 'Available'),

    -- West Zone Library
    (1, 2, 'ACC011', 'BC011', 'A-01', 499.00, 'Available'),
    (2, 2, 'ACC012', 'BC012', 'A-02', 450.00, 'Available'),
    (3, 2, 'ACC013', 'BC013', 'B-01', 399.00, 'Available'),
    (4, 2, 'ACC014', 'BC014', 'C-01', 650.00, 'Available'),
    (5, 2, 'ACC015', 'BC015', 'C-02', 850.00, 'Available');




-- Display all physical copies
SELECT *
FROM public.physical_copies
ORDER BY id;

-- Count total physical copies
SELECT COUNT(*) AS total_physical_copies
FROM public.physical_copies;

-- Count physical copies by branch
SELECT
    branch_id,
    COUNT(*) AS total_copies
FROM public.physical_copies
GROUP BY branch_id
ORDER BY branch_id;


