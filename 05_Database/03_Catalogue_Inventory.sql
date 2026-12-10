SELECT CURRENT_DATABASE();

CREATE TABLE public.editions(
	id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	isbn13 VARCHAR(13) UNIQUE CHECK(isbn13 ~ '^[0-9]{13}$'),
	title VARCHAR(500) NOT NULL,
	publisher_id BIGINT,
	publication_year INTEGER CHECK(publication_year > 0),
	language_code VARCHAR(10),
	description TEXT,

	CONSTRAINT fk_edition_publisher
	FOREIGN KEY (publisher_id)
	REFERENCES public.publishers(id)
);


SELECT  
	column_name,
	data_type,
	character_maximum_length,
	is_nullable,
	is_identity,
	identity_generation
FROM information_schema.columns
WHERE table_schema = 'public'
	AND table_name = 'editions'
ORDER BY ordinal_position;


-- ***********----------------------------------------------------*************


CREATE TABLE public.edition_authors (
    edition_id BIGINT,
    author_id BIGINT,

    CONSTRAINT fk_edition_authors_editions
        FOREIGN KEY (edition_id)
        REFERENCES public.editions(id),

    CONSTRAINT fk_edition_authors_authors
        FOREIGN KEY (author_id)
        REFERENCES public.authors(id),

    CONSTRAINT pk_edition_authors
        PRIMARY KEY (edition_id, author_id)
);

SELECT 
	constraint_name,
	constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
	AND table_name = 'edition_authors'
ORDER BY constraint_type;


SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
    AND table_name = 'edition_authors'
ORDER BY ordinal_position;

-- ***********----------------------------------------------------*************

CREATE TABLE public.edition_categories(
	edition_id BIGINT,
	category_id BIGINT,

	CONSTRAINT fk_edition_categories_editions
	FOREIGN KEY (edition_id)
	REFERENCES public.editions(id),

	CONSTRAINT fk_edition_categories_categories
	FOREIGN KEY (category_id)
	REFERENCES public.categories(id),

	CONSTRAINT pk_edition_categories
	PRIMARY KEY(edition_id, category_id)
);


SELECT 
	constraint_name,
	constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
	AND table_name = 'edition_categories'
ORDER BY constraint_type;


-- ***********----------------------------------------------------*************


CREATE TABLE public.physical_copies(
	id BIGINT GENERATED ALWAYS AS IDENTITY,
	edition_id BIGINT NOT NULL,
	branch_id BIGINT NOT NULL,
	accession_number VARCHAR(50) NOT NULL UNIQUE,
	barcode VARCHAR(50) UNIQUE,
	shelf_location VARCHAR(50),
	acquisition_date DATE NOT NULL DEFAULT CURRENT_DATE,
	acquisition_cost NUMERIC(10,2) CHECK(acquisition_cost >= 0),
	status VARCHAR(20) NOT NULL DEFAULT 'Available'
	CHECK( status IN(
				'Available',
				'Issued',
				'Reserved',
				'Damaged',
				'Lost',
				'Withdrawn'
				)),

	CONSTRAINT fk_physical_copies_editions
	FOREIGN KEY (edition_id)
	REFERENCES public.editions(id),

	CONSTRAINT fk_physical_copies_branches
	FOREIGN KEY (branch_id)
	REFERENCES public.branches(id),

	CONSTRAINT pk_physical_copies
	PRIMARY KEY (id)
);

SELECT 
	column_name,
	data_type,
	character_maximum_length,
	numeric_precision,
	numeric_scale,
	is_nullable,
	column_default,
	is_identity
FROM information_schema.columns
WHERE table_schema = 'public'
	AND table_name = 'physical_copies' 
Order BY ordinal_position;

SELECT 
	constraint_name,
	constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
	AND table_name = 'physical_copies'
ORDER BY constraint_type;

-- ***********----------------------------------------------------*************


SELECT 
	table_name
FROM information_schema.tables
WHERE table_schema = 'public'     
	AND table_type = 'BASE TABLE'
ORDER BY table_name









