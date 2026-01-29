/* TASK 1.1: Product Data Retrieval
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Retrieves products that are associated with a subcategory.
  
   COLUMNS: 
   ProductId, Name, ProductNumber, Size, Color, ProductSubcategoryId, Subcategory Name.
  
   LOGIC & FILTERS:
   * Uses an INNER JOIN between Product and ProductSubcategory to naturally 
     filter out products without an associated subcategory.
   * Results are ordered alphabetically by Subcategory Name.
*/

SELECT 
    prod.ProductId AS product_id,
    prod.Name AS name,
    prod.ProductNumber AS product_number,
    prod.Size AS size,
    prod.Color AS color,
    prod.ProductSubcategoryID AS product_subcategory_id, 
    subcat.Name AS subcategory_name
FROM `tc-da-1.adwentureworks_db.product` AS prod
-- Using INNER JOIN to exclude products without a subcategory
INNER JOIN `tc-da-1.adwentureworks_db.productsubcategory` AS subcat
    ON prod.ProductSubcategoryID = subcat.ProductSubcategoryID
ORDER BY subcategory_name;