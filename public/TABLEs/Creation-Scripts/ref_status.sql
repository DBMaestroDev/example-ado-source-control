CREATE TABLE public.ref_status (
    status_id integer NOT NULL,
    status_name character varying(50) NOT NULL,
    sort_order integer NOT NULL
);


ALTER TABLE ONLY public.ref_status
    ADD CONSTRAINT ref_status_pkey PRIMARY KEY (status_id);