/* TASK 1.2: Product Data Retrieval with Category
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Extends the previous product retrieval to include the Category Name 
   associated with each product's subcategory.
  
   COLUMNS: 
   product_id, name, product_number, size, color, product_subcategory_id, 
   subcategory_name, category_name.
  
   LOGIC & FILTERS:
   * Uses a second INNER JOIN to connect the Subcategory table to the 
     ProductCategory table.
   * Naturally filters for products that belong to both a subcategory and 
     a category.
   * Results are ordered alphabetically by Category Name.
*/

SELECT 
    prod.ProductId AS product_id,
    prod.Name AS name,
    prod.ProductNumber AS product_number,
    prod.Size AS size,
    prod.Color AS color,
    prod.ProductSubcategoryID AS product_subcategory_id, 
    subcat.Name AS subcategory_name,
    cat.Name AS category_name
FROM `tc-da-1.adwentureworks_db.product` AS prod
-- First join to get subcategory details
INNER JOIN `tc-da-1.adwentureworks_db.productsubcategory` AS subcat
    ON prod.ProductSubcategoryID = subcat.ProductSubcategoryID
-- Second join to get category details via the subcategory table
INNER JOIN `tc-da-1.adwentureworks_db.productcategory` AS cat
    ON subcat.ProductCategoryID = cat.ProductCategoryID
ORDER BY category_name;