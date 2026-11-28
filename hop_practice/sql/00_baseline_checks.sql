SELECT 'orders_unknown_customer' AS check_name, count(*) AS issue_rows
FROM retail.orders o
LEFT JOIN retail.customers c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL
UNION ALL
SELECT 'orders_unknown_store', count(*)
FROM retail.orders o
LEFT JOIN retail.stores s ON s.store_id = o.store_id
WHERE s.store_id IS NULL
UNION ALL
SELECT 'order_items_unknown_product', count(*)
FROM retail.order_items i
LEFT JOIN retail.products p ON p.product_id = i.product_id
WHERE p.product_id IS NULL
UNION ALL
SELECT 'order_items_unknown_order', count(*)
FROM retail.order_items i
LEFT JOIN retail.orders o ON o.order_id = i.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'inventory_negative_qty', count(*)
FROM retail.inventory
WHERE qty_on_hand < 0
UNION ALL
SELECT 'customers_blank_email', count(*)
FROM retail.customers
WHERE email IS NULL OR btrim(email) = ''
UNION ALL
SELECT 'customers_malformed_email', count(*)
FROM retail.customers
WHERE btrim(email) <> ''
  AND email !~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'
UNION ALL
SELECT 'customers_untrimmed_text', count(*)
FROM retail.customers
WHERE first_name <> btrim(first_name)
   OR last_name  <> btrim(last_name)
   OR city       <> btrim(city)
UNION ALL
SELECT 'customers_mixed_case_names', count(*)
FROM retail.customers
WHERE first_name <> initcap(first_name)
   OR last_name  <> initcap(last_name)
UNION ALL
SELECT 'customers_blank_tier', count(*)
FROM retail.customers
WHERE loyalty_tier IS NULL OR btrim(loyalty_tier) = ''
UNION ALL
SELECT 'shipments_unknown_order', count(*)
FROM retail.shipments s
LEFT JOIN retail.orders o ON o.order_id = s.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'shipments_missing_weight', count(*)
FROM retail.shipments
WHERE weight_kg IS NULL
UNION ALL
SELECT 'shipments_missing_pincode', count(*)
FROM retail.shipments
WHERE dest_pincode IS NULL;