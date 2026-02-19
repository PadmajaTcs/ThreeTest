update [SUP].[MS_UpdateWdBpStepStatus]
set processFlag = '1', gsmStatus = '1' , wdStatus = '0'
where batchId = :batchId