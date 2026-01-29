/* TASK 3.1: special_offer_order_analysis_fix
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Corrects a data duplication issue in the colleague's query regarding 
   orders linked to special offers.
  
   COLUMNS: 
   sales_order_id, order_qty, unit_price, line_total, product_id, 
   special_offer_id, modified_date, category, description.
  
   ISSUE INVESTIGATION & LOGIC:
   * Problem: The original query joined 'salesorderdetail' and 'specialofferproduct' 
     only on ProductID. Since one product can be linked to multiple special offers, 
     this caused row duplication (fan-out), leading to inflated totals.
   * Fix: Added a composite join key by including SpecialOfferID in the JOIN 
     condition. This ensures each order line matches only the specific offer 
     record it was originally associated with.
   * Results are ordered by LineTotal (Descending) to highlight high-value transactions.
*/

SELECT 
    sales_detail.SalesOrderId AS sales_order_id,
    sales_detail.OrderQty AS order_qty,
    sales_detail.UnitPrice AS unit_price,
    sales_detail.LineTotal AS line_total,
    sales_detail.ProductId AS product_id,
    sales_detail.SpecialOfferID AS special_offer_id,
    spec_offer_product.ModifiedDate AS modified_date,
    spec_offer.Category AS category,
    spec_offer.Description AS description
FROM `tc-da-1.adwentureworks_db.salesorderdetail` AS sales_detail
-- Corrected JOIN: Added SpecialOfferID to prevent duplicate rows
LEFT JOIN `tc-da-1.adwentureworks_db.specialofferproduct` AS spec_offer_product
    ON sales_detail.ProductId = spec_offer_product.ProductID
    AND sales_detail.SpecialOfferID = spec_offer_product.SpecialOfferID 
LEFT JOIN `tc-da-1.adwentureworks_db.specialoffer` AS spec_offer
    ON sales_detail.SpecialOfferID = spec_offer.SpecialOfferID
ORDER BY 
    line_total DESC;