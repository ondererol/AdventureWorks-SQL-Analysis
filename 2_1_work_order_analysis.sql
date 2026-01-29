/* TASK 2.1: Work Order Analysis by Location (Jan 2004)
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Aggregates production data from the WorkOrderRouting table to analyze 
   workload and costs per location during January 2004.
  
   COLUMNS: 
   location_id, no_work_orders, no_unique_products, actual_cost.
  
   LOGIC & FILTERS:
   * Groups data by LocationID to provide a center-based performance view.
   * Filters for January 2004 based on the ActualStartDate.
   * Calculates the total volume of work orders and unique products per location.
   * Sums the total actual cost to track spending.
   * Ordered by the number of work orders (Descending).
*/

SELECT
    LocationID AS location_id,
    COUNT(WorkOrderID) AS no_work_orders,
    COUNT(DISTINCT ProductID) AS no_unique_products,
    SUM(ActualCost) AS actual_cost
FROM `tc-da-1.adwentureworks_db.workorderrouting`
WHERE 
    ActualStartDate BETWEEN '2004-01-01' AND '2004-01-31'
GROUP BY 
    location_id
ORDER BY 
    no_work_orders DESC;