CREATE TABLE retail.raw_orders (
    "Order Id" INTEGER,
    "Order Date" DATE,
    "Ship Mode" VARCHAR(50),
    "Segment" VARCHAR(50),
    "Country" VARCHAR(100),
    "City" VARCHAR(100),
    "State" VARCHAR(100),
    "Postal Code" INTEGER,
    "Region" VARCHAR(50),
    "Category" VARCHAR(100),
    "Sub Category" VARCHAR(100),
    "Product Id" VARCHAR(100),
    "cost price" NUMERIC(12,2),
    "List Price" NUMERIC(12,2),
    "Quantity" INTEGER,
    "Discount Percent" NUMERIC(5,2)
);

SELECT COUNT(*)
FROM retail.raw_orders;

SELECT *
FROM retail.raw_orders
LIMIT 10;

CREATE TABLE retail.cleaned_orders AS
SELECT *
FROM retail.raw_orders;

SELECT COUNT(*)
FROM retail.cleaned_orders;

UPDATE retail.cleaned_orders
SET "Ship Mode" = 'Standard Class'
WHERE "Ship Mode" IS NULL
   OR LOWER(TRIM("Ship Mode")) IN ('not available', 'unknown');

SELECT "Ship Mode", COUNT(*)
FROM retail.cleaned_orders
GROUP BY "Ship Mode"
ORDER BY COUNT(*) DESC;

SELECT *
FROM retail.cleaned_orders
WHERE LOWER(TRIM("Ship Mode")) = 'n/a';

SELECT
    "Order Id",
    "Segment",
    "City",
    "State",
    "Region",
    "Ship Mode"
FROM retail.cleaned_orders
WHERE LOWER(TRIM("Ship Mode")) = 'n/a';

UPDATE retail.cleaned_orders
SET "Ship Mode" = 'Standard Class'
WHERE LOWER(TRIM("Ship Mode")) = 'n/a';

SELECT "Ship Mode", COUNT(*)
FROM retail.cleaned_orders
GROUP BY "Ship Mode"
ORDER BY COUNT(*) DESC;

SELECT
    COUNT(*) AS total_records,
    COUNT("Order Id") AS order_id_count,
    COUNT("Order Date") AS order_date_count,
    COUNT("Ship Mode") AS ship_mode_count,
    COUNT("Segment") AS segment_count,
    COUNT("Country") AS country_count,
    COUNT("City") AS city_count,
    COUNT("State") AS state_count,
    COUNT("Postal Code") AS postal_code_count,
    COUNT("Region") AS region_count,
    COUNT("Category") AS category_count,
    COUNT("Sub Category") AS sub_category_count,
    COUNT("Product Id") AS product_id_count,
    COUNT("cost price") AS cost_price_count,
    COUNT("List Price") AS list_price_count,
    COUNT("Quantity") AS quantity_count,
    COUNT("Discount Percent") AS discount_count
FROM retail.cleaned_orders;

SELECT COUNT(*) AS duplicate_records
FROM (
    SELECT *
    FROM retail.cleaned_orders
    GROUP BY
        "Order Id",
        "Order Date",
        "Ship Mode",
        "Segment",
        "Country",
        "City",
        "State",
        "Postal Code",
        "Region",
        "Category",
        "Sub Category",
        "Product Id",
        "cost price",
        "List Price",
        "Quantity",
        "Discount Percent"
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT "Order Id") AS unique_order_ids
FROM retail.cleaned_orders;

SELECT
    MIN("cost price") AS min_cost_price,
    MAX("cost price") AS max_cost_price,
    MIN("List Price") AS min_list_price,
    MAX("List Price") AS max_list_price,
    MIN("Quantity") AS min_quantity,
    MAX("Quantity") AS max_quantity,
    MIN("Discount Percent") AS min_discount,
    MAX("Discount Percent") AS max_discount
FROM retail.cleaned_orders;

SELECT
    MIN("Order Date") AS earliest_order_date,
    MAX("Order Date") AS latest_order_date,
    COUNT("Order Date") AS valid_date_count
FROM retail.cleaned_orders;

SELECT
    "Ship Mode",
    "Segment",
    "Region",
    "Category",
    "Sub Category",
    COUNT(*)
FROM retail.cleaned_orders
GROUP BY
    "Ship Mode",
    "Segment",
    "Region",
    "Category",
    "Sub Category"
ORDER BY COUNT(*) DESC
LIMIT 20;

SELECT DISTINCT "Segment"
FROM retail.cleaned_orders
ORDER BY "Segment";

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'retail'
  AND table_name = 'cleaned_orders'
  AND column_name = 'Order Date';

SELECT 'Ship Mode' AS column_name, COUNT(*) AS rows_with_spaces
FROM retail.cleaned_orders
WHERE "Ship Mode" <> TRIM("Ship Mode")

UNION ALL

SELECT 'Segment', COUNT(*)
FROM retail.cleaned_orders
WHERE "Segment" <> TRIM("Segment")

UNION ALL

SELECT 'Region', COUNT(*)
FROM retail.cleaned_orders
WHERE "Region" <> TRIM("Region")

UNION ALL

SELECT 'Category', COUNT(*)
FROM retail.cleaned_orders
WHERE "Category" <> TRIM("Category")

UNION ALL

SELECT 'Sub Category', COUNT(*)
FROM retail.cleaned_orders
WHERE "Sub Category" <> TRIM("Sub Category");

SELECT 'Country' AS column_name, COUNT(*) AS rows_with_spaces
FROM retail.cleaned_orders
WHERE "Country" <> TRIM("Country")

UNION ALL

SELECT 'City', COUNT(*)
FROM retail.cleaned_orders
WHERE "City" <> TRIM("City")

UNION ALL

SELECT 'State', COUNT(*)
FROM retail.cleaned_orders
WHERE "State" <> TRIM("State")

UNION ALL

SELECT 'Product Id', COUNT(*)
FROM retail.cleaned_orders
WHERE "Product Id" <> TRIM("Product Id");

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'retail'
  AND table_name = 'cleaned_orders'
ORDER BY ordinal_position;

SELECT
    (SELECT COUNT(*) FROM retail.raw_orders) AS raw_count,
    (SELECT COUNT(*) FROM retail.cleaned_orders) AS cleaned_count;