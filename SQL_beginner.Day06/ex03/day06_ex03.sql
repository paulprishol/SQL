CREATE UNIQUE INDEX idx_person_discounts_unique ON person_discounts USING Btree(person_id, pizzeria_id);

SET enable_seqscan = OFF;
EXPLAIN ANALYSE
	SELECT * FROM person_discounts
	ORDER BY person_id, pizzeria_id;