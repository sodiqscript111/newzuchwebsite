-- Colours a product comes in, as a JSON array of { "name": "Black", "hex": "#000000" }.
ALTER TABLE products ADD COLUMN colors TEXT NOT NULL DEFAULT '[]';

-- The original price shown slashed next to `price` while a product is on sale. NULL when not on sale.
ALTER TABLE products ADD COLUMN compare_at_price INTEGER;

-- The colour the customer picked for an order line, by name.
ALTER TABLE order_items ADD COLUMN color TEXT;
