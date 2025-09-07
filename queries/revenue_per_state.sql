-- TODO: This query will return a table with two columns; customer_state, and 
-- Revenue. The first one will have the letters that identify the top 10 states 
-- with most revenue and the second one the total revenue of each.
-- HINT: All orders should have a delivered status and the actual delivery date 
-- should be not null. 

SELECT  ocd.customer_state as customer_state ,SUM(oopd.payment_value) as Revenue 
FROM olist_orders ood 
INNER JOIN olist_customers ocd 
ON ood.customer_id = ocd.customer_id
INNER JOIN olist_order_payments oopd 
ON ood.order_id  = oopd.order_id 
WHERE ood.order_status = 'delivered' and ood.order_delivered_customer_date IS NOT NULL
GROUP BY ocd.customer_state 
ORDER BY Revenue DESC