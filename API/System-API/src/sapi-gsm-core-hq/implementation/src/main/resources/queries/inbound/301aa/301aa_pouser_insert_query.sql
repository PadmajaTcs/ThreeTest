INSERT INTO XXTRL_TRAVELLER_IB_STG 
	(BATCH_ID,
	PAYMENT_CURRENCY_EFT1,
	PAYMENT_CURRENCY_EFT2,
	TRAVELLER_ID,
	SUPERVISOR_VENDOR_ID,
	CREATED_ON) 
VALUES 
(:batch_id,
:payment_currency_eft1,
:payment_currency_eft2,
:traveller_id,
:supervisor_vendor_id,
to_date(:created_on, 'DD-MON-YYYY HH24:MI:SS'))