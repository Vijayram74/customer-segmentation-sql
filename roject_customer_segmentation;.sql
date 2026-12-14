SELECT
    age_group,
    category,
    transactions,
    total_quantity,
    total_revenue
FROM
(
    SELECT
        CASE
            WHEN age < 20 THEN 'Under 20'
            WHEN age BETWEEN 20 AND 29 THEN '20-29'
            WHEN age BETWEEN 30 AND 39 THEN '30-39'
            WHEN age BETWEEN 40 AND 49 THEN '40-49'
            ELSE '50+'
        END AS age_group,

        CASE
            WHEN age < 20 THEN 1
            WHEN age BETWEEN 20 AND 29 THEN 2
            WHEN age BETWEEN 30 AND 39 THEN 3
            WHEN age BETWEEN 40 AND 49 THEN 4
            ELSE 5
        END AS age_order,

        category,
        COUNT(*) AS transactions,
        SUM(quantity) AS total_quantity,
        ROUND(SUM(quantity * price), 2) AS total_revenue

    FROM customer

    GROUP BY
        CASE
            WHEN age < 20 THEN 'Under 20'
            WHEN age BETWEEN 20 AND 29 THEN '20-29'
            WHEN age BETWEEN 30 AND 39 THEN '30-39'
            WHEN age BETWEEN 40 AND 49 THEN '40-49'
            ELSE '50+'
        END,
        CASE
            WHEN age < 20 THEN 1
            WHEN age BETWEEN 20 AND 29 THEN 2
            WHEN age BETWEEN 30 AND 39 THEN 3
            WHEN age BETWEEN 40 AND 49 THEN 4
            ELSE 5
        END,
        category
) AS age_category_data

ORDER BY
    age_order ASC,
    total_revenue DESC;
    
    
    SELECT
    payment_method,
    COUNT(*) AS transactions,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(AVG(quantity), 2) AS avg_quantity,
    ROUND(AVG(price), 2) AS avg_price
FROM customer
GROUP BY payment_method
ORDER BY transactions DESC;


SELECT
    payment_method,
    gender,
    COUNT(*) AS transactions,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY payment_method, gender
ORDER BY
    payment_method,
    transactions DESC;
    
    
    SELECT
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END AS age_group,
    payment_method,
    COUNT(*) AS transactions,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END,
    payment_method
ORDER BY
    CASE
        WHEN age_group = 'Under 20' THEN 1
        WHEN age_group = '20-29' THEN 2
        WHEN age_group = '30-39' THEN 3
        WHEN age_group = '40-49' THEN 4
        WHEN age_group = '50+' THEN 5
    END,
    transactions DESC;
    
    
    SELECT
    payment_method,
    category,
    COUNT(*) AS transactions,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY payment_method, category
ORDER BY
    payment_method,
    total_revenue DESC;
    
    SELECT
    shopping_mall,
    payment_method,
    COUNT(*) AS transactions,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY shopping_mall, payment_method
ORDER BY shopping_mall, transactions DESC;

SELECT
    shopping_mall,
    payment_method,
    COUNT(*) AS transactions,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY shopping_mall, payment_method
ORDER BY shopping_mall, transactions DESC;


SELECT
    shopping_mall,
    COUNT(*) AS total_transactions,

    SUM(payment_method = 'Cash') AS cash_transactions,
    ROUND(
        SUM(payment_method = 'Cash') * 100.0 / COUNT(*), 2
    ) AS cash_pct,

    SUM(payment_method = 'Credit Card') AS credit_transactions,
    ROUND(
        SUM(payment_method = 'Credit Card') * 100.0 / COUNT(*), 2
    ) AS credit_pct,

    SUM(payment_method = 'Debit Card') AS debit_transactions,
    ROUND(
        SUM(payment_method = 'Debit Card') * 100.0 / COUNT(*), 2
    ) AS debit_pct

FROM customer
GROUP BY shopping_mall
ORDER BY shopping_mall;



