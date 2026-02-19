%dw 2.0
output application/json
/*
* Transform the Aggregated Response
* 2024-04-17 + Srinu Kayakokula + Mapping the payload to Final Output
*/
var data =Mule::p('workday.orgHierarchy.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
var pay = payload.Envelope.Body.Get_Organizations_Response.Response_Data.*Organization
---
{
"records": (sizeOf(payload.Envelope.Body.Get_Organizations_Response.Response_Data.*Organization)) default 0,
"tenant": (result default[])[0],
"duration": ( defaultdate - (vars.calculateduration_startTime default defaultdate) ),
"data": pay default [] map (item,index) -> {
      orgWid: item.Organization_Reference.*ID filter ($.@'type' == "WID") joinBy "",
      orgRefId: item.Organization_Reference.*ID filter ($.@'type' == "Organization_Reference_ID") joinBy "",
      orgDataRefId: item.Organization_Data.Reference_ID,
      orgDataName: item.Organization_Data.Name,
      orgTypeId: item.Organization_Data.Organization_Type_Reference.*ID filter ($.@'type' == "Organization_Type_ID") joinBy "",
      orgSubTypeId:item.Organization_Data.Organization_Subtype_Reference.*ID filter ($.@'type'== "Organization_Subtype_ID") joinBy  "",
      orgAvailabilityDate: item.Organization_Data.Availibility_Date,
      lastUpdateDate: item.Organization_Data.Last_Updated_DateTime,
      inactive: item.Organization_Data.Inactive,
      orgExtId: item.Organization_Data.External_IDs_Data.*ID filter ($.@'System_ID' == "WD-I") joinBy "",
      orgTopLevelWid: item.Organization_Data.Hierarchy_Data.'Top-Level_Organization_Reference'.*ID filter ($.@'type'=="WID") joinBy "",
      orgTopLevelReferenceId: item.Organization_Data.Hierarchy_Data.'Top-Level_Organization_Reference'.*ID filter ($.@'type'=="Organization_Reference_ID") joinBy ""
}
}