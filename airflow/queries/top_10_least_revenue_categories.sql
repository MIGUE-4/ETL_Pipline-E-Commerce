-- TODO: This query will return a table with the top 10 least revenue categories 
-- in English, the number of orders and their total revenue. The first column 
-- will be Category, that will contain the top 10 least revenue categories; the 
-- second one will be Num_order, with the total amount of orders of each 
-- category; and the last one will be Revenue, with the total revenue of each 
-- catgory.
-- HINT: All orders should have a delivered status and the Category and actual 
-- delivery date should be not null.

SELECT 
    pcnt.product_category_name_english AS Category, 
    COUNT(opd.product_category_name) AS Num_order,
    SUM(oopd.payment_value) AS Revenue
FROM olist_products opd 
INNER JOIN olist_order_items ooid 
    ON opd.product_id = ooid.product_id 
INNER JOIN olist_orders ood 
    ON ood.order_id = ooid.order_id
INNER JOIN olist_order_payments oopd 
    ON oopd.order_id = ood.order_id
INNER JOIN product_category_name_translation pcnt 
    ON opd.product_category_name = pcnt.product_category_name 
WHERE ood.order_status = 'delivered'
GROUP BY Category
ORDER BY Revenue ASC
LIMIT 10;
