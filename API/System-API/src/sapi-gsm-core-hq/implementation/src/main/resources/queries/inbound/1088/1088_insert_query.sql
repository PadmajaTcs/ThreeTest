INSERT INTO XXHR_LOC_DETAILS_STG
  (LOCATION_NAME,LOCATION_DESC,SHIP_TO_SITE_FLAG,RECEIVING_SITE_FLAG,BILL_TO_SITE_FLAG,
   ADDRESS_LINE_1,ADDRESS_LINE_2,ADDRESS_LINE_3,TOWN_OR_CITY,COUNTRY,POSTAL_CODE,REGION_1,
   INACTIVE_DATE,LEGAL_ADDRESS_FLAG,ADDRESS_STYLE,TELEPHONE_NUMBER_1,
   CONSIGNEE_CONTACT_NAME,CONSIGNEE_CONTACT_TITLE,LOCATION_REF_ID,INTERNAL_LOCATION,
   CREATION_DATE,BATCH_ID,STATUS_FLAG,RUN_DATE)
VALUES 
  (:locationName,:locationDescription,:shipToSiteFlag,:receivingSiteFlag,:billToSiteFlag,
   :addressLine1,:addressLine2,:addressLine3,:townOrCity,:country,:postalCode,:region1,
   TO_DATE(:inactiveDate,'DD-MM-YYYY HH24:MI:SS'),:legalAddressFlag,:addressStyle,:telephoneNumber1,
   :consigneeContactName,:consigneeContactTitle,:locationRefId,:internalLocation,
   TO_DATE(:creationDate,'DD-MM-YYYY HH24:MI:SS'),:batchId,:statusFlag,TO_DATE(:runDate,'DD-MM-YYYY HH24:MI:SS'))