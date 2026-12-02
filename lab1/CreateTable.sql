CREATE TABLE IF NOT EXISTS public."Correspondence"
(
    tracking_number integer NOT NULL,
    correspondence_type_code integer NOT NULL,
    weight numeric(10,2) NOT NULL,
    length numeric(10,2) NOT NULL,
    width numeric(10,2) NOT NULL,
    height numeric(10,2) NOT NULL,
    sender_code integer NOT NULL,
    stamps_amount numeric(10,2) NOT NULL,
    CONSTRAINT "Correspondence_pkey" PRIMARY KEY (tracking_number)
)

CREATE TABLE IF NOT EXISTS public."Reception"
(
    tracking_number integer NOT NULL,
    post_office_code integer NOT NULL,
    acceptance_datetime timestamp with time zone NOT NULL,
    declared_value numeric(10,2),
    total_shipping_cost numeric(10,2) NOT NULL,
    is_paid boolean NOT NULL,
    dispatch_datetime timestamp with time zone,
    CONSTRAINT "Reception_pkey" PRIMARY KEY (tracking_number),
    CONSTRAINT "Reception_tracking_number_fkey" FOREIGN KEY (tracking_number)
        REFERENCES public."Correspondence" (tracking_number) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID
)