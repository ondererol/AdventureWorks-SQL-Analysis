/* TASK 2.2: work_order_efficiency_analysis
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Enhances the 2.1 analysis by incorporating location names and calculating 
   the average production lead time per location for January 2004.
  
   COLUMNS: 
   location_id, location_name, no_work_orders, no_unique_products, 
   total_actual_cost, avg_days_diff.
  
   LOGIC & FILTERS:
   * JOINS with the Location table to provide human-readable area names.
   * Calculates 'avg_days_diff' using AVG(DATE_DIFF) to measure operational speed.
   * Applies ROUND(..., 2) to the average for precise reporting.
   * Filtered for January 2004 based on the ActualStartDate.
   * Results are ordered by the volume of work orders (Descending).
*/

SELECT
    wor.LocationID AS location_id,
    loc.Name AS location_name,
    COUNT(DISTINCT wor.WorkOrderID) AS no_work_orders,
    COUNT(DISTINCT wor.ProductID) AS no_unique_products,
    SUM(wor.ActualCost) AS total_actual_cost,
    ROUND(AVG(DATE_DIFF(DATE(wor.ActualEndDate), DATE(wor.ActualStartDate), DAY)), 2) AS avg_days_diff
FROM `tc-da-1.adwentureworks_db.workorderrouting` AS wor
INNER JOIN `tc-da-1.adwentureworks_db.location` AS loc
    ON wor.LocationID = loc.LocationID
WHERE 
    wor.ActualStartDate BETWEEN '2004-01-01' AND '2004-01-31'
GROUP BY 
    location_id, 
    location_name
ORDER BY 
    no_work_orders DESC;