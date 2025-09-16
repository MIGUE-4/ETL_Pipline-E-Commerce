-- TODO: This query will return a table with two columns; order_status, and
-- Ammount. The first one will have the different order status classes and the
-- second one the total ammount of each.

SELECT ood.order_status as 'order_status', COUNT(oopd.payment_value ) as 'Ammount'
FROM olist_orders ood
INNER JOIN olist_order_payments oopd 
ON ood.order_id = oopd.order_id 
GROUP BY ood.order_status 