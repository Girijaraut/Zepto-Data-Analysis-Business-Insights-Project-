drop table if exists zepto;

create table zepto (
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--Let's begin with data exploration before finding the business insights, so that we will get the consistent data, free of anamolies.

-- Counting of rows to check if the data file is imported correctly.
select count(*) from zepto;

--Checking for the sample of data to understand the table structure.
SELECT * FROM zepto
LIMIT 10;

--Removing the null values,
SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
availableQuantity IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

--Checking what are the different product categories are present in the table
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--Analysing the data where we are asking for a product count- in stock vs out of stock
SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

-- Identifying which product names are present multiple times.
SELECT name, COUNT(sku_id) AS "Number of SKUs"
FROM zepto
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY count(sku_id) DESC;

--Let's begin with the data cleaning process

--Deleteing the rows where , Products with price = 0
SELECT * FROM zepto
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto
WHERE mrp = 0;

--Converting paise to rupees to avoid confusion and for better analysis.
UPDATE zepto
SET mrp = mrp / 100.0,
discountedSellingPrice = discountedSellingPrice / 100.0;

SELECT mrp, discountedSellingPrice FROM zepto;

-- Wohoo, we are already done with our data exploration and data cleaning, now it's time for data analysis to provide the business insights by answering the real world problems(questions).

-- Q1.Products with the highest gap between MRP and selling price

SELECT name,Category, mrp, discountedSellingPrice,
    (mrp - discountedSellingPrice) AS price_gap
FROM zepto
ORDER BY price_gap DESC
LIMIT 10;

-- Q2.Find the Product category contributing the most to total potential revenue.

SELECT Category,
    SUM(mrp * quantity) AS total_potential_revenue
FROM zepto
GROUP BY Category
ORDER BY total_potential_revenue DESC
LIMIT 1;

-- Q3.Find the products with very low Quantity but high in demand

SELECT name, Category, availableQuantity, quantity, demand_gap
FROM (
    SELECT 
        name,
        Category,
        availableQuantity,
        quantity,
        (quantity - availableQuantity) AS demand_gap
    FROM zepto
) AS demand_table
WHERE availableQuantity < 5
ORDER BY demand_gap DESC
LIMIT 10;


-- Q4. Find the top 10 best-value products based on the discount percentage.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

-- Q5.What are the Products with High MRP but Out of Stock

SELECT DISTINCT name,mrp
FROM zepto
WHERE outOfStock = TRUE and mrp > 300
ORDER BY mrp DESC;

-- Q6. Calculate Estimated Revenue for each category

SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue DESC;

-- Q7. Find all products where MRP is greater than ₹500 and discount is less than 10%.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q8.Identify the top 5 categories offering the highest average discount percentage.

SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- Q9. Find the price per gram for products above 100g and sort by best value.

SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;

-- Q10.Group the products into categories like Low, Medium, Bulk.

SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
	ELSE 'Bulk'
	END AS weight_category
FROM zepto;

-- Q11.What is the Total Inventory Weight Per Category 

SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;




