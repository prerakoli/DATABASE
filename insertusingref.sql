INSERT INTO customers
(customer_id, customer_name, invoice_address)
SELECT 11,'PRERAK OLI',REF(b)
FROM bill_addresses b
WHERE b.street='21 BOUDDHA MARG';

INSERT INTO customers
(customer_id, customer_name, invoice_address)
SELECT 12,'ANITA GURUNG',REF(b)
FROM bill_addresses b
WHERE b.street='8 CHABAHIL ROAD';

INSERT INTO customers
(customer_id, customer_name, invoice_address)
SELECT 13,'BIPESH MAHARJAN',REF(b)
FROM bill_addresses b
WHERE b.street='45 OXFORD STREET';

INSERT INTO customers
(customer_id, customer_name, invoice_address)
SELECT 14,'SUNITA TAMANG',REF(b)
FROM bill_addresses b
WHERE b.street='63 MAPLE AVENUE';

INSERT INTO customers
(customer_id, customer_name, invoice_address)
SELECT 15,'ROSHAN SHRESTHA',REF(b)
FROM bill_addresses b
WHERE b.street='17 THAMEL CHOWK';

COMMIT;

SELECT * FROM customers;
