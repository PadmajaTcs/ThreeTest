%dw 2.0
output application/json
---
/*
 * File: /papi-bms-scheduler-hq/src/main/resources/dwl/mapping/gsm2one/unexchangerates/unexchangerates-map.dwl
 * Action: Un Exchange rates
 * 2023-04-17 : Jerome Carton : Creation of the mapping file
 * 2023-04-26 : Jerome Carton : Removed "Run Id" from the file and change the value of 'Currency Converter Name' to WHO_CurrencyConverter
 * 2023-09-26 : Jerome Carton : Created the file from Phase 1
 * Description: The file is used to map from GSM to One Network
 * 				We will use the following queries
 * 					queries/gsm2one/unexchangerates/unexchangerates-gsm-select.sql
 * Output file name: CurrencyConversionFactor_IB__< run id from GSM>__<timestamp>.csv 
 */
payload map (element, index) -> {
"#* Currency Converter Enterprise Name": 						"World Health Organization",
"* Currency Converter Organization Name": 						"World Health Organization",
"* Currency Converter Name": 									"WHO_CurrencyConverter",
"* Effective Start Inclusive (yyyy-MM-dd'T'HH:mm:ssZ)": 		element.effective_start_date,
"* Effective End Exclusive (yyyy-MM-dd'T'HH:mm:ssZ)": 			element.effective_end_date,
"* From Currency (AED, AFN, ALL ...)": 							element.from_currency,
"* To Currency (AED, AFN, ALL ...)": 							element.to_currency,
"Factor (#,###.###)": 											element.conversion_rate
}