CREATE TABLE public.cashbook_picnic_2026
(
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    payee text NOT NULL,
    receiver text NOT NULL,
    remarks text NULL,
    amount numeric(12, 2) NOT NULL,
    type character varying(10) NOT NULL,
    from_onsite boolean NOT NULL,
    created_at timestamp WITH time zone NOT NULL DEFAULT now(),
    updated_at timestamp WITH time zone NOT NULL DEFAULT now(),
    CONSTRAINT cashbook_picnic_2026_pkey PRIMARY KEY(id),
    CONSTRAINT cashbook_picnic_2026_type_check CHECK (((type)::text = ANY ((array [
            'income'::character varying,
            'expense'::character varying
          ])::text [])))
) TABLESPACE pg_default;

CREATE TABLE public.notes
(
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    title text NOT NULL,
    content text NULL,
    created_at timestamp WITH time zone NOT NULL DEFAULT timezone('utc'::text, now()),
    updated_at timestamp WITH time zone NOT NULL DEFAULT timezone('utc'::text, now()),
    CONSTRAINT notes_pkey PRIMARY KEY(id)
) TABLESPACE pg_default;

CREATE TABLE public.picnic_TCS
(
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    name character varying(255) NOT NULL,
    location character varying(255) NULL,
    coordinates numeric [] NOT NULL,
    phone_number character varying(20) NOT NULL,
    head_count integer NULL,
    kids_count integer NULL,
    food_type character varying(100) NULL,
    created_at timestamp without time zone NULL DEFAULT now(),
    updated_at timestamp without time zone NULL DEFAULT now(),
    transport_required boolean NULL DEFAULT FALSE,
    CONSTRAINT picnic_2026_pkey PRIMARY KEY(phone_number),
    CONSTRAINT picnic_2026_head_count_check CHECK ((head_count >= 0)),
    CONSTRAINT picnic_2026_kids_count_check CHECK ((kids_count >= 0))
) TABLESPACE pg_default;

CREATE TABLE public.picnic_TCS_root
(
    id serial NOT NULL,
    bus_source_coordinates numeric [] NULL,
    bus_source_name character varying(255) NULL,
    picnic_spot numeric [] NULL,
    picnic_spot_name character varying(255) NULL,
    picnic_price_per_person numeric(10, 2) NULL,
    payment_status jsonb NULL DEFAULT '{}'::jsonb,
    created_at timestamp without time zone NULL DEFAULT now(),
    updated_at timestamp without time zone NULL DEFAULT now(),
    CONSTRAINT picnic_2026_root_pkey PRIMARY KEY(id)
) TABLESPACE pg_default;