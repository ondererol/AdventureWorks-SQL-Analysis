/* TASK 1.3: High-End Active Bikes Retrieval
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Retrieves a detailed list of high-value bikes (ListPrice > 2000) 
   that are currently active in the catalog.
  
   COLUMNS: 
   product_id, name, product_number, size, color, product_subcategory_id, 
   subcategory_name, category_name, list_price.
  
   LOGIC & FILTERS:
   * Filters for the 'Bikes' category to ensure only relevant products are listed.
   * Includes only actively sold items by filtering for rows where SellEndDate IS NULL.
   * Excludes lower-priced items by applying a ListPrice > 2000 threshold.
   * Results are ordered by ListPrice (Descending) to highlight the most expensive models.
*/

SELECT 
    prod.ProductId AS product_id,
    prod.Name AS name,
    prod.ProductNumber AS product_number,
    prod.Size AS size,
    prod.Color AS color,
    prod.ProductSubcategoryID AS product_subcategory_id, 
    subcat.Name AS subcategory_name,
    cat.Name AS category_name,
    prod.ListPrice AS list_price
FROM `tc-da-1.adwentureworks_db.product` AS prod
-- Joins to retrieve subcategory and category names
INNER JOIN `tc-da-1.adwentureworks_db.productsubcategory` AS subcat
    ON prod.ProductSubcategoryID = subcat.ProductSubcategoryID
INNER JOIN `tc-da-1.adwentureworks_db.productcategory` AS cat
    ON subcat.ProductCategoryID = cat.ProductCategoryID
WHERE 
    cat.Name = 'Bikes' 
    AND prod.ListPrice > 2000 
    AND prod.SellEndDate IS NULL
ORDER BY list_price DESC;