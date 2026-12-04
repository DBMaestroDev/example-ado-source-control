CREATE OR REPLACE FUNCTION public.fn_age_years(p_birth_date date, p_as_of date DEFAULT CURRENT_DATE)
 RETURNS integer
 LANGUAGE sql
 IMMUTABLE
AS $function$
-- R6-A change
-- DEMO-204 (Ben): a birth date after the as-of date returns NULL
-- user 3 makes another comment please!
    SELECT CASE
-- another user3 comment task5
-- user4 makes a conflict line
             WHEN p_birth_date IS NULL OR p_birth_date > p_as_of THEN NULL
             ELSE date_part('year', age(p_as_of, p_birth_date))::integer
           END;
$function$; 