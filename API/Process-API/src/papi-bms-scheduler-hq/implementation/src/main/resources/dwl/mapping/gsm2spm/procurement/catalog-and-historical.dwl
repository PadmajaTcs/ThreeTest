%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceCommons

---
{	
	//Common Fields

	"SPM_UOMDescription__c": 			"Box of 10",
	"SPM_ExternalID__c": 				payload.PO_LINE_ID as String default null,
	"SPM_SupplierName__c": 				payload.SUPPLIER_NAME,
	"SPM_SupplierCountry__c": 			payload.SUPPLIER_COUNTRY,
	"SPM_RegistrationNumber__c": 		payload.REGISTRATION_NUM,
	"SPM_Quantity__c": 					payload.QUANTITY,
	"SPM_RequesterName__c": 			payload.REQUESTOR_NAME,
	"SPM_POEnquiryContact__c": 			payload.PO_ENQUIRY_CONTACT,
	"SPM_ContractType__c": 				payload.CONTRACT_TYPE,
	"SPM_RequestingUnit__c": 			normalizeSpmStringValue(payload.REQUESTING_UNIT),	// Lookup - Account
	
	//In Historical Services there's a field named PO_LAST_APPROVED_DATE
	//If it is the same, then rename on GSM Query to match both names
	"SPM_LastApprovedDate__c": 			payload.LAST_APPROVED_DATE as Date default null,

	
	//Excel != GSM Query
	"SPM_Type__c": 						payload.TYPE,

	
	//Missing in GSM Query
	"SPM_LocalGlobal__c": 				payload.CATALOGUE_TYPE,
	"SPM_EffectiveStartDate__c": 		payload.EFFECTIVE_START_DATE as Date default null,
	"SPM_EffectiveEndDate__c": 			normalizeSpmDate (payload.EFFECTIVE_END_DATE),
	"SPM_POCompletionDate__c": 			payload.PO_COMPLETION_DATE as Date default null,
	"SPM_POLineDeliverableType__c": 	payload.DELIVERY_TYPE,
	"SPM_Country__c": 					payload.COUNTRY,
	"SPM_Status__c": 					payload.PO_Status,
	"SPM_ResponsibleOfficer__c": 		normalizeSpmStringValue(payload.RESP_OFFICER),		// Lookup - Contact
	"SPM_BudgetCentre__c": 				normalizeSpmStringValue(payload.BUDGET_CENTRE),		// Lookup - Account
	"SPM_LTANumber__c": 				payload.BPA_NUMBER,
	
	
	//Only Present in Historical Services
	"SPM_DeliveryDate__c": 				payload.DELIVERY_DATE as Date default null,
	"SPM_LastRevisedBy__c": 			normalizeSpmStringValue(payload.LAST_REVISED_BY),	// Lookup - Contact
	
	
	//Only Present in Historical Goods
	"SPM_Amount__c": 					payload.PO_LINE_AMOUNT,
	"SPM_SupplierCode__c": 				payload.SUPPLIER_NUMBER,
	"SPM_CatalogueNonCatalogue__c": 	payload.REG_LINE_TYPE,
	"SPM_ProductServiceDescription__c": payload.LONG_DESCRIPTION,
	"SPM_BillToLocation__c": 			payload.BILL_TO_LOCATION,
	"SPM_POLineNumber__c": 				payload.PO_LINE_NUMBER,
	"SPM_Greenlight__c": 				payload.GREENLIGHT == "Y",
	"SPM_ConsigneeCountry__c": 			payload.CONSIGNEE_COUNTRY,
	"SPM_ProcurementType__c": 			payload.PROCUREMENT_TYPE,
		
	
	// Only Present in Catalog	
	"SPM_Catalogue__c": 				payload.CATALOGUE,
	"SPM_Category__c": 					payload.CATEGORY,
	"SPM_CatalogueDescription__c": 		payload.CATALOGUE_DESCRIPTION,
	"SPM_CategoryDescription__c": 		payload.CATEGORY_DESCRIPTION,
	"SPM_Region__c": 					payload.MAJOR_OFFICE,
	"SPM_ItemID__c": 					payload.ITEM_ID,
	"SPM_Description__c": 				payload.DESCRIPTION,
	"SPM_DeliveryLeadTime__c": 			payload.SPECIAL_FEATURE,
	"SPM_Manufacturer__c": 				payload.MANUFACTURER,
	"SPM_Perishable__c": 				payload.PERISHABLE,
	"SPM_InformationURL__c": 			payload.INFORMATION_URL,

	
	
	//Present in:
	// - Historical Goods
	// - Catalog
	"SPM_ItemCode__c": 					payload.WHO_ITEM_CODE,
	"SPM_UnitPricePerUOMLC__c": 		payload.UNIT_PRICE,
	"SPM_CountryOfOrigin__c": 			payload.COUNTRY_OF_ORIGIN,
	"SPM_ModeOfShipment__c": 			payload.MODE_OF_SHIPMENT,
	"SPM_CommodityCode__c": 			payload.COMMODITY_CODE,
	"SPM_CommodityCodeDescription__c": 	payload."COMMODITY_CODE_DESCRIPTION",
	"SPM_PurchaseOrder__c": 			payload.PO_NUMBER,
	"SPM_Incoterms__c": 				payload.INCO_TERMS,
	"SPM_SupplierSite__c": 				payload."VENDOR_SITE_ID" as String default null,
	"SPM_ProductCode__c": 				payload.PRODUCT_CODE,
	"SPM_CurrencyCode__c": 				payload.CURRENCY_CODE,
	"SPM_ShippingVolume__c": 			payload.SHIPPING_VOL,
	"SPM_ShippingWeight__c": 			payload.SHIPPING_WT,
	"SPM_KeepCool__c": 					payload.KEEP_COOL,
	"SPM_Hazardous__c": 				payload.HAZARDOUS,
		
	
	
}