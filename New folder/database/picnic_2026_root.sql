CREATE TABLE public.picnic_TCS_root
(
    id serial NOT NULL,
    bus_source_coordinates numeric [] NULL,
    bus_source_name varchar(255) NULL,
    picnic_spot numeric [] NULL,
    picnic_spot_name character varying(255) NULL,
    picnic_price_per_person numeric(10, 2) NULL,
    payment_status jsonb NULL DEFAULT '{}'::jsonb,
    created_at timestamp without time zone NULL DEFAULT now(),
    updated_at timestamp without time zone NULL DEFAULT now(),
    CONSTRAINT picnic_2026_root_pkey PRIMARY KEY(id)
) TABLESPACE pg_default;