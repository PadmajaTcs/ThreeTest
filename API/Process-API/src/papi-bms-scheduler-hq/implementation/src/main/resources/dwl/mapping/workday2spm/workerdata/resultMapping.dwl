%dw 2.0
/*
 * 20250314 - Aurelia Cadar - mapping file with function to filter salesforce records after Name
 */
fun filterBySfRecords(data) = data filter (!isEmpty(vars.sfAccounts filter (item) -> item.Name == $.supervisoryOrgName))
output application/java
---
filterBySfRecords((vars.result ++ (vars.sqlData.data map {
    firstName: $.firstName,
    title: $.contact.title,
    lastName: $.lastName,
    middleName: $.middleName,
    fullName: $.fullName,
    email: $.email,
    personId: $.personId,
    supervisoryOrgName: $.position.supervisoryOrgName,
    currentlyActive: $.currentlyActive,
    workPhoneNum: $.position.workPhoneNum,
    workMobileNum: $.position.workMobileNum,
    employeeNumber: $.employeeNumber,
    jobProfileCompGrade: $.position.jobProfileCompGrade,
    jobId: $.position.jobId,
    contrStartDate: $.contracts[0].contrStartDate,
    contrEndDate: $.contracts[0].contrEndDate,
    separationDate: $.worker.separationDate,
    dutyStation: $.position.dutyStation,
    companyCode: $.position.companyCode,
    organizationId: $.position.organizationId,
    spmExternalId: (vars.sfAccounts filter (elem) -> elem.Name == $.position.supervisoryOrgName)[0].External_ID__c
	})) filter (item) -> (!isEmpty(item.supervisoryOrgName) or !isEmpty(item.organizationId)))