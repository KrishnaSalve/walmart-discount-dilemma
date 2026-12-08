CREATE TABLE IF NOT EXISTS customers (
customer_id VARCHAR(50) PRIMARY KEY,
customer_name VARCHAR(250),
customer_age INT,
gENDer VARCHAR(50),
customer_segment VARCHAR(100),
customer_city VARCHAR(250),
customer_state VARCHAR(250),
customer_country VARCHAR(250),
region VARCHAR(50),
customer_postal_code INT,
customer_acquisition_cost DECIMAL(6,2)
);

CREATE TABLE IF NOT EXISTS orders (
order_id VARCHAR(50) PRIMARY KEY,
order_date DATE,
order_time TIME,
order_status VARCHAR(100),
sales_channel VARCHAR(100),
customer_id VARCHAR(50),
customer_type VARCHAR(50),
payment_method VARCHAR(250),
payment_status VARCHAR(50),
currency VARCHAR(10),
shipping_method VARCHAR(100),
warehouse VARCHAR(50),
delivery_days INT,
estimated_delivery_days INT,
delivery_status VARCHAR(50),
return_status VARCHAR(50),
return_reASon TEXT,
customer_rating DECIMAL(4,1),
review_sentiment VARCHAR(50),
customer_review TEXT,
marketing_channel VARCHAR(250),
campaign_name VARCHAR(250),
coupon_code VARCHAR(50),
loyalty_points_earned INT,
loyalty_points_redeemed INT,
quantity INT,
gross_sales DECIMAL(8,2),
discount_amount DECIMAL(8,2),
tax_amount DECIMAL(8,2),
shipping_cost DECIMAL(6,2),
net_sales DECIMAL(8,2),
product_cost DECIMAL(8,2),
profit DECIMAL(8,2),
profit_margin_percentage DECIMAL(6,2),
customer_lifetime_value DECIMAL(10,2),
is_repeat_customer BOOL,
customer_order_count INT,
CONSTRAINT fk_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS products (
product_id VARCHAR(50) PRIMARY KEY,
product_name TEXT,
product_category VARCHAR(100),
product_subcategory VARCHAR(100),
brand VARCHAR(100),
supplier VARCHAR(250),
unit_price DECIMAL(8,2),
product_cost DECIMAL(8,2),
product_rating DECIMAL(4,2)
);

CREATE TABLE IF NOT EXISTS order_items (
order_id VARCHAR(50),
product_id VARCHAR(50),
quantity INT,
unit_price DECIMAL(8,2),
discount_percentage DECIMAL(8,4),
discount_amount DECIMAL(6,2),
gross_sales DECIMAL(8,2),
tax_amount DECIMAL(8,2),
shipping_cost DECIMAL(6,2),
net_sales DECIMAL(8,2),
product_cost DECIMAL(8,2),
profit DECIMAL(8,2),
CONSTRAINT fk_order_id FOREIGN KEY (order_id) REFERENCES orders(order_id),
CONSTRAINT fk_product_id FOREIGN KEY (product_id) REFERENCES products(product_id)
);



-- Discount Return Ratio
WITH cte1 AS 
(SELECT sum(profit) AS total_profit FROM orders WHERE order_status = 'Completed'),
cte2 AS 
(SELECT sum(discount_amount) AS total_discount FROM orders WHERE order_status = 'Completed')
SELECT round(c1.total_profit / c2.total_discount, 2) AS Discount_Return_Ratio FROM cte1 c1
CROSS JOIN cte2 c2;


SELECT c.customer_segment, round(sum(o.profit) / sum(o.discount_amount), 2) AS Discount_Return_Rate FROM orders o 
LEFT JOIN customers c on o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_segment
ORDER BY Discount_Return_Rate desc;


SELECT p.product_category, round(sum(o.profit) / sum(o.discount_amount), 2) AS Discount_Return_Rate FROM orders o 
LEFT JOIN order_items oi on o.order_id = oi.order_id
LEFT JOIN products p on oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_category
ORDER BY Discount_Return_Rate desc;


SELECT campaign_name, round(sum(profit) / sum(discount_amount), 2) AS Discount_Return_Rate FROM orders
WHERE order_status = 'Completed'
GROUP BY campaign_name
ORDER BY Discount_Return_Rate desc;


SELECT c.customer_country, round(sum(o.profit) / sum(o.discount_amount), 2) AS Discount_Return_Rate FROM orders o 
LEFT JOIN customers c on o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_country
ORDER BY Discount_Return_Rate desc;


SELECT
    CASE
        WHEN oi.discount_percentage = 0 THEN '0% - No Discount'
        WHEN oi.discount_percentage <= 0.10 THEN '1-10%'
        WHEN oi.discount_percentage <= 0.20 THEN '11-20%'
        WHEN oi.discount_percentage <= 0.30 THEN '21-30%'
        WHEN oi.discount_percentage <= 0.40 THEN '31-40%'
        WHEN oi.discount_percentage <= 0.50 THEN '41-50%'
        ELSE 'Discount above 50%'
    END AS discount_range,

    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(*) AS total_order_items,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.discount_amount), 2) AS total_discount,

    ROUND(
        SUM(oi.profit) / NULLIF(SUM(oi.discount_amount), 0),
        2
    ) AS discount_return_ratio

FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY
    CASE
        WHEN oi.discount_percentage = 0 THEN '0% - No Discount'
        WHEN oi.discount_percentage <= 0.10 THEN '1-10%'
        WHEN oi.discount_percentage <= 0.20 THEN '11-20%'
        WHEN oi.discount_percentage <= 0.30 THEN '21-30%'
        WHEN oi.discount_percentage <= 0.40 THEN '31-40%'
        WHEN oi.discount_percentage <= 0.50 THEN '41-50%'
        ELSE 'Discount above 50%'
    END;


SELECT coalesce(coupon_code, 'No Coupon') AS coupon_code, count(order_id) AS total_orders, sum(profit) AS total_profit, sum(discount_amount) AS total_discount,
round(sum(profit) / sum(discount_amount), 2) AS Discount_Return_Ratio
FROM orders
WHERE order_status = 'Completed'
GROUP BY coupon_code;


SELECT customer_order_count, count(order_id) AS total_orders, sum(profit) AS total_profit, sum(discount_amount) AS total_discount,
round(sum(profit) / sum(discount_amount), 2) AS Discount_Return_Ratio
FROM orders
WHERE order_status = 'Completed'
GROUP BY customer_order_count
ORDER BY customer_order_count desc;


SELECT 
CASE WHEN loyalty_points_redeemed = 0 THEN '0 - No Points'
	 WHEN loyalty_points_redeemed <= 100 THEN '1-100'
	 WHEN loyalty_points_redeemed <= 200 THEN '101-200'
	 WHEN loyalty_points_redeemed <= 300 THEN '201-300'
	 WHEN loyalty_points_redeemed <= 400 THEN '301-400'
	 WHEN loyalty_points_redeemed <= 500 THEN '401-500'
	 WHEN loyalty_points_redeemed <= 600 THEN '501-600'
	 WHEN loyalty_points_redeemed <= 700 THEN '601-700'
	 WHEN loyalty_points_redeemed <= 800 THEN '701-800'
	 WHEN loyalty_points_redeemed <= 900 THEN '801-900'
	 WHEN loyalty_points_redeemed <= 1000 THEN '901-1000'
	 ELSE '1000+'
END AS loyalty_points_range, 
count(order_id) AS total_orders, sum(profit) AS total_profit, sum(discount_amount) AS total_discount,
round(sum(profit) / sum(discount_amount), 2) AS Discount_Return_Ratio
FROM orders
WHERE order_status = 'Completed'
GROUP BY 
CASE WHEN loyalty_points_redeemed = 0 THEN '0 - No Points'
	 WHEN loyalty_points_redeemed <= 100 THEN '1-100'
	 WHEN loyalty_points_redeemed <= 200 THEN '101-200'
	 WHEN loyalty_points_redeemed <= 300 THEN '201-300'
	 WHEN loyalty_points_redeemed <= 400 THEN '301-400'
	 WHEN loyalty_points_redeemed <= 500 THEN '401-500'
	 WHEN loyalty_points_redeemed <= 600 THEN '501-600'
	 WHEN loyalty_points_redeemed <= 700 THEN '601-700'
	 WHEN loyalty_points_redeemed <= 800 THEN '701-800'
	 WHEN loyalty_points_redeemed <= 900 THEN '801-900'
	 WHEN loyalty_points_redeemed <= 1000 THEN '901-1000'
	 ELSE '1000+'
END
ORDER BY discount_return_ratio desc;


SELECT 
CASE WHEN c.customer_acquisition_cost <= 10 THEN '1-10'
	 WHEN c.customer_acquisition_cost <= 20 THEN '11-20'
	 WHEN c.customer_acquisition_cost <= 30 THEN '21-30'
	 WHEN c.customer_acquisition_cost <= 40 THEN '31-40'
	 WHEN c.customer_acquisition_cost <= 50 THEN '41-50'
	 WHEN c.customer_acquisition_cost <= 60 THEN '51-60'
	 WHEN c.customer_acquisition_cost <= 70 THEN '61-70'
	 WHEN c.customer_acquisition_cost <= 80 THEN '71-80'
	 WHEN c.customer_acquisition_cost <= 90 THEN '81-90'
	 WHEN c.customer_acquisition_cost <= 100 THEN '91-100'
	 ELSE '100+'
END AS acquisition_range,
count(o.order_id) AS total_orders, sum(o.profit) AS total_profit, sum(o.discount_amount) AS total_discount,
round(sum(o.profit) / sum(o.discount_amount), 2) AS Discount_Return_Ratio
FROM orders o
LEFT JOIN customers c on o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY 
CASE WHEN c.customer_acquisition_cost <= 10 THEN '1-10'
	 WHEN c.customer_acquisition_cost <= 20 THEN '11-20'
	 WHEN c.customer_acquisition_cost <= 30 THEN '21-30'
	 WHEN c.customer_acquisition_cost <= 40 THEN '31-40'
	 WHEN c.customer_acquisition_cost <= 50 THEN '41-50'
	 WHEN c.customer_acquisition_cost <= 60 THEN '51-60'
	 WHEN c.customer_acquisition_cost <= 70 THEN '61-70'
	 WHEN c.customer_acquisition_cost <= 80 THEN '71-80'
	 WHEN c.customer_acquisition_cost <= 90 THEN '81-90'
	 WHEN c.customer_acquisition_cost <= 100 THEN '91-100'
	 ELSE '100+'
END
ORDER BY discount_return_ratio desc;


-- Discount Depth
SELECT c.customer_segment, round((sum(o.discount_amount) / sum(o.gross_sales)) * 100, 2) AS discount_depth FROM orders o
LEFT JOIN customers c on o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_segment;


SELECT p.product_category, round((sum(o.discount_amount) / sum(o.gross_sales)) * 100, 2) AS discount_depth FROM orders o
LEFT JOIN order_items oi on o.order_id = oi.order_id
LEFT JOIN products p on oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_category;


WITH cte1 AS
(SELECT count(*) AS total_order_items FROM order_items),
cte2 AS
(SELECT count(*) AS negative_profit_items FROM order_items
WHERE profit < 0)

SELECT ROUND((CAST(c2.negative_profit_items AS DECIMAL(10,4)) / c1.total_order_items) * 100,2) AS Loss_Making_Line_Share FROM cte1 c1
CROSS JOIN cte2 c2;


SELECT ROUND((CAST(sum(CASE WHEN oi.profit < 0 THEN 1 ELSE 0 END) AS DECIMAL(10,4)) / count(*)) * 100, 2) AS Loss_Making_Line_Share_pct FROM order_items oi
join orders o on oi.order_id = o.order_id
WHERE o.order_status = 'Completed';

SELECT p.product_category, ROUND((CAST(sum(CASE WHEN oi.profit < 0 THEN 1 ELSE 0 END) AS DECIMAL(10,4)) / count(*)) * 100, 2) AS Loss_Making_Line_Share_pct FROM order_items oi
join orders o on oi.order_id = o.order_id
join products p on oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_category
ORDER BY Loss_Making_Line_Share_pct desc;


SELECT c.customer_id, sum(o.profit) / c.customer_acquisition_cost AS Customer_payback_multiple FROM customers c
LEFT JOIN orders o on c.customer_id = o.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id
ORDER BY Customer_payback_multiple desc;

SELECT c.customer_id, sum(o.profit) AS profit, c.customer_acquisition_cost FROM customers c
LEFT JOIN orders o on c.customer_id = o.customer_id
WHERE c.customer_id = 'CUST-008822' and o.order_status = 'Completed'
GROUP BY c.customer_id;


SELECT TO_CHAR(order_date, 'YYYY-MM') AS Month, count(distinct order_id) AS total_orders, sum(gross_sales) AS revenue,
	sum(gross_sales) / count(distinct order_id) AS AOV
FROM orders
WHERE order_status = 'Completed'
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY month;


WITH cte1 AS
(SELECT order_id AS order_order, quantity AS order_quantity FROM orders
WHERE order_status = 'Completed'),
cte2 AS (
SELECT order_id AS order_items_order, sum(quantity) AS order_items_quantity FROM order_items
GROUP BY order_id
)
SELECT c1.order_order, c2.order_items_order, c1.order_quantity, c2.order_items_quantity FROM cte1 AS c1
LEFT JOIN cte2 AS c2 on c1.order_order = c2.order_items_order
WHERE c1.order_quantity != c2.order_items_quantity
ORDER BY c1.order_order, c2.order_items_order;


SELECT o.order_id, oi.quantity, oi.unit_price, o.order_status FROM orders o
right join order_items oi on o.order_id = oi.order_id
WHERE o.order_id = 'ORD-100046';


SELECT oi.order_id,  o.order_status, oi.quantity, oi.unit_price, oi.gross_sales, (oi.quantity * oi.unit_price) AS calculated_gross_sales FROM order_items oi
right join orders o on oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
ORDER BY oi.order_id, oi.unit_price;


SELECT sum(oi.gross_sales) FROM order_items oi
right join orders o on oi.order_id = o.order_id
WHERE o.order_status = 'Completed';


SELECT sum(gross_sales) FROM orders
WHERE order_status = 'Completed';



SELECT
    o.order_id,
    o.currency,
    o.gross_sales AS order_gross_sales,
    COALESCE(SUM(oi.gross_sales), 0) AS item_gross_sales,
    o.gross_sales - COALESCE(SUM(oi.gross_sales), 0)
        AS difference
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    o.order_id,
    o.currency,
    o.gross_sales
HAVING ABS(
    o.gross_sales - COALESCE(SUM(oi.gross_sales), 0)
) > 0.01
ORDER BY ABS(
    o.gross_sales - COALESCE(SUM(oi.gross_sales), 0)
) DESC
LIMIT 50;


SELECT
    COUNT(*) AS completed_orders,

    SUM(
        CASE
            WHEN oi.order_id IS NULL THEN 1
            ELSE 0
        END
    ) AS orders_WITHout_items,

    SUM(
        CASE
            WHEN ABS(
                o.gross_sales -
                COALESCE(oi.item_gross_sales, 0)
            ) > 0.01 THEN 1
            ELSE 0
        END
    ) AS orders_WITH_difference,

    SUM(o.gross_sales) AS total_order_gross_sales,

    SUM(COALESCE(oi.item_gross_sales, 0))
        AS total_item_gross_sales,

    SUM(
        o.gross_sales - COALESCE(oi.item_gross_sales, 0)
    ) AS total_difference

FROM orders o
LEFT JOIN (
    SELECT
        order_id,
        SUM(gross_sales) AS item_gross_sales
    FROM order_items
    GROUP BY order_id
) oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed';


SELECT
    o.order_status,
    COUNT(*) AS order_count,
    SUM(o.gross_sales) AS order_gross_sales,
    SUM(COALESCE(oi.item_gross_sales, 0))
        AS item_gross_sales,
    SUM(
        o.gross_sales - COALESCE(oi.item_gross_sales, 0)
    ) AS difference
FROM orders o
LEFT JOIN (
    SELECT
        order_id,
        SUM(gross_sales) AS item_gross_sales
    FROM order_items
    GROUP BY order_id
) oi
    ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY o.order_status;


SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN o.quantity <> COALESCE(oi.total_item_quantity, 0)
            THEN 1 ELSE 0
        END
    ) AS orders_WITH_quantity_mismatch
FROM orders o
LEFT JOIN (
    SELECT
        order_id,
        SUM(quantity) AS total_item_quantity
    FROM order_items
    GROUP BY order_id
) oi ON o.order_id = oi.order_id;


SELECT
    COUNT(*) AS total_item_lines,
    SUM(
        CASE
            WHEN ABS(
                gross_sales - (quantity * unit_price)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS lines_WITH_gross_sales_mismatch
FROM order_items;


SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN ABS(
                o.gross_sales - COALESCE(oi.item_gross_sales, 0)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS orders_WITH_gross_sales_mismatch,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN ABS(
                    o.gross_sales - COALESCE(oi.item_gross_sales, 0)
                ) > 0.02
                THEN 1 ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS mismatch_percentage
FROM orders o
LEFT JOIN (
    SELECT
        order_id,
        SUM(gross_sales) AS item_gross_sales
    FROM order_items
    GROUP BY order_id
) oi ON o.order_id = oi.order_id;


SELECT count(*) FROM orders;


SELECT
    o.order_id,
    o.currency,
    o.quantity AS order_quantity,
    oi.total_item_quantity,
    o.gross_sales AS order_gross_sales,
    oi.item_gross_sales,
    o.gross_sales - oi.item_gross_sales AS gross_sales_difference
FROM orders o
JOIN (
    SELECT
        order_id,
        SUM(quantity) AS total_item_quantity,
        SUM(gross_sales) AS item_gross_sales
    FROM order_items
    GROUP BY order_id
) oi
    ON o.order_id = oi.order_id
WHERE
    o.quantity <> oi.total_item_quantity
ORDER BY
    ABS(o.gross_sales - oi.item_gross_sales) DESC
LIMIT 20;


SELECT
    CASE
        WHEN o.quantity = oi.total_item_quantity
            THEN 'Quantity matches'
        ELSE 'Quantity mismatch'
    END AS quantity_check,
    COUNT(*) AS order_count,
    SUM(o.gross_sales) AS order_table_gross_sales,
    SUM(oi.item_gross_sales) AS item_table_gross_sales,
    SUM(oi.item_gross_sales - o.gross_sales) AS item_minus_order_difference
FROM orders o
JOIN (
    SELECT
        order_id,
        SUM(quantity) AS total_item_quantity,
        SUM(gross_sales) AS item_gross_sales
    FROM order_items
    GROUP BY order_id
) oi
    ON o.order_id = oi.order_id
GROUP BY
    CASE
        WHEN o.quantity = oi.total_item_quantity
            THEN 'Quantity matches'
        ELSE 'Quantity mismatch'
    END;


SELECT
    oi.order_id,
    oi.product_id,
    oi.quantity AS item_quantity,
    oi.unit_price AS item_unit_price,
    p.unit_price AS product_mASter_unit_price,
    oi.gross_sales,
    oi.quantity * oi.unit_price AS recalculated_gross_sales
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.quantity <> (
    SELECT SUM(oi2.quantity)
    FROM order_items oi2
    WHERE oi2.order_id = o.order_id
)
ORDER BY oi.order_id
LIMIT 20;


SELECT
    o.order_id,
    o.order_status,
    o.quantity AS order_quantity,
    COUNT(oi.product_id) AS item_line_count,
    SUM(oi.quantity) AS total_item_quantity,
    SUM(oi.gross_sales) AS item_gross_sales,
    o.gross_sales AS order_gross_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_id IN (
    'ORD-100046',
    'ORD-100101',
    'ORD-100338',
    'ORD-100432',
    'ORD-100439'
)
GROUP BY
    o.order_id,
    o.order_status,
    o.quantity,
    o.gross_sales
ORDER BY o.order_id;

SELECT
    o.order_id,

    o.gross_sales AS order_gross_sales,
    o.discount_amount AS order_discount,
    o.net_sales AS order_net_sales,
    o.product_cost AS order_product_cost,
    o.profit AS order_profit,

    oi.item_gross_sales,
    oi.item_discount,
    oi.item_net_sales,
    oi.item_product_cost,
    oi.item_profit

FROM orders o
JOIN (
    SELECT
        order_id,
        SUM(gross_sales) AS item_gross_sales,
        SUM(discount_amount) AS item_discount,
        SUM(net_sales) AS item_net_sales,
        SUM(product_cost) AS item_product_cost,
        SUM(profit) AS item_profit
    FROM order_items
    GROUP BY order_id
) oi
    ON o.order_id = oi.order_id

WHERE o.order_id IN (
    'ORD-100046',
    'ORD-100101',
    'ORD-100338',
    'ORD-100432',
    'ORD-100439'
)
ORDER BY o.order_id;


SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN ABS(
                net_sales - (gross_sales - discount_amount)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS orders_not_matching_formula
FROM orders
WHERE order_status = 'Completed';


SELECT
    COUNT(*) AS total_item_lines,
    SUM(
        CASE
            WHEN ABS(
                net_sales - (gross_sales - discount_amount)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS item_lines_not_matching_formula
FROM order_items;


SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN ABS(
                profit - (net_sales - product_cost)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS orders_not_matching_formula
FROM orders
WHERE order_status = 'Completed';

SELECT
    COUNT(*) AS total_item_lines,
    SUM(
        CASE
            WHEN ABS(
                profit - (net_sales - product_cost)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS item_lines_not_matching_formula
FROM order_items;


SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN ABS(
                profit - (gross_sales - product_cost)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS orders_not_matching_formula
FROM orders
WHERE order_status = 'Completed';


SELECT
    COUNT(*) AS total_item_lines,
    SUM(
        CASE
            WHEN ABS(
                profit - (gross_sales - product_cost)
            ) > 0.02
            THEN 1 ELSE 0
        END
    ) AS item_lines_not_matching_formula
FROM order_items;


SELECT
    currency,
    COUNT(*) AS completed_orders,
    SUM(profit) AS total_profit,
    SUM(discount_amount) AS total_discount,
    ROUND(
        SUM(profit) / NULLIF(SUM(discount_amount), 0),
        2
    ) AS discount_return_ratio
FROM orders
WHERE order_status = 'Completed'
GROUP BY currency
ORDER BY discount_return_ratio DESC;
