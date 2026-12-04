CREATE OR REPLACE FUNCTION public.fn_annual_salary(p_monthly numeric, p_months integer DEFAULT 12)
 RETURNS numeric
 LANGUAGE plpgsql
 IMMUTABLE
AS $function$
-- R6-B change
-- user4 makes a comment
BEGIN
    IF p_monthly IS NULL THEN
        RETURN NULL;
    END IF;
    IF p_monthly < 0 THEN
        RAISE EXCEPTION 'monthly salary cannot be negative: %', p_monthly;
    END IF;
    IF p_months > 12 THEN  -- DEMO-105 (Ana): at most one year
        RAISE EXCEPTION 'months cannot exceed 12: %', p_months;
    END IF;
    IF p_months <= 0 THEN
        RAISE EXCEPTION 'months must be positive: %', p_months;
    END IF;
    RETURN round(p_monthly * p_months, 0);  -- DEMO-104 (Ana): whole currency units
END;
$function$;