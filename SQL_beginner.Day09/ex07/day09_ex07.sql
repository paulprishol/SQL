CREATE OR REPLACE FUNCTION func_minimum(VARIADIC arr NUMERIC[])
RETURNS TABLE (min_value NUMERIC)
AS $$
BEGIN
	RETURN QUERY
	SELECT MIN(val) AS min_value
	FROM UNNEST(arr) AS t(val);
END;
$$ LANGUAGE plpgsql;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);