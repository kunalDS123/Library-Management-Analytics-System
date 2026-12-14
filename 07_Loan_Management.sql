SELECT CURRENT_DATABASE();

CREATE TABLE public.loans (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    membership_id BIGINT NOT NULL,
    physical_copy_id BIGINT NOT NULL,
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'Issued',
    renewal_count INTEGER NOT NULL DEFAULT 0
        CHECK (renewal_count >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_loans_memberships
        FOREIGN KEY (membership_id)
        REFERENCES public.memberships(id),

    CONSTRAINT fk_loans_physical_copies
        FOREIGN KEY (physical_copy_id)
        REFERENCES public.physical_copies(id),

    CONSTRAINT chk_loans_due_date
        CHECK (due_date >= issue_date),

    CONSTRAINT chk_loans_return_date
        CHECK (return_date >= issue_date),

    CONSTRAINT chk_loans_status
        CHECK (status IN ('Issued', 'Returned', 'Lost')),

    CONSTRAINT chk_loans_return_status
        CHECK (
            (status = 'Returned' AND return_date IS NOT NULL)
            OR
            (status IN ('Issued', 'Lost') AND return_date IS NULL)
        )
);

CREATE UNIQUE INDEX uq_loans_active_copy
ON public.loans (physical_copy_id)
WHERE status = 'Issued';

SELECT * FROM public.loans;

SELECT indexname, indexdef
FROM pg_indexes
WHERE schemaname = 'public'
    AND tablename = 'loans';



	



