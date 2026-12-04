CREATE TABLE public.ref_country (
    country_code character(2) NOT NULL,
    country_name character varying(100) NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


ALTER TABLE ONLY public.ref_country
    ADD CONSTRAINT ref_country_pkey PRIMARY KEY (country_code);