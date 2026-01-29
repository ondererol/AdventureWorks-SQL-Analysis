/* TASK 2.3: expensive_work_orders_analysis
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Identifies work orders from January 2004 that exceeded a total actual 
   cost of 300.
  
   COLUMNS: 
   work_order_id, actual_cost.
  
   LOGIC & FILTERS:
   * Data Investigation: Discovered that a single WorkOrderID can appear multiple 
     times in the table (representing different routing steps). 
   * Aggregation: Uses SUM(ActualCost) to calculate the total cost per WorkOrderID.
   * Filters: 
       - WHERE: Used to filter raw rows for the January 2004 period.
       - HAVING: Used to filter the aggregated results (total cost > 300), 
         as WHERE cannot filter aggregate functions.
   * Results are ordered by the total cost to identify the most expensive orders.
*/

SELECT
    WorkOrderID AS work_order_id,
    SUM(ActualCost) AS actual_cost
FROM `tc-da-1.adwentureworks_db.workorderrouting`
WHERE 
    ActualStartDate BETWEEN '2004-01-01' AND '2004-01-31'
GROUP BY 
    work_order_id
HAVING 
    actual_cost > 300
ORDER BY 
    actual_cost DESC;
