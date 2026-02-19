%dw 2.0
output application/json
---
p("workday.genericpositions.path") ++ "?format=simplexml" ++ 
(if(!isEmpty(vars.QP.lastFunctionallyUpdated)) ("&Last_Functionally_Updated=" ++ vars.QP.lastFunctionallyUpdated) else "") ++
(if(!isEmpty(vars.QP.staffingStatus)) ("&Staffing_Status!Staffing_Interface_Status_for_CRF_ID=" ++ vars.QP.staffingStatus) else "") ++ 
(if(!isEmpty(vars.QP.workerType)) ("&Worker_Type!Worker_Type_ID=" ++ vars.QP.workerType) else "") ++
(if(!isEmpty(vars.QP.positionId)) ("&Position_ID=" ++ vars.QP.positionId) else "")