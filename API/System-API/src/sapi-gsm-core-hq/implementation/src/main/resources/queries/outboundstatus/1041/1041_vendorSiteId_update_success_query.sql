UPDATE XXPRT_SUPPLIER_DETAILS_OB_STG 
   SET status_flag = 'P'
 WHERE batch_id = :batchId
   AND status_flag != 'F' AND VENDOR_SITE_ID = :vendorSiteId
