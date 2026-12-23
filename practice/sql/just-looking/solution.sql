WITH electronics_customers AS (
    SELECT DISTINCT t.user_id
    FROM transactions t
    JOIN products p
        ON t.product_id = p.product_id
    WHERE p.category = 'Electronics'
),

customer_views AS (
    SELECT
        ec.user_id,
        COUNT(pv.view_id) AS no_views
    FROM electronics_customers ec
    LEFT JOIN page_views pv
        ON ec.user_id = pv.user_id
    GROUP BY ec.user_id
)

SELECT AVG(no_views)
FROM customer_views;
