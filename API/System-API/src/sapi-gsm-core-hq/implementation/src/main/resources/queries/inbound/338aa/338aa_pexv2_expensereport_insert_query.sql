INSERT INTO XXTRL_TRAVEL_CLAIM_IB_STG
           (BATCH_ID, TRAVEL_CLAIM_NUMBER, CONCUR_TR_ID, TRAVEL_TYPE, PAYMENT_TYPE, PAYMENT_CURRENCY_EFT1, PAYMENT_CURRENCY_EFT2, TRAVEL_START_DATE, TRAVEL_END_DATE, LUMPSUM_TRAVEL, CAPACITY, REMARKS, TRAVELLER_ID, SUPERVISOR_VENDOR_ID, SHOW_INDICATOR, CREATED_ON)
VALUES      (
  :batchId,
  :travelClaimNumber,
  :concurTrId,
  :travelType,
  :paymentType,
  :paymentCurrencyEft1,
  :paymentCurrencyEft2,
  to_date(:travelStartDate, 'DD-MON-YYYY HH24:MI:SS'),
  to_date(:travelEndDate, 'DD-MON-YYYY HH24:MI:SS'),
  :lumpsumTravel,
  :capacity,
  :remarks,
  :travellerId,
  :supervisorVendorId,
  :showIndicator,
  to_date(:createdOn, 'DD-MON-YYYY HH24:MI:SS'))
