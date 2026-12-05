 1. tampilkan yg statusnya shipped & completed untuk seluruh order
SELECT 
COUNT(*) AS total_orders
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Complete', 'Shipped');
--- 2. order yang dibuat tgl 1-31 januari 26
SELECT
 order_id,
 created_at,
 num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2026-01-01' AND '2026-01-31'
--- 3. Ringkasan jumlah order per status, hny status jml order lbh dr 1000
 SELECT
  status,
  COUNT(order_id) AS jumlah_order
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
HAVING COUNT(order_id) > 1000
ORDER BY jumlah_order DESC
-- Tampilkan order yang blm dkirim
SELECT
 order_id,
 shipped_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE shipped_at IS NULL;
--- 
SELECT
  order_id,
  num_of_item,
  status
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE num_of_item>3 and status!='Cancelled'
-- status != 'Cancelled'
-- status <> 'Cancelled'
-- status NOT IN ('Cancelled')
