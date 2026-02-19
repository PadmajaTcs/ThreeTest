%dw 2.0
/*
 * Leonardo Fernandes 28082024 added filters
 * Worker Details 	lastName,emailAddress,departmentCode
 * Job				departmentCode,majorOfficeId
 * 
 */
output application/json
import * from dw::core::Arrays
var filteremail = upper(vars.eventQueryParams.emailAddress default "")
var filterlastname = upper(vars.eventQueryParams.lastName default "")
var filterfirstname = upper(vars.eventQueryParams.firstName default "")
var filterfullname = upper(vars.eventQueryParams.fullName default "")
var filterdepartmentCode = upper(vars.eventQueryParams.departmentCode default "")
var filterjobProfileCompGrade = upper(vars.eventQueryParams.ProfileCompGrade default "")
var filterstaffNetworkId = upper(vars.eventQueryParams.staffNetworkId default "")
var filteremployeeNumber = upper(vars.eventQueryParams.employeeNumber default "")
var filtermajorOfficeId = upper(vars.eventQueryParams.majorOfficeId default "")
var filterprocurementAccess = upper(vars.eventQueryParams.procurementAccess default "")
var filterpersonId = upper(vars.eventQueryParams.personId default "")
var filterpersonType = upper(vars.eventQueryParams.personType default "")

//var filteremail = upper("")
//var filterlastname = upper("")
//var filterfullname = upper("")
//var filterdepartmentCode = upper("")
//var filterjobProfileCompGrade = upper("")
//var filterstaffNetworkId = upper("")
//var filteremployeeNumber = upper("")
//var filtermajorOfficeId = upper("")
//var filterprocurementAccess = upper("")
var disablefilteremail = if (filteremail=="") true else false
var disablefilterlastname = if (filterlastname=="") true else false
var disablefilterfirstname = if (filterfirstname=="") true else false
var disablefilterfullname = if (filterfullname=="") true else false
var disablefilterdepartmentCode = if (filterdepartmentCode=="") true else false
var disablefilterjobProfileCompGrade = if (filterjobProfileCompGrade=="") true else false
var disablefilterstaffNetworkId = if (filterstaffNetworkId=="") true else false
var disablefilteremployeeNumber = if (filteremployeeNumber=="") true else false
var disablefiltermajorOfficeId = if (filtermajorOfficeId=="") true else false
var disablefilterprocurementAccess = if (filterprocurementAccess=="") true else false
var disablefilterpersonId = if (filterpersonId=="") true else false
var disablefilterpersonType = if (filterpersonType=="") true else false

var page = vars.eventQueryParams.page  // Specify which page to display
var pageSize = vars.eventQueryParams.pageSize // Specify number of items per page
var startIndex = (page - 1) * pageSize 
var endIndex = page * pageSize 
---
slice( payload filter ((((upper($.worker.contact.email) contains filteremail) or disablefilteremail) or
						((upper($.workerDetails.contact.email) contains filteremail) or disablefilteremail))
	and (((upper($.workerDetails.contact.lastName) contains filterlastname) or disablefilterlastname)
	or	((upper($.worker.contact.lastName) contains filterlastname) or disablefilterlastname))
	and (((upper($.worker.*position[0].departmentCode) contains filterdepartmentCode) or disablefilterdepartmentCode)
	or	((upper($.workerDetails.*position[0].departmentCode) contains filterdepartmentCode) or disablefilterdepartmentCode)
	or	((upper($.jobs.positions[0].departmentCode) contains filterdepartmentCode) or disablefilterdepartmentCode))
	and ((upper($.workerDetails.*position[0].jobProfileCompGrade) contains filterjobProfileCompGrade) or disablefilterjobProfileCompGrade) 
	and ((upper($.workerDetails.worker.staffNetworkId) contains filterstaffNetworkId) or disablefilterstaffNetworkId) 
	and ((upper($.employeeNumber) contains filteremployeeNumber) or disablefilteremployeeNumber) 
	and (((upper($.workerDetails.*position[0].majorOfficeId) contains filtermajorOfficeId) or disablefiltermajorOfficeId)
	or	((upper($.jobs.*position[0].majorOfficeId) contains filtermajorOfficeId) or disablefiltermajorOfficeId))
	and ((upper($.workerDetails.worker.procurementAccess) contains filterprocurementAccess) or disablefilterprocurementAccess) 
	and ((upper($.fullName) contains filterfullname) or disablefilterfullname)
    and ((upper($.personId) contains filterpersonId) or disablefilterpersonId)
    and ((upper($.userPersonType) contains filterpersonType) or disablefilterpersonType)
    and (((upper($.workerDetails.contact.firstName) contains filterfirstname) or disablefilterfirstname)
    or ((upper($.worker.contact.firstName) contains filterfirstname) or disablefilterfirstname))
), startIndex, endIndex)

