%dw 2.0
output application/java
import * from dwl::commons::gsm2spm::SalesforceCommons


//Constants used fields documentType and SPM_Status__c 
var SUPPLIER_INVOICE      = "AP - Supplier Invoice"
var PURCHASE_ORDER        = "PO - Purchase Order"
var MANUAL_ENCUMBRANCE    = "ENC - Manual Encumbrance"
var REQUISTION            = "REQ - Requistion"
var MANUAL_EXPENDITURE    = "EXP - Manual Expenditure"

fun getSpmDocumentType(documentType) = documentType match {
                            case "Supplier Invoice"   -> SUPPLIER_INVOICE
                            case "Purchase Order"     -> PURCHASE_ORDER
                            case "Manual Encumbrance" -> MANUAL_ENCUMBRANCE
                            case "Requistion"         -> REQUISTION
                            case "Manual Expenditure" -> MANUAL_EXPENDITURE
                            else -> null}

fun getExpenditureType(gsmExpenditureField)   = (gsmExpenditureField splitBy  "-" )[1]
fun getExpenditureTypeId(gsmExpenditureField) = (gsmExpenditureField splitBy  "-" )[0]	

var documentType 		= getSpmDocumentType(payload."DOCUMENT_TYPE")                            
var externalId			= payload."PATEO" as String default null
---
{
	"Name":						    (documentType  ++ " - " ++ externalId) default documentType,
	"SPM_Project__c":				payload."PROJECT_ID" as String default null,					//Lookup
	"ampi__Activity__c":			payload."TASK_ID" as String default null,						//Lookup
	"ampi__Category__c":			getExpenditureType(payload."EXPENDITURE_TYPE"),
	"ampi__Amount_Actual__c":		if (documentType == MANUAL_EXPENDITURE)
										(payload."AMOUNT" as Number default null)
									else null,
	"SPM_PATEO__c":				    externalId,
	"ampi__Description__c":		    payload."DESCRIPTION" as String default null,
	"SPM_Status__c":				if  (documentType == MANUAL_EXPENDITURE) "Expenditure"
									else if (
										(documentType == SUPPLIER_INVOICE) or 
										(documentType == PURCHASE_ORDER) or 
										(documentType == MANUAL_ENCUMBRANCE) or 
										(documentType == REQUISTION)
									)
										"Encumbrance"
									else null,
	"SPM_ExpenditureDate__c":       payload."EXPENDITURE_ITEM_DATE" as Date default null,
	"SPM_ExpenditurePlanID__c":		payload."EXPENDITURE_PLAN_ID" as String default null,           //Lookup for SPM_ExpenditurePlan__c
	"SPM_External_ID__c":			externalId,
	"SPM_OrgUnit__c":				"CEM_INT_" ++ payload."ORGANIZATION_ID" as String default null,	//Lookup
	"SPM_RegistrationTRNumber__c":	payload."REGISTRATION_TR_NUMBER" as String default null,
	"SPM_ReferenceNumber__c":		payload."REFERENCE_NUMBER" as String default null,
	"SPM_EmployeeSupplierID__c":	payload."EMP_SUPPL_ID" as String default null,
	"SPM_EncumbranceAmount__c":     if (documentType == MANUAL_EXPENDITURE)
										(payload."ENCUMBRANCE_AMOUNT" as Number default null)
									else payload."AMOUNT" as Number default null,

	
	//Required
	"ampi__Budget__c":				payload."PROJECT_ID" as String default null,					//Lookup
	"ampi__Reporting_Period__c":	payload."PROJECT_ID" as String default null,				    //Lookup
}