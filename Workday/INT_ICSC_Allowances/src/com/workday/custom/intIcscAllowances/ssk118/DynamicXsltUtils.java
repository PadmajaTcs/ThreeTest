package com.workday.custom.intIcscAllowances.ssk118;

public class DynamicXsltUtils {

	private final static String pattern01 = "01";
	private final static String pattern02 = "02";
	private final static String pattern03 = "03";
	private final static String pattern04 = "04";
	private final static String pattern05 = "05";
	
	public static DynamicXsltConfiguration getXsltConfiguration(String serviceName, String operationName) {
		DynamicXsltConfiguration returnValue = null;
		
		switch (operationName) {
		case "Import_Eligible_Earnings_Override_Request" :
			returnValue = new DynamicXsltConfiguration(pattern02, serviceName, "wd:Import_Eligible_Earnings_Override_Request", "wd:Eligible_Earnings", new String[] {"wd:Eligible_Earnings_Override_Period_Reference"});
			break;
			
		case "Import_Reported_Time_Blocks_Request" :
			returnValue = new DynamicXsltConfiguration(pattern01, serviceName, "wd:Import_Reported_Time_Blocks_Request", "wd:Reported_Time_Block_Data", null);
			break;
			
		case "Import_Payroll_Input_Request" :
			returnValue = new DynamicXsltConfiguration(pattern02, serviceName, "wd:Import_Payroll_Input_Request", "wd:Payroll_Input_Data", new String[] {"wd:Default_Batch_ID"});
			break;
			
		case "Import_ACA_1095-C_Forms_Data_Request" :
			returnValue = new DynamicXsltConfiguration(pattern03, serviceName, "wd:Import_ACA_1095-C_Forms_Data_Request/wd:ACA_1095-C_Forms_Data", "wd:ACA_1095-C_Form", new String[] {"wd:Calendar_Year_Reference","wd:Company_Reference"});
			break;
			
		case "Import_1098-T_Request" :
			returnValue = new DynamicXsltConfiguration(pattern02, serviceName, "wd:Import_1098-T_Request", "wd:Student_1098-T_Data", new String[] {"wd:ID"});
			break;
			
		case "Import_External_Payroll_Result_Request" :
			returnValue = new DynamicXsltConfiguration(pattern05, serviceName, "wd:Import_External_Payroll_Result_Request", "wd:External_Payroll_Result_Data", new String[] {"wd:Batch_ID","wd:Pay_Group_Reference","wd:Period_End_Date","wd:Pay_Group_Currency_Reference"});
			break;
			
		case "Import_Accounting_Journal_Request" :
			returnValue = new DynamicXsltConfiguration(pattern03, serviceName, "wd:Import_Accounting_Journal_Request", "wd:Accounting_Journal_Data", new String[] {"wd:Accounting_Journal_Reference","wd:Business_Process_Parameters"});
			break;
			
//		case "" :
//			returnValue = new DynamicXsltConfiguration(pattern05, serviceName, "wd:", "wd:", null);
//			break;
//			
//		case "" :
//			returnValue = new DynamicXsltConfiguration(pattern05, serviceName, "wd:", "wd:", null);
//			break;
//			
//		case "" :
//			returnValue = new DynamicXsltConfiguration(pattern05, serviceName, "wd:", "wd:", null);
//			break;
//			
//		case "" :
//			returnValue = new DynamicXsltConfiguration(pattern05, serviceName, "wd:", "wd:", null);
//			break;
			
		default :
			returnValue = new DynamicXsltConfiguration("unknown", serviceName, operationName, null, null);
			break;
		}
		
		return returnValue;
	}
}
