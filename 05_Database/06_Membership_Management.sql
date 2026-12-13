SELECT CURRENT_DATABASE();

CREATE TABLE public.membership_plans(
	id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	code VARCHAR(20) NOT NULL UNIQUE,
	name VARCHAR(100) NOT NULL UNIQUE,
	description TEXT,
	is_active BOOLEAN NOT NULL DEFAULT TRUE,
	created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO public.membership_plans (
	code,
	name,
	description
)
VALUES
	('FREE', 'Free', '9Basic library membership'),
	('STD', 'Standard', 'Standard library membership'),
	('PREM', 'Premium', 'Premium library membership');


SELECT * FROM public.membership_plans 
ORDER BY id;

CREATE TABLE public.membership_plan_versions(
	id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	plan_id BIGINT NOT NULL,
	version_number INTEGER NOT NULL CHECK(version_number > 0),
	annual_fee NUMERIC(10,2) NOT NULL CHECK(annual_fee >= 0),
	max_active_loans INTEGER NOT NULL CHECK(max_active_loans > 0 ),
	loan_duration_days INTEGER NOT NULL CHECK(loan_duration_days > 0 ),
	validity_days INTEGER NOT NULL CHECK(validity_days > 0 ),
	effective_from DATE NOT NULL DEFAULT CURRENT_DATE,
	effective_to DATE,

	CONSTRAINT fk_membership_plan_versions_membership_plans
	FOREIGN KEY (plan_id)
	REFERENCES public.membership_plans(id),

	CONSTRAINT uq_plan_version
		UNIQUE(plan_id, version_number),

	CONSTRAINT chk_plan_version_dates
	CHECK (effective_to >= effective_from)
);


SELECT id, code, name
FROM public.membership_plans
ORDER BY id;

INSERT INTO public.membership_plan_versions(
	plan_id,
    version_number,
    annual_fee,
    max_active_loans,
    loan_duration_days,
    validity_days
)
VALUES
	(1,1,0,2,7,365),
	(2,1,499,4,14,365),
	(3,1,999,8,30,365)
	;

SELECT * FROM public.membership_plan_versions


CREATE TABLE public.members(
	id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	member_code VARCHAR(30) NOT NULL UNIQUE,
	first_name VARCHAR(100) NOT NULL,
	last_name VARCHAR(100) NOT NULL,
	email VARCHAR(255) UNIQUE,
	phone VARCHAR(15),
	date_of_birth DATE,
	address TEXT,
	registration_branch_id BIGINT NOT NULL,
	registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
	is_active BOOLEAN NOT NULL DEFAULT TRUE,
	created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

	CONSTRAINT fk_member_branches
		FOREIGN KEY (registration_branch_id)
		REFERENCES public.branches(id)	
);


INSERT INTO public.members (
    member_code,
    first_name,
    last_name,
    registration_branch_id
)
VALUES
    ('MEM001', 'Aarav', 'Patel', 1),
    ('MEM002', 'Diya', 'Shah', 1),
    ('MEM003', 'Rohan', 'Mehta', 1),
    ('MEM004', 'Priya', 'Joshi', 2),
    ('MEM005', 'Neha', 'Desai', 2);


SELECT *
FROM public.members
ORDER BY id;
	
SELECT
    m.id,
    m.member_code,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    b.name AS branch_name,
    m.is_active
FROM public.members AS m
INNER JOIN public.branches AS b
    ON m.registration_branch_id = b.id
ORDER BY m.id;

--   ----------------------------------------


CREATE TABLE public.memberships (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id BIGINT NOT NULL,
    plan_version_id BIGINT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    agreed_fee NUMERIC(10,2) NOT NULL
        CHECK (agreed_fee >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_memberships_members
        FOREIGN KEY (member_id)
        REFERENCES public.members(id),

    CONSTRAINT fk_memberships_plan_versions
        FOREIGN KEY (plan_version_id)
        REFERENCES public.membership_plan_versions(id),

    CONSTRAINT chk_memberships_dates
        CHECK (end_date >= start_date),

    CONSTRAINT chk_memberships_status
        CHECK (status IN (
            'Active',
            'Expired',
            'Cancelled',
            'Suspended'
        ))
);


INSERT INTO public.memberships (
    member_id,
    plan_version_id,
    start_date,
    end_date,
    agreed_fee,
    status
)
VALUES
    (1, 2, CURRENT_DATE, CURRENT_DATE + 364, 499, 'Active'),
    (2, 1, CURRENT_DATE, CURRENT_DATE + 364, 0, 'Active'),
    (3, 3, CURRENT_DATE, CURRENT_DATE + 364, 999, 'Active'),
    (4, 2, CURRENT_DATE, CURRENT_DATE + 364, 499, 'Active'),
    (5, 1, CURRENT_DATE, CURRENT_DATE + 364, 0, 'Active');






-- Verify member IDs

SELECT
    id,
    member_code,
    first_name,
    last_name
FROM public.members
ORDER BY id;


-- Verify membership plan version IDs

SELECT
    mpv.id AS plan_version_id,
    mp.name AS plan_name,
    mpv.annual_fee,
    mpv.validity_days
FROM public.membership_plan_versions AS mpv
INNER JOIN public.membership_plans AS mp
    ON mpv.plan_id = mp.id
ORDER BY mpv.id;


SELECT * FROM public.memberships;


SELECT
    ms.id AS membership_id,
    m.member_code,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    mp.name AS membership_plan,
    ms.start_date,
    ms.end_date,
    ms.agreed_fee,
    ms.status
FROM public.memberships AS ms

INNER JOIN public.members AS m
    ON ms.member_id = m.id

INNER JOIN public.membership_plan_versions AS mpv
    ON ms.plan_version_id = mpv.id

INNER JOIN public.membership_plans AS mp
    ON mpv.plan_id = mp.id

ORDER BY ms.id;


SELECT  
    COUNT(*) AS total_memberships,
    COUNT(*) FILTER (WHERE agreed_fee = 0) AS free_memberships,
    COUNT(*) FILTER (WHERE agreed_fee > 0) AS paid_memberships,
    SUM(agreed_fee) AS total_agreed_fees
FROM public.memberships;
	