%dw 2.0
output application/json
fun whereClause(params) = [ ("DELETE_FLAG = :deleteFlag") if (!isEmpty(params.deleteFlag)), 
	("REMINDER_1_FLAG IS NULL") if (params.reminder1Flag == "NULL"), 
	("ER_REPORT_ID IS NULL") if (!isEmpty(params.erReportId)), 
	("DATEDIFF(DAY, END_DATE, GETDATE()) BETWEEN " ++ params.dateDifferenceStart ++ " AND " ++ params.dateDifferenceEnd) if(!isEmpty(params.dateDifferenceStart) and !isEmpty(params.dateDifferenceEnd)), 
	("REMINDER_2_FLAG IS NULL") if (params.reminder2Flag == "NULL"), 
	("REMINDER_3_FLAG IS NULL") if (params.reminder3Flag == "NULL"), 
	("DATEDIFF(DAY, END_DATE, GETDATE()) >= " ++ params.dateDifferenceGreater) if (!isEmpty(params.dateDifferenceGreater)), 
	("REMINDER_3_FLAG IS NOT NULL") if (params.reminder3Flag == "NOT NULL"), 
	("DATEDIFF(DAY, END_DATE, GETDATE()) < " ++ params.dateDifferenceLower) if (!isEmpty(params.dateDifferenceLower)), 
	("DELIN_FLAG IS NULL") if (params.delinFlag == "NULL")
]
---
{
    query: "SELECT * from " ++ p("azure.config.472.table") ++ " WHERE " ++ (whereClause(vars.eventQueryParams) joinBy(" AND ")),
    params: {
        (deleteFlag: vars.eventQueryParams.deleteFlag) if (!isEmpty(vars.eventQueryParams.deleteFlag))
    }
}