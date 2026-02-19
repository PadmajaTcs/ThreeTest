%dw 2.0
output application/json
/*
* Transform the XML file to JSON Output
* 2024-01-22 + Dario Diaz + Mapping the payload to JSON Output
* 2024-06-25 Aurelia Cadar Added new fields
* 20241002 - Marius Paraschiv + Update the mapping based on new requirement
*/
fun locationStruct(locationRefs, dataTime) = ( do {
    ns wd urn:com.workday.report/INT108_-_Generic_Locations_Outbound 
    fun entitiesLoc(entity) = {
        "location": entity.wd#Location,
        "location_id": entity.wd#Reference_ID,
        "location_name": entity.wd#Location_Name,
        "timeZone": entity.wd#Time_Zone,
        "latitude": entity.wd#Latitude,
        "longitude": entity.wd#Longitude,
        "active": entity.wd#Active,
        "locationUsage": entity.wd#Location_Usage,
        "locationType": entity.wd#Location_Type,
        "isWarehouse": entity.wd#Is_Warehouse,
        "isDC": entity.wd#Is_DC,
        "lastUpdateDate": entity.wd#Date_of_Last_Change default "",
        "locationCreationDate": entity.wd#Created_Moment default "",
        "primaryAddress": entity.wd#Primary_Address default "",
        "addressWorkdayID": entity.wd#Reference_ID1 default "",
        "addressLine1": entity.wd#"Address_Line_1" default "",
        "addressLine2": entity.wd#"Address_Line_2" default "",
        "townOrCity":  entity.wd#City default "",
        "postalCode": entity.wd#Postal_Code default "",
        "country": entity.wd#Country default "",
        "countryCode": entity.wd#Country_ISO_Code default "",
        "isShipping": entity.wd#Is_Shipping default "",
        "isBilling": entity.wd#Is_Billing default "",
        "addressCreationDate": entity.wd#Created_Moment default "",
        "inactiveEntryDateTime": entity.wd#Inactive_Entry_Date_Time default "",
        "inactiveEffectiveDate": entity.wd#Inactive_Effective_Date default "",
        "stateCode": entity.wd#State_ISO_Code default "",
        "regionOfCity": entity.wd#Region_of_City default "",
        "countryRegion": entity.wd#Country_Region default "", 
        "addressEffectiveDate": entity.wd#Address_Effective_Date default "",
        "phoneAreaCode": entity.wd#Area_Code default "",
        "phoneCountryCode": entity.wd#Country_Code default "",
        "phoneNumber": entity.wd#Phone_Number default "",
        "isInventory": entity.wd#Is_Inventory default ""
    } 
    ---
    if (!isBlank(dataTime)) 
        locationRefs.wd#Report_Data.*wd#Report_Entry filter ($.wd#Date_of_Last_Change as Date{format:'yyyy-MM-dd'} >= dataTime) map (points, index) -> entitiesLoc(points)
    else 
        locationRefs.wd#Report_Data.*wd#Report_Entry map (values, ofIdx) -> entitiesLoc(values)
    })
---
locationStruct(payload, vars.eventQueryParams.lastUpdateDate)
