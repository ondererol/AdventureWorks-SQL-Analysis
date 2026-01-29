/* TASK 3.2: vendor_information_retrieval_fix
   -------------------------------------------------------------------------
   DESCRIPTION: 
   Fixes a broken query designed to retrieve basic vendor details. 
   Focuses on correcting join logic, alias consistency, and readability.
  
   COLUMNS: 
   vendor_id, contact_id, contact_type_id, name, credit_rating, 
   active_flag, address_id, city.
  
   ISSUE INVESTIGATION & LOGIC:
   * Fixed Inconsistent Aliases: Replaced confusing single-letter aliases (a, b, c) 
     with descriptive names (vendor, vendor_contact, etc.) to clearly identify data sources.
   * Corrected Table References: Resolved execution errors where undefined aliases 
     were referenced in JOIN conditions.
   * Path Correction: Fixed typos in the dataset paths (tc-da-1).
   * Refined Formatting: Applied consistent indentation, capitalized SQL keywords, 
     and placed each column on a new line for better maintainability and debugging.
*/

SELECT 
    vend.VendorId AS vendor_id,
    v_cont.ContactId AS contact_id,
    v_cont.ContactTypeId AS contact_type_id,
    vend.Name AS vendor_name,
    vend.CreditRating AS credit_rating,
    vend.ActiveFlag AS active_flag,
    v_addr.AddressId AS address_id,
    addr.City AS city
FROM `tc-da-1.adwentureworks_db.vendor` AS vend
-- Joining vendor contacts
LEFT JOIN `tc-da-1.adwentureworks_db.vendorcontact` AS v_cont
    ON vend.VendorId = v_cont.VendorId 
-- Joining vendor addresses to get the bridge to Address table
LEFT JOIN `tc-da-1.adwentureworks_db.vendoraddress` AS v_addr
    ON vend.VendorId = v_addr.VendorId
-- Final join to retrieve city information
LEFT JOIN `tc-da-1.adwentureworks_db.address` AS addr
    ON v_addr.AddressID = addr.AddressID;