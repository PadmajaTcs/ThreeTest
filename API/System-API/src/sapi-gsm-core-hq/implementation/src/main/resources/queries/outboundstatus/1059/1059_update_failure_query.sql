UPDATE 
	XXTRL_PAID_TRL_DET_OB_STG 
SET 
	status_flag = 'F' 
WHERE 
	batch_id = :batchId 
	AND 
	transaction_id = :transactionId