COMMENT ON TABLE person_discounts IS 'Stores customer-specific discounts per pizzeria';
COMMENT ON COLUMN person_discounts.id IS 'Unique discount record identifier';
COMMENT ON COLUMN person_discounts.person_id IS 'Customer receiving the discount';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Pizzeria where discount applies';
COMMENT ON COLUMN person_discounts.discount IS 'Discount percentage 0-100%';