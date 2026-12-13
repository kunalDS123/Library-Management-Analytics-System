-- LEFT JOIN ---------------------

-- Books With Publisher Name

SELECT
    e.title,
    p.name AS publisher_name
FROM public.editions AS e
INNER JOIN public.publishers AS p
    ON e.publisher_id = p.id;

-- physical_copies with editions

SELECT
	e.title AS Book_Name,
	pc.accession_number,
	pc.acquisition_cost,
	pc.status
FROM public.editions AS e
INNER JOIN public.physical_copies AS pc
	ON e.id = pc.edition_id;



-- INNER JOIN ---------------------

SELECT 
	b.name AS branch_name,
	COUNT(pc.id) AS total_copies
FROM public.branches AS b
INNER JOIN public.physical_copies AS pc
	ON b.id = pc.branch_id
GROUP BY b.id, b.name
ORDER BY b.id;


SELECT
	b.name AS branch_name,
	COUNT(pc.id) AS total_copies
FROM public.branches AS b
LEFT JOIN public.physical_copies AS pc
	ON b.id = pc.branch_id
GROUP BY b.id, b.name
ORDER BY b.id;


-- Why did we use COUNT(pc.id) instead of COUNT(*)?
-- - COUNT(*) counts all resulting rows, including the unmatched branch row.
-- - COUNT(pc.id) ignores NULL values and correctly returns zero for East Zone Library.



-- Multiple Table JOIN ---------------------

SELECT 
	e.title AS book_title,
	p.name AS publisher_name,
	b.name AS branch_name,
	pc.accession_number,
	pc.status
FROM public.physical_copies AS pc

INNER JOIN public.editions AS e
	ON pc.edition_id = e.id

INNER JOIN public.publishers AS p
	ON e.publisher_id = p.id

INNER JOIN public.branches as b
	ON pc.branch_id = b.id

ORDER BY pc.id;



SELECT 
	e.title AS book_title,
	a.name as author_name
FROM public.edition_authors AS ea

INNER JOIN public.editions AS e
	ON e.id = ea.edition_id

INNER JOIN public.authors AS a
	ON a.id = ea.author_id

ORDER BY e.id;


SELECT 
	COALESCE(e.title , 'Total') AS book_title,
	COUNT(pc.id) AS total_copies,
	SUM(pc.acquisition_cost) AS total_cost
FROM public.physical_copies AS pc

INNER JOIN public.editions AS e
	ON pc.edition_id = e.id
GROUP BY ROLLUP(e.title)
ORDER BY e.title NULLS LAST;

	


