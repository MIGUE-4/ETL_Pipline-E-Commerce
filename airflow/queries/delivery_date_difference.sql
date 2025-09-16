-- TODO: This query will return a table with two columns; State, and 
-- Delivery_Difference. The first one will have the letters that identify the 
-- states, and the second one the average difference between the estimate 
-- delivery date and the date when the items were actually delivered to the 
-- customer.
-- HINTS:
-- 1. You can use the julianday function to convert a date to a number.
-- 2. You can use the CAST function to convert a number to an integer.
-- 3. You can use the STRFTIME function to convert a order_delivered_customer_date to a string removing hours, minutes and seconds.
-- 4. order_status == 'delivered' AND order_delivered_customer_date IS NOT NULL

SELECT ocd.customer_state  as State, 
AVG(JULIANDAY(STRFTIME('%Y-%m-%d', ood.order_estimated_delivery_date)) 
- JULIANDAY(ood.order_delivered_customer_date))-1 AS Delivery_Difference
FROM olist_customers ocd
INNER JOIN olist_orders ood
ON ood.customer_id  = ocd.customer_id 
WHERE ood.order_status == 'delivered' AND ood.order_delivered_customer_date IS NOT NULL
GROUP BY ocd.customer_state;