--Merging the 6 datasets

Create table public."Sales data" as
select * from public."sales Canada"
UNION ALL

select * from public."Sales China"
UNION ALL

select * from public."Sales India"
UNION ALL

select * from public."Sales Nigeria"
UNION ALL

select * from public."Sales UK"
UNION ALL

select * from public."Sales US"


--1. Sales Revenue & Profit by Country

SELECT
    "Country",

    SUM("Price Per Unit" * "Quantity Purchased")
        AS "Total Revenue",

    SUM("Cost Price" * "Quantity Purchased")
        AS "Total Cost",

    SUM(
        ("Price Per Unit" - "Cost Price")
        * "Quantity Purchased"
    ) AS "Total Profit"

FROM public."Sales data"
WHERE date BETWEEN '2025-02-10' AND '2025-02-14'
GROUP BY "Country"
ORDER BY "Total Revenue" DESC;


--2. Top 5 Best-Selling Products

SELECT
    "Product Name",
    SUM("Quantity Purchased") AS "Total Quantity Sold",
    SUM("Price Per Unit" * "Quantity Purchased") AS "Total Revenue"

FROM public."Sales data"
GROUP BY "Product Name"
ORDER BY "Total Quantity Sold" DESC
LIMIT 5;


--3. Best Sales Representatives
SELECT
    "Sales Representative",
    COUNT("Transaction ID") AS "Total Transactions",
    SUM("Quantity Purchased") AS "Total Quantity Sold",
    SUM("Price Per Unit" * "Quantity Purchased") AS "Total Revenue"

FROM public."Sales data"

GROUP BY "Sales Representative"
ORDER BY "Total Revenue" DESC
LIMIT 5;


--4. Which store locations generated the highest sales?

SELECT
    "Store Location Location",
    COUNT("Transaction ID") AS "Total Transactions",
    SUM("Quantity Purchased") AS "Total Quantity Sold",
    SUM("Price Per Unit" * "Quantity Purchased") AS "Total Revenue"

FROM public."Sales data"
GROUP BY "Store Location Location"
ORDER BY "Total Revenue" DESC
LIMIT 5;


--5. What are the key sales and profit insights for the selected



SELECT
    COUNT("Transaction ID") AS "Total Transactions",

    SUM("Quantity Purchased") AS "Total Quantity Sold",

    ROUND(
        SUM("Price Per Unit" * "Quantity Purchased"), 2
    ) AS "Total Revenue",

    ROUND(
        SUM("Cost Price" * "Quantity Purchased"), 2
    ) AS "Total Cost",

    ROUND(
        SUM(
            ("Price Per Unit" - "Cost Price")
            * "Quantity Purchased"
        ), 2
    ) AS "Total Profit",

    ROUND(
        SUM(
            ("Price Per Unit" - "Cost Price")
            * "Quantity Purchased"
        ) * 100.0 /
        NULLIF(SUM("Price Per Unit" * "Quantity Purchased"), 0),
        2
    ) AS "Profit Margin Percentage"

FROM public."Sales data"

WHERE date BETWEEN '2025-02-10' AND '2025-02-14';

