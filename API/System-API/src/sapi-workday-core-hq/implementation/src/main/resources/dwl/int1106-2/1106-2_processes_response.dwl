%dw 2.0
/*
 * 20251014 - Aurelia Cadar - Processes response mapping file
 */
output application/json
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
---
{
    processDescription: payload.env#Envelope.env#Body.wd#Get_Import_Processes_Response.wd#Response_Data.wd#Import_Process.wd#Import_Process_Data.wd#Process_Description,
    hireEmployeeId: (payload.env#Envelope.env#Body.wd#Get_Import_Processes_Response.wd#Response_Data.wd#Import_Process.wd#Import_Process_Data.wd#Import_Header_Reference.*ID[?($.@"type" == "Hire_Employee_Event_Data_Load_ID")])[0] 
}