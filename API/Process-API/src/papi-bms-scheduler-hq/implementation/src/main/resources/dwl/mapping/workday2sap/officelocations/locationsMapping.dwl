%dw 2.0
import first from dw::core::Strings
output application/csv encoding="UTF-8", quoteValues=true
---
vars.locations ++ (vars.sqlData.data map {
	"Location Name": $.locationName first 255,
	"Main Phone Number": "0",
	"Fax Number": "0",
	"Time Zone": "",
	"Street Address": (($.addressLine1 default "") ++ ((" " ++ $.addressLine2) default "")) default "",
	"City": $.townOrCity default "",
	"\"State, Province, Region\"": "",
	"Zip/Postal Code": $.postalCode default "",
	"Country": $.countryCode default "",
	"Status": if($.active == "Active") 1 else 0,
	"Error": ""
})