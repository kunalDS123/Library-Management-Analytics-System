CREATE TABLE public.branches (
	id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	code VARCHAR(20) NOT NULL UNIQUE,
	name VARCHAR(150) NOT NULL,
	address TEXT,
	is_active BOOLEAN NOT NULL DEFAULT TRUE
);

-- --------------------------------

SELECT
	column_name,
	data_type,
	is_nullable,
	column_default,
	is_identity
FROM information_schema.columns
WHERE table_schema = 'public'
	AND table_name  = 'branches'
ORDER BY ordinal_position;

-- --------------------------------

INSERT INTO public.branches
	(code,name,address,is_active)
VALUES
	('BR001','Central Library', 'Ahmedabad Gujrat', TRUE),
	('BR002','West Zone Library', 'Ahmedabad Gujrat', TRUE),
	('BR003','Central Library', 'Ahmedabad Gujrat', TRUE);

-- --------------------------------

SELECT * FROM public.branches
Order BY id;

-- --------------------------------

UPDATE public.branches 
	SET 
		name = 'East Zone Library',
		is_active = FALSE
WHERE code = 'BR003';

-- --------------------------------

UPDATE public.branches
SET address = 'Ahmedabad, Gujarat'
WHERE address = 'Ahmedabad Gujrat';

-- --------------------------------

SELECT * 
FROM public.branches
Order BY id;

-- --------------------------------



-- 1. Display only active branches.
SELECT * FROM public.branches
WHERE is_active = TRUE;

SELECT *
FROM public.branches
WHERE is_active;


-- 2. Display only inactive branches.
SELECT * FROM public.branches
WHERE is_active = FALSE;

SELECT *
FROM public.branches
WHERE NOT is_active;


-- 3. Count the total number of branches.
SELECT COUNT(*) AS total_branches 
FROM public.branches;

-- --------------------------------

-- GROUP BY
-- Count branches based on their active status.
SELECT
    is_active,
    COUNT(*) AS total_branches
FROM public.branches
GROUP BY is_active
ORDER BY total_branches DESC;

-- --------------------------------

-- CASE WHEN
-- Convert Boolean values into meaningful business labels.

SELECT 
	code,
	name,
	CASE
		WHEN is_active = TRUE THEN 'Active'
		ELSE 'Inactive'
	END AS branch_status
FROM public.branches;

-- --------------------------------

-- Conditional aggregation
SELECT 
	COUNT(*) AS total_branches,
	COUNT(*) FILTER (WHERE is_active) AS active_branches,
	COUNT(*) FILTER (WHERE NOT is_active) AS inactive_branches
FROM public.branches;

-- --------------------------------

-- Write the following queries independently:
-- 1. Display only the branch code and branch name.
SELECT code,name FROM public.branches;


-- 2. Display all branches in alphabetical order by name.
SELECT * 
FROM public.branches
ORDER BY name;

-- 3. Find branches whose names contain the word Zone. Hint: LIKE.
SELECT * FROM public.branches
WHERE name LIKE '%Zone%';


-- 4. Display branches with the label Operational for active branches and Closed for inactive branches.
SELECT *,
	CASE
		WHEN is_active = TRUE THEN 'Operationl'
		ELSE 'Closed'
	END AS branch_status
FROM public.branches;


-- 5. Calculate the percentage of active branches. Expected: 66.67%.

SELECT 
	ROUND(COUNT(CASE WHEN is_active = TRUE THEN 1 END)* 100.0 / NULLIF(COUNT(*),2)) AS active_percentage
FROM public.branches;







