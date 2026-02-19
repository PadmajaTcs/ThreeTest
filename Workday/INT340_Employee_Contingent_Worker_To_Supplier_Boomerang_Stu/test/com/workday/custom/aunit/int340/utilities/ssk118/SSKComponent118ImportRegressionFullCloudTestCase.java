package com.workday.custom.aunit.int340.utilities.ssk118;

import java.util.List;

import org.apache.commons.lang3.StringUtils;

import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int340.utilities.UtilitiesTestCase;
import com.workday.custom.int340.SSKUtils;

@AssemblyTest(project="INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu")
public class SSKComponent118ImportRegressionFullCloudTestCase extends UtilitiesTestCase {

	public static final String PROP_PARAMETER_IN_PROCESS_WID = "inProcessWID";
	public static final String PROP_LOCAL_NODE_NAME = "localRootNodeName118";
	public static final String PROP_PARAMETER_IN_LOG_SUCCESS = "inIsLogSuccessfulRecords";
	public static final String PROP_LOCAL_XSLT_USES_FLEXLOG = "localIsXsltUsesFlexLog118";
	public static final String PROP_LOCAL_FLEXLOG_TARGET = "localFlexLogTarget118";
	public static final String PROP_LOCAL_CUSTOM_FX_PATH = "localFlexLogCustomFunctionPath118";
	public static final String PROP_LOCAL_XSLT_PATH = "localXsltFilePath118";

	public static final String PROP_LOCAL_SSK118_XSLT_MESSAGES = "localXsltMessages118";
	
	public static final String VALUE_CUSTOM_FX_FILE = "xslt/ssk118/Function_Placeholder_for_FlexLog.xsl";
	public static final String VALUE_DATA_PREFIX = "test/ssk/ssk118/SSK118_localPreTransformData118_";
	public static final String VALUE_XSLT_PATH = "xslt/ssk118/REQUEST.xsl";
	
	public static final String VAR_SOURCE = "localPreTransformData118";
	
	private String request = "";
	
	private String successSummary = "";
	private String errorSummary = "";
	
	private String successDetail = "No Errors were reported";
	private String errorDetail0 = "Testing a Line_Number Zero Error applicable to the whole import job and not any specific record";
	private String errorDetail5 = "Invalid ID value.  &apos;5&apos; is a line position evenly divisible by 5 and therefore is not a valid value for type = &apos;AUnit Test&apos;";
	private String errorDetail10 = "Invalid ID value.  &apos;10&apos; is a line position evenly divisible by 5 and therefore is not a valid value for type = &apos;AUnit Test&apos;";
	
	private String success = "info";
	private String error = "error";
	
	private String code = "11802";
	private String localIn = "Call_CloudLogXSLTMessages_Dynamic_118";
	
	private String data5 = "";
	private String data10 = "";
	
	private String[] expectedMessages = new String[11];
	private boolean isNotYetImplemented = false;
	
	@Override
	protected void setUp() throws Exception {
		super.setUp();
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_WID, VALUE_WID_1);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, true);

		ctx.setProperty(PROP_LOCAL_XSLT_USES_FLEXLOG, false);
		ctx.setProperty(PROP_LOCAL_FLEXLOG_TARGET, "notUsed");
		
		ctx.setProperty(PROP_LOCAL_CUSTOM_FX_PATH, SSKUtils.getContextualURL(ctx, VALUE_CUSTOM_FX_FILE));
	}
	
	private void configureTest(String nameOverride) throws Exception {
		request = (nameOverride == null) ? getName().substring(4) : nameOverride;
		successSummary = "Success - " + request;
		errorSummary = "Error - " + request;
		
		ctx.setProperty(PROP_LOCAL_NODE_NAME, request);
		
		ctx.setProperty(PROP_LOCAL_XSLT_PATH, VALUE_XSLT_PATH.replace("REQUEST", request));
		setVariable(VAR_SOURCE, VALUE_DATA_PREFIX + request + ".xml", CONTENT_TYPE_TEXT_XML);
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Accounting_Journal_Request() throws Exception {
		configureTest(null);
		
		data5 = "&lt;wd:Journal_Entry_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Line_Order&gt;5&lt;/wd:Line_Order&gt; &lt;wd:Ledger_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Ledger_Account_ID&quot; wd:parent_id=&quot;idAccountSet&quot; wd:parent_type=&quot;Account_Set_ID&quot;&gt;idLedger05&lt;/wd:ID&gt; &lt;/wd:Ledger_Account_Reference&gt; &lt;wd:Debit_Amount&gt;1005.00&lt;/wd:Debit_Amount&gt; &lt;wd:Currency_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;USD&lt;/wd:ID&gt; &lt;/wd:Currency_Reference&gt; &lt;/wd:Journal_Entry_Line_Replacement_Data&gt;";
		data10 = "&lt;wd:Journal_Entry_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Line_Order&gt;10&lt;/wd:Line_Order&gt; &lt;wd:Ledger_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Ledger_Account_ID&quot; wd:parent_id=&quot;idAccountSet&quot; wd:parent_type=&quot;Account_Set_ID&quot;&gt;idLedger10&lt;/wd:ID&gt; &lt;/wd:Ledger_Account_Reference&gt; &lt;wd:Credit_Amount&gt;1010.00&lt;/wd:Credit_Amount&gt; &lt;wd:Currency_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;USD&lt;/wd:ID&gt; &lt;/wd:Currency_Reference&gt; &lt;/wd:Journal_Entry_Line_Replacement_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Company_Reference_ID = idCompany Accounting_Journal_ID = idJournal";
			String extraLedger = " Ledger_Account_ID = idLedger" + StringUtils.leftPad(String.valueOf(x), 2, "0");

			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail + extraLedger, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail + extraLedger, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + extraLedger, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Reported_Time_Blocks_Request() throws Exception {
		configureTest(null);
		
		data5 = "&lt;wd:Reported_Time_Block_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:ID&gt;RTBD_5&lt;/wd:ID&gt; &lt;wd:Time_Entry_Code_Reference&gt; &lt;wd:ID wd:type=&quot;Time_Code_Reference_ID&quot;&gt;Time_Code_21005&lt;/wd:ID&gt; &lt;/wd:Time_Entry_Code_Reference&gt; &lt;wd:Date&gt;2023-04-06&lt;/wd:Date&gt; &lt;wd:Quantity&gt;5.00&lt;/wd:Quantity&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_21005&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;/wd:Reported_Time_Block_Data&gt;";
		data10 = "&lt;wd:Reported_Time_Block_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:ID&gt;RTBD_10&lt;/wd:ID&gt; &lt;wd:Time_Entry_Code_Reference&gt; &lt;wd:ID wd:type=&quot;Time_Code_Reference_ID&quot;&gt;Time_Code_21010&lt;/wd:ID&gt; &lt;/wd:Time_Entry_Code_Reference&gt; &lt;wd:Date&gt;2023-04-06&lt;/wd:Date&gt; &lt;wd:Quantity&gt;10.00&lt;/wd:Quantity&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_21010&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;/wd:Reported_Time_Block_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = " + getEmployeeID(x) + " Time_Code_Reference_ID = Time_Code_" + getEmployeeID(x) + " Quantity = " + String.valueOf(x) + ".00";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Payroll_Offcycle_Payment_Request() throws Exception {
		configureTest("Import_Payroll_Off-cycle_Payment_Request");
		
		data5 = "&lt;wd:Payroll_Off-cycle_Payment_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Payment_ID&gt;PAYMENT_5&lt;/wd:Payment_ID&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Payment_Date&gt;2008-09-29&lt;/wd:Payment_Date&gt; &lt;wd:Period_Date&gt;2014-09-18&lt;/wd:Period_Date&gt; &lt;wd:Payment_Priority&gt;1&lt;/wd:Payment_Priority&gt; &lt;wd:Result_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Payroll_Off-cycle_Type_ID&quot;&gt;ManualPayment&lt;/wd:ID&gt; &lt;/wd:Result_Type_Reference&gt; &lt;wd:Reason_Reference&gt; &lt;wd:ID wd:type=&quot;Action_Reason_ID&quot;&gt;REASON_5&lt;/wd:ID&gt; &lt;/wd:Reason_Reference&gt; &lt;wd:Manual_Payment_Data&gt; &lt;wd:Net_Amount&gt;5.00&lt;/wd:Net_Amount&gt; &lt;wd:Check_Number&gt;1005&lt;/wd:Check_Number&gt; &lt;wd:Bank_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Bank_Account_ID&quot;&gt;BANK_ACCOUNT_5&lt;/wd:ID&gt; &lt;/wd:Bank_Account_Reference&gt; &lt;/wd:Manual_Payment_Data&gt; &lt;/wd:Payroll_Off-cycle_Payment_Data&gt;";
		data10 = "&lt;wd:Payroll_Off-cycle_Payment_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Payment_ID&gt;PAYMENT_10&lt;/wd:Payment_ID&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Payment_Date&gt;2008-09-29&lt;/wd:Payment_Date&gt; &lt;wd:Period_Date&gt;2014-09-18&lt;/wd:Period_Date&gt; &lt;wd:Payment_Priority&gt;1&lt;/wd:Payment_Priority&gt; &lt;wd:Result_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Payroll_Off-cycle_Type_ID&quot;&gt;ManualPayment&lt;/wd:ID&gt; &lt;/wd:Result_Type_Reference&gt; &lt;wd:Reason_Reference&gt; &lt;wd:ID wd:type=&quot;Action_Reason_ID&quot;&gt;REASON_10&lt;/wd:ID&gt; &lt;/wd:Reason_Reference&gt; &lt;wd:Manual_Payment_Data&gt; &lt;wd:Net_Amount&gt;10.00&lt;/wd:Net_Amount&gt; &lt;wd:Check_Number&gt;1010&lt;/wd:Check_Number&gt; &lt;wd:Bank_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Bank_Account_ID&quot;&gt;BANK_ACCOUNT_10&lt;/wd:ID&gt; &lt;/wd:Bank_Account_Reference&gt; &lt;/wd:Manual_Payment_Data&gt; &lt;/wd:Payroll_Off-cycle_Payment_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Payment ID = PAYMENT_" + String.valueOf(x) + " for Employee_ID = " + getEmployeeID(x) + " Payroll_Off-cycle_Type_ID = ManualPayment on 2008-09-29";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Ad_hoc_Bank_Transaction_Request() throws Exception {
		configureTest(null);
		
		data5 = "&lt;wd:Transaction_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Line_Order&gt;5&lt;/wd:Line_Order&gt; &lt;wd:Ledger_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Ledger_Account_ID&quot; wd:parent_id=&quot;idAccountSet&quot; wd:parent_type=&quot;Account_Set_ID&quot;&gt;LEDGER_5&lt;/wd:ID&gt; &lt;/wd:Ledger_Account_Reference&gt; &lt;wd:Line_Amount&gt;5000.00&lt;/wd:Line_Amount&gt; &lt;/wd:Transaction_Line_Replacement_Data&gt;";
		data10 = "&lt;wd:Transaction_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Line_Order&gt;10&lt;/wd:Line_Order&gt; &lt;wd:Ledger_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Ledger_Account_ID&quot; wd:parent_id=&quot;idAccountSet&quot; wd:parent_type=&quot;Account_Set_ID&quot;&gt;LEDGER_10&lt;/wd:ID&gt; &lt;/wd:Ledger_Account_Reference&gt; &lt;wd:Line_Amount&gt;10000.00&lt;/wd:Line_Amount&gt; &lt;/wd:Transaction_Line_Replacement_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String zeroDetail = " for Bank_Account_ID = BANK_ACCOUNT-00 Company_Reference_ID = COMPANY-00 on 2023-04-06 of transaction total 55000.00";
			String extraDetail = " for Bank_Account_ID = BANK_ACCOUNT-00 Company_Reference_ID = COMPANY-00 on 2023-04-06 for line amount " + String.valueOf(x) + "000.00 of transaction total 55000.00";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + zeroDetail, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Time_Clock_Events_Request() throws Exception {
		configureTest(null);
		
		data5 = "&lt;wd:Time_Clock_Event_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Employee_ID&gt;21005&lt;/wd:Employee_ID&gt; &lt;wd:Position_ID&gt;POS_21005&lt;/wd:Position_ID&gt; &lt;wd:Time_Clock_Event_Date_Time&gt;2007-10-26T06:36:28&lt;/wd:Time_Clock_Event_Date_Time&gt; &lt;wd:Time_Entry_Code&gt;TIME_CODE_5&lt;/wd:Time_Entry_Code&gt; &lt;wd:Clock_Event_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Clock_Event_Type&quot;&gt;EVENT_5&lt;/wd:ID&gt; &lt;/wd:Clock_Event_Type_Reference&gt; &lt;/wd:Time_Clock_Event_Data&gt;";
		data10 = "&lt;wd:Time_Clock_Event_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Employee_ID&gt;21010&lt;/wd:Employee_ID&gt; &lt;wd:Position_ID&gt;POS_21010&lt;/wd:Position_ID&gt; &lt;wd:Time_Clock_Event_Date_Time&gt;2007-10-26T06:36:28&lt;/wd:Time_Clock_Event_Date_Time&gt; &lt;wd:Time_Entry_Code&gt;TIME_CODE_10&lt;/wd:Time_Entry_Code&gt; &lt;wd:Clock_Event_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Clock_Event_Type&quot;&gt;EVENT_10&lt;/wd:ID&gt; &lt;/wd:Clock_Event_Type_Reference&gt; &lt;/wd:Time_Clock_Event_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetailBase = " Employee ID = "+ getEmployeeID(x) +" Position ID = POS_"+ getEmployeeID(x) +" Clock_Event_Type = EVENT_" + String.valueOf(x);
			String extraDetailFull = extraDetailBase + " at 2007-10-26T06:36:28";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetailFull, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetailFull, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else if (x == 1) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetailBase, VALUE_WID_1, "", localIn, "");
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetailFull, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Time_Off_Request_Event_Batch_Request() throws Exception {
		configureTest(null);
		
		data5 = "&lt;wd:Enter_Time_Off_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Enter_Time_Off_Entry_Data&gt; &lt;wd:Date&gt;2023-04-06&lt;/wd:Date&gt; &lt;wd:Requested&gt;1&lt;/wd:Requested&gt; &lt;wd:Time_Off_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Time_Off_Type_ID&quot;&gt;VACATION&lt;/wd:ID&gt; &lt;/wd:Time_Off_Type_Reference&gt; &lt;/wd:Enter_Time_Off_Entry_Data&gt; &lt;wd:Enter_Time_Off_Entry_Data&gt; &lt;wd:Date&gt;2023-04-07&lt;/wd:Date&gt; &lt;wd:Requested&gt;1&lt;/wd:Requested&gt; &lt;wd:Time_Off_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Time_Off_Type_ID&quot;&gt;SICK&lt;/wd:ID&gt; &lt;/wd:Time_Off_Type_Reference&gt; &lt;/wd:Enter_Time_Off_Entry_Data&gt; &lt;/wd:Enter_Time_Off_Data&gt;";
		data10 = "&lt;wd:Enter_Time_Off_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Enter_Time_Off_Entry_Data&gt; &lt;wd:Date&gt;2023-04-06&lt;/wd:Date&gt; &lt;wd:Requested&gt;1&lt;/wd:Requested&gt; &lt;wd:Time_Off_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Time_Off_Type_ID&quot;&gt;VACATION&lt;/wd:ID&gt; &lt;/wd:Time_Off_Type_Reference&gt; &lt;/wd:Enter_Time_Off_Entry_Data&gt; &lt;wd:Enter_Time_Off_Entry_Data&gt; &lt;wd:Date&gt;2023-04-07&lt;/wd:Date&gt; &lt;wd:Requested&gt;1&lt;/wd:Requested&gt; &lt;wd:Time_Off_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Time_Off_Type_ID&quot;&gt;SICK&lt;/wd:ID&gt; &lt;/wd:Time_Off_Type_Reference&gt; &lt;/wd:Enter_Time_Off_Entry_Data&gt; &lt;/wd:Enter_Time_Off_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = "+ getEmployeeID(x) +" on 2023-04-06 on 2023-04-07";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_Compensation_Change_Request() throws Exception {
		configureTest(null);
		
		data5 = "&lt;wd:Request_Compensation_Request_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;wd:Comment_Data&gt; &lt;wd:Comment&gt;Attachment for a unit test&lt;/wd:Comment&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21001&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;/wd:Comment_Data&gt; &lt;wd:Business_Process_Attachment_Data&gt; &lt;wd:File_Name&gt;file-name.txt&lt;/wd:File_Name&gt; &lt;wd:Event_Attachment_Description&gt;The Attachment&lt;/wd:Event_Attachment_Description&gt; &lt;wd:Event_Attachment_Category_Reference&gt; &lt;wd:ID wd:type=&quot;Document_Category_ID&quot;&gt;DOCUMENT_CATEGORY&lt;/wd:ID&gt; &lt;/wd:Event_Attachment_Category_Reference&gt; &lt;wd:File&gt;c29ub3Jhcw==&lt;/wd:File&gt; &lt;wd:Content_Type&gt;text/plain&lt;/wd:Content_Type&gt; &lt;/wd:Business_Process_Attachment_Data&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Request_Compensation_Change_Data&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Compensation_Change_Date&gt;2023-04-07&lt;/wd:Compensation_Change_Date&gt; &lt;wd:Compensation_Change_Data&gt; &lt;wd:Reason_Reference&gt; &lt;wd:ID wd:type=&quot;General_Event_Subcategory_ID&quot;&gt;REASON_5&lt;/wd:ID&gt; &lt;/wd:Reason_Reference&gt; &lt;wd:Primary_Compensation_Basis&gt;5000.00&lt;/wd:Primary_Compensation_Basis&gt; &lt;/wd:Compensation_Change_Data&gt; &lt;/wd:Request_Compensation_Change_Data&gt; &lt;/wd:Request_Compensation_Request_Information_HV&gt;";
		data10 = "&lt;wd:Request_Compensation_Request_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;wd:Comment_Data&gt; &lt;wd:Comment&gt;Attachment for a unit test&lt;/wd:Comment&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21001&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;/wd:Comment_Data&gt; &lt;wd:Business_Process_Attachment_Data&gt; &lt;wd:File_Name&gt;file-name.txt&lt;/wd:File_Name&gt; &lt;wd:Event_Attachment_Description&gt;The Attachment&lt;/wd:Event_Attachment_Description&gt; &lt;wd:Event_Attachment_Category_Reference&gt; &lt;wd:ID wd:type=&quot;Document_Category_ID&quot;&gt;DOCUMENT_CATEGORY&lt;/wd:ID&gt; &lt;/wd:Event_Attachment_Category_Reference&gt; &lt;wd:File&gt;c29ub3Jhcw==&lt;/wd:File&gt; &lt;wd:Content_Type&gt;text/plain&lt;/wd:Content_Type&gt; &lt;/wd:Business_Process_Attachment_Data&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Request_Compensation_Change_Data&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Compensation_Change_Date&gt;2023-04-07&lt;/wd:Compensation_Change_Date&gt; &lt;wd:Compensation_Change_Data&gt; &lt;wd:Reason_Reference&gt; &lt;wd:ID wd:type=&quot;General_Event_Subcategory_ID&quot;&gt;REASON_10&lt;/wd:ID&gt; &lt;/wd:Reason_Reference&gt; &lt;wd:Primary_Compensation_Basis&gt;10000.00&lt;/wd:Primary_Compensation_Basis&gt; &lt;/wd:Compensation_Change_Data&gt; &lt;/wd:Request_Compensation_Change_Data&gt; &lt;/wd:Request_Compensation_Request_Information_HV&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_OneTime_Payment_Request() throws Exception {
		configureTest("Import_Request_One-Time_Payment_Request");
		
		data5 = "&lt;wd:Request_One-Time_Payment_Request_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:One-Time_Payment_Data&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Effective_Date&gt;2023-04-07&lt;/wd:Effective_Date&gt; &lt;wd:One-Time_Payment_Sub_Data&gt; &lt;wd:One_Time_Payment_Plan_Reference&gt; &lt;wd:ID wd:type=&quot;One-Time_Payment_Plan_ID&quot;&gt;OTP_PLAN_5&lt;/wd:ID&gt; &lt;/wd:One_Time_Payment_Plan_Reference&gt; &lt;wd:Amount&gt;5000.00&lt;/wd:Amount&gt; &lt;/wd:One-Time_Payment_Sub_Data&gt; &lt;/wd:One-Time_Payment_Data&gt; &lt;/wd:Request_One-Time_Payment_Request_Information_HV&gt;";
		data10 = "&lt;wd:Request_One-Time_Payment_Request_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:One-Time_Payment_Data&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Effective_Date&gt;2023-04-07&lt;/wd:Effective_Date&gt; &lt;wd:One-Time_Payment_Sub_Data&gt; &lt;wd:One_Time_Payment_Plan_Reference&gt; &lt;wd:ID wd:type=&quot;One-Time_Payment_Plan_ID&quot;&gt;OTP_PLAN_10&lt;/wd:ID&gt; &lt;/wd:One_Time_Payment_Plan_Reference&gt; &lt;wd:Amount&gt;10000.00&lt;/wd:Amount&gt; &lt;/wd:One-Time_Payment_Sub_Data&gt; &lt;/wd:One-Time_Payment_Data&gt; &lt;/wd:Request_One-Time_Payment_Request_Information_HV&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Load ID = OTP-REQUEST for Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Payroll_Result_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:External_Payroll_Result_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Check_Number&gt;CHK-21005&lt;/wd:Check_Number&gt; &lt;/wd:External_Payroll_Result_Data&gt;";
		data10 = "&lt;wd:External_Payroll_Result_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Check_Number&gt;CHK-21010&lt;/wd:Check_Number&gt; &lt;/wd:External_Payroll_Result_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Batch ID = SSK for Organization_Reference_ID = PAYGROUP end 2023-04-17 Employee_ID = "+ getEmployeeID(x) + " Check No. = CHK-" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Work_Contact_Information_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Change_Work_Contact_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Work_Contact_Information_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Person_Contact_Information_Data&gt; &lt;wd:Person_Email_Information_Data wd:Replace_All=&quot;true&quot;&gt; &lt;wd:Email_Information_Data wd:Delete=&quot;true&quot;&gt; &lt;wd:Email_Data&gt; &lt;wd:Email_Address&gt;21005@test.com&lt;/wd:Email_Address&gt; &lt;/wd:Email_Data&gt; &lt;/wd:Email_Information_Data&gt; &lt;/wd:Person_Email_Information_Data&gt; &lt;/wd:Person_Contact_Information_Data&gt; &lt;/wd:Change_Work_Contact_Information_Data&gt; &lt;/wd:Change_Work_Contact_Information_HV&gt;";
		data10 = "&lt;wd:Change_Work_Contact_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Work_Contact_Information_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Person_Contact_Information_Data&gt; &lt;wd:Person_Email_Information_Data wd:Replace_All=&quot;true&quot;&gt; &lt;wd:Email_Information_Data wd:Delete=&quot;true&quot;&gt; &lt;wd:Email_Data&gt; &lt;wd:Email_Address&gt;21010@test.com&lt;/wd:Email_Address&gt; &lt;/wd:Email_Data&gt; &lt;/wd:Email_Information_Data&gt; &lt;/wd:Person_Email_Information_Data&gt; &lt;/wd:Person_Contact_Information_Data&gt; &lt;/wd:Change_Work_Contact_Information_Data&gt; &lt;/wd:Change_Work_Contact_Information_HV&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Event ID = SSK for Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_Leave_of_Absence_Events_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Request_Leave_of_Absence_Event xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Leave_Request_Data&gt; &lt;wd:Leave_of_Absence_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Leave_of_Absence_Type_ID&quot;&gt;LEAVE_21005&lt;/wd:ID&gt; &lt;/wd:Leave_of_Absence_Type_Reference&gt; &lt;wd:First_Day_of_Leave&gt;2023-04-14&lt;/wd:First_Day_of_Leave&gt; &lt;wd:Estimated_Last_Day_of_Leave&gt;2023-04-15&lt;/wd:Estimated_Last_Day_of_Leave&gt; &lt;/wd:Leave_Request_Data&gt; &lt;/wd:Request_Leave_of_Absence_Event&gt;";
		data10 = "&lt;wd:Request_Leave_of_Absence_Event xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Leave_Request_Data&gt; &lt;wd:Leave_of_Absence_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Leave_of_Absence_Type_ID&quot;&gt;LEAVE_21010&lt;/wd:ID&gt; &lt;/wd:Leave_of_Absence_Type_Reference&gt; &lt;wd:First_Day_of_Leave&gt;2023-04-14&lt;/wd:First_Day_of_Leave&gt; &lt;wd:Estimated_Last_Day_of_Leave&gt;2023-04-15&lt;/wd:Estimated_Last_Day_of_Leave&gt; &lt;/wd:Leave_Request_Data&gt; &lt;/wd:Request_Leave_of_Absence_Event&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = "+ getEmployeeID(x) + " Leave_of_Absence_Type_ID = LEAVE_"+ getEmployeeID(x) + " from 2023-04-14 to 2023-04-15";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Employee_Awards_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Employee_Award_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Employee_Award_Identification&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;/wd:Employee_Award_Identification&gt; &lt;/wd:Employee_Award_Data&gt;";
		data10 = "&lt;wd:Employee_Award_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Employee_Award_Identification&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;/wd:Employee_Award_Identification&gt; &lt;/wd:Employee_Award_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Compensation_Review_Event_ID = SSK Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Hire_Employee_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Hire_Employee_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Hire_Employee_Data&gt; &lt;wd:Applicant_Data&gt; &lt;wd:Applicant_ID&gt;APPLICANT-21005&lt;/wd:Applicant_ID&gt; &lt;wd:Personal_Data&gt; &lt;wd:Universal_ID&gt;UNIVERSAL-21005&lt;/wd:Universal_ID&gt; &lt;wd:Name_Data&gt; &lt;wd:Legal_Name_Data&gt; &lt;wd:Name_Detail_Data&gt; &lt;wd:First_Name&gt;Firstname&lt;/wd:First_Name&gt; &lt;wd:Last_Name&gt;Lastname&lt;/wd:Last_Name&gt; &lt;/wd:Name_Detail_Data&gt; &lt;/wd:Legal_Name_Data&gt; &lt;/wd:Name_Data&gt; &lt;/wd:Personal_Data&gt; &lt;/wd:Applicant_Data&gt; &lt;wd:Hire_Employee_Event_Data&gt; &lt;wd:Position_Details&gt; &lt;wd:Job_Profile_Reference&gt; &lt;wd:ID wd:type=&quot;Job_Profile_ID&quot;&gt;PROFILE_21005&lt;/wd:ID&gt; &lt;/wd:Job_Profile_Reference&gt; &lt;wd:Location_Reference&gt; &lt;wd:ID wd:type=&quot;Location_ID&quot;&gt;LOCATION_21005&lt;/wd:ID&gt; &lt;/wd:Location_Reference&gt; &lt;/wd:Position_Details&gt; &lt;/wd:Hire_Employee_Event_Data&gt; &lt;/wd:Hire_Employee_Data&gt; &lt;/wd:Hire_Employee_Information_HV&gt;";
		data10 = "&lt;wd:Hire_Employee_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Hire_Employee_Data&gt; &lt;wd:Applicant_Data&gt; &lt;wd:Applicant_ID&gt;APPLICANT-21010&lt;/wd:Applicant_ID&gt; &lt;wd:Personal_Data&gt; &lt;wd:Universal_ID&gt;UNIVERSAL-21010&lt;/wd:Universal_ID&gt; &lt;wd:Name_Data&gt; &lt;wd:Legal_Name_Data&gt; &lt;wd:Name_Detail_Data&gt; &lt;wd:First_Name&gt;Firstname&lt;/wd:First_Name&gt; &lt;wd:Last_Name&gt;Lastname&lt;/wd:Last_Name&gt; &lt;/wd:Name_Detail_Data&gt; &lt;/wd:Legal_Name_Data&gt; &lt;/wd:Name_Data&gt; &lt;/wd:Personal_Data&gt; &lt;/wd:Applicant_Data&gt; &lt;wd:Hire_Employee_Event_Data&gt; &lt;wd:Position_Details&gt; &lt;wd:Job_Profile_Reference&gt; &lt;wd:ID wd:type=&quot;Job_Profile_ID&quot;&gt;PROFILE_21010&lt;/wd:ID&gt; &lt;/wd:Job_Profile_Reference&gt; &lt;wd:Location_Reference&gt; &lt;wd:ID wd:type=&quot;Location_ID&quot;&gt;LOCATION_21010&lt;/wd:ID&gt; &lt;/wd:Location_Reference&gt; &lt;/wd:Position_Details&gt; &lt;/wd:Hire_Employee_Event_Data&gt; &lt;/wd:Hire_Employee_Data&gt; &lt;/wd:Hire_Employee_Information_HV&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " Job_Profile_ID = PROFILE_"+ getEmployeeID(x) + " Location_ID = LOCATION_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + " for Applicant ID = APPLICANT-" + getEmployeeID(x) + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + " for Applicant ID = APPLICANT-" + getEmployeeID(x) + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else if (x == 1 || x == 6) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Applicant_ID = Applicant_" + getEmployeeID(x) + extraDetail, VALUE_WID_1, "", localIn, "");
			} else if (x == 2 || x == 7) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Former_Worker_ID = Former_Worker_" + getEmployeeID(x) + extraDetail, VALUE_WID_1, "", localIn, "");
			} else if (x == 3 || x == 8) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Student_ID = Student_" + getEmployeeID(x) + extraDetail, VALUE_WID_1, "", localIn, "");
			} else if (x == 4 || x == 9) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Academic_Affiliate_ID = Academic_Affiliate_" + getEmployeeID(x) + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_Return_from_Leave_Batch_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Request_Return_from_Leave_Event xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Leaves_Returning_from_Data&gt; &lt;wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:ID wd:type=&quot;Request_Leave_of_Absence_ID&quot;&gt;ABSENCE-1_21005&lt;/wd:ID&gt; &lt;/wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:Actual_Last_Day_of_Leave&gt;2023-04-14&lt;/wd:Actual_Last_Day_of_Leave&gt; &lt;/wd:Leaves_Returning_from_Data&gt; &lt;wd:Leaves_Returning_from_Data&gt; &lt;wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:ID wd:type=&quot;Request_Leave_of_Absence_ID&quot;&gt;ABSENCE-2_21005&lt;/wd:ID&gt; &lt;/wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:Actual_Last_Day_of_Leave&gt;2023-04-15&lt;/wd:Actual_Last_Day_of_Leave&gt; &lt;/wd:Leaves_Returning_from_Data&gt; &lt;/wd:Request_Return_from_Leave_Event&gt;";
		data10 = "&lt;wd:Request_Return_from_Leave_Event xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Leaves_Returning_from_Data&gt; &lt;wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:ID wd:type=&quot;Request_Leave_of_Absence_ID&quot;&gt;ABSENCE-1_21010&lt;/wd:ID&gt; &lt;/wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:Actual_Last_Day_of_Leave&gt;2023-04-14&lt;/wd:Actual_Last_Day_of_Leave&gt; &lt;/wd:Leaves_Returning_from_Data&gt; &lt;wd:Leaves_Returning_from_Data&gt; &lt;wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:ID wd:type=&quot;Request_Leave_of_Absence_ID&quot;&gt;ABSENCE-2_21010&lt;/wd:ID&gt; &lt;/wd:Request_Leave_of_Absence_Reference&gt; &lt;wd:Actual_Last_Day_of_Leave&gt;2023-04-15&lt;/wd:Actual_Last_Day_of_Leave&gt; &lt;/wd:Leaves_Returning_from_Data&gt; &lt;/wd:Request_Return_from_Leave_Event&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = "+ getEmployeeID(x) + " Request_Leave_of_Absence_ID = ABSENCE-1_" + getEmployeeID(x) + " Ending On 2023-04-14 Request_Leave_of_Absence_ID = ABSENCE-2_" + getEmployeeID(x) + " Ending On 2023-04-15";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Home_Contact_Information_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Change_Home_Contact_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Home_Contact_Information_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Person_Contact_Information_Data&gt; &lt;wd:Person_Email_Information_Data wd:Replace_All=&quot;true&quot;&gt; &lt;wd:Email_Information_Data wd:Delete=&quot;true&quot;&gt; &lt;wd:Email_Data&gt; &lt;wd:Email_Address&gt;21005@test.com&lt;/wd:Email_Address&gt; &lt;/wd:Email_Data&gt; &lt;/wd:Email_Information_Data&gt; &lt;/wd:Person_Email_Information_Data&gt; &lt;/wd:Person_Contact_Information_Data&gt; &lt;/wd:Change_Home_Contact_Information_Data&gt; &lt;/wd:Change_Home_Contact_Information_HV&gt;";
		data10 = "&lt;wd:Change_Home_Contact_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Home_Contact_Information_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Person_Contact_Information_Data&gt; &lt;wd:Person_Email_Information_Data wd:Replace_All=&quot;true&quot;&gt; &lt;wd:Email_Information_Data wd:Delete=&quot;true&quot;&gt; &lt;wd:Email_Data&gt; &lt;wd:Email_Address&gt;21010@test.com&lt;/wd:Email_Address&gt; &lt;/wd:Email_Data&gt; &lt;/wd:Email_Information_Data&gt; &lt;/wd:Person_Email_Information_Data&gt; &lt;/wd:Person_Contact_Information_Data&gt; &lt;/wd:Change_Home_Contact_Information_Data&gt; &lt;/wd:Change_Home_Contact_Information_HV&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Event ID = string for Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Job_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Change_Job_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Job_Data&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Effective_Date&gt;2023-04-14&lt;/wd:Effective_Date&gt; &lt;wd:Change_Job_Detail_Data&gt; &lt;wd:Reason_Reference&gt; &lt;wd:ID wd:type=&quot;Change_Job_Subcategory_ID&quot;&gt;REASON_21005&lt;/wd:ID&gt; &lt;/wd:Reason_Reference&gt; &lt;/wd:Change_Job_Detail_Data&gt; &lt;/wd:Change_Job_Data&gt; &lt;/wd:Change_Job_Information_HV&gt;";
		data10 = "&lt;wd:Change_Job_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Job_Data&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Effective_Date&gt;2023-04-14&lt;/wd:Effective_Date&gt; &lt;wd:Change_Job_Detail_Data&gt; &lt;wd:Reason_Reference&gt; &lt;wd:ID wd:type=&quot;Change_Job_Subcategory_ID&quot;&gt;REASON_21010&lt;/wd:ID&gt; &lt;/wd:Reason_Reference&gt; &lt;/wd:Change_Job_Detail_Data&gt; &lt;/wd:Change_Job_Data&gt; &lt;/wd:Change_Job_Information_HV&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = "+ getEmployeeID(x) + " Change_Job_Subcategory_ID = REASON_"+ getEmployeeID(x) + " on 2023-04-14";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Contract_Contingent_Worker_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Contract_Contingent_Worker_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Contract_Contingent_Worker_Data&gt; &lt;wd:Applicant_Reference&gt; &lt;wd:ID wd:type=&quot;Applicant_ID&quot;&gt;APPLICANT_21005&lt;/wd:ID&gt; &lt;/wd:Applicant_Reference&gt; &lt;wd:Contract_Start_Date&gt;2023-04-14&lt;/wd:Contract_Start_Date&gt; &lt;wd:Contract_Contingent_Worker_Event_Data&gt; &lt;wd:Position_Details&gt; &lt;wd:Job_Profile_Reference&gt; &lt;wd:ID wd:type=&quot;Job_Profile_ID&quot;&gt;JOB_PROFILE_21005&lt;/wd:ID&gt; &lt;/wd:Job_Profile_Reference&gt; &lt;/wd:Position_Details&gt; &lt;/wd:Contract_Contingent_Worker_Event_Data&gt; &lt;/wd:Contract_Contingent_Worker_Data&gt; &lt;/wd:Contract_Contingent_Worker_Information_HV&gt;";
		data10 = "&lt;wd:Contract_Contingent_Worker_Information_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Contract_Contingent_Worker_Data&gt; &lt;wd:Applicant_Data&gt; &lt;wd:Applicant_ID&gt;NEW_21010&lt;/wd:Applicant_ID&gt; &lt;wd:Personal_Data&gt; &lt;wd:Name_Data&gt; &lt;wd:Legal_Name_Data&gt; &lt;wd:Name_Detail_Data&gt; &lt;wd:Country_Reference&gt; &lt;wd:ID wd:type=&quot;ISO_3166-1_Alpha-3_Code&quot;&gt;USA&lt;/wd:ID&gt; &lt;/wd:Country_Reference&gt; &lt;wd:First_Name&gt;First&lt;/wd:First_Name&gt; &lt;wd:Last_Name&gt;Last&lt;/wd:Last_Name&gt; &lt;/wd:Name_Detail_Data&gt; &lt;/wd:Legal_Name_Data&gt; &lt;/wd:Name_Data&gt; &lt;/wd:Personal_Data&gt; &lt;/wd:Applicant_Data&gt; &lt;wd:Contract_Start_Date&gt;2023-04-14&lt;/wd:Contract_Start_Date&gt; &lt;wd:Contract_Contingent_Worker_Event_Data&gt; &lt;wd:Position_Details&gt; &lt;wd:Job_Profile_Reference&gt; &lt;wd:ID wd:type=&quot;Job_Profile_ID&quot;&gt;JOB_PROFILE_21010&lt;/wd:ID&gt; &lt;/wd:Job_Profile_Reference&gt; &lt;/wd:Position_Details&gt; &lt;/wd:Contract_Contingent_Worker_Event_Data&gt; &lt;/wd:Contract_Contingent_Worker_Data&gt; &lt;/wd:Contract_Contingent_Worker_Information_HV&gt;";

		for (int x = 0; x <= 10; x++) {
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + " for Applicant_ID = APPLICANT_" + getEmployeeID(x), errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + " for Applicant ID = NEW_" + getEmployeeID(x), errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else if (x == 1 || x == 6 || x == 7 || x == 8 || x == 9 ) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Applicant_ID = APPLICANT_" + getEmployeeID(x), VALUE_WID_1, "", localIn, "");
			} else if (x == 2) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Former_Worker_ID = FORMER_" + getEmployeeID(x), VALUE_WID_1, "", localIn, "");
			} else if (x == 3) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Student_ID = STUDENT_" + getEmployeeID(x), VALUE_WID_1, "", localIn, "");
			} else if (x == 4) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + " for Applicant ID = NEW_" + getEmployeeID(x), VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Person_Photo_Request() throws Exception {
		configureTest(null);

//		data5 = "&lt;wd:Person_Photo_HV_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Person_Photo_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Photo_Data&gt; &lt;wd:Filename&gt;string&lt;/wd:Filename&gt; &lt;/wd:Photo_Data&gt; &lt;/wd:Person_Photo_Data&gt; &lt;/wd:Person_Photo_HV_Data&gt;";
//		data10 = "&lt;wd:Person_Photo_HV_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Person_Photo_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Photo_Data&gt; &lt;wd:Filename&gt;string&lt;/wd:Filename&gt; &lt;/wd:Photo_Data&gt; &lt;/wd:Person_Photo_Data&gt; &lt;/wd:Person_Photo_HV_Data&gt;";
		data5 = "&lt;wd:Person_Photo_HV_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Person_Photo_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Photo_Data&gt; &lt;wd:Filename&gt;string&lt;/wd:Filename&gt; &lt;wd:File&gt;ZQ==&lt;/wd:File&gt; &lt;/wd:Photo_Data&gt; &lt;/wd:Person_Photo_Data&gt; &lt;/wd:Person_Photo_HV_Data&gt;";
		data10 = "&lt;wd:Person_Photo_HV_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Person_Photo_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Photo_Data&gt; &lt;wd:Filename&gt;string&lt;/wd:Filename&gt; &lt;wd:File&gt;ZQ==&lt;/wd:File&gt; &lt;/wd:Photo_Data&gt; &lt;/wd:Person_Photo_Data&gt; &lt;/wd:Person_Photo_HV_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Batch = SSK for Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Organization_Assignment_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Change_Organizaton_Assignments_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Organization_Assignments_Data wd:Effective_Date=&quot;2023-04-14&quot;&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POSITION_21005&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;wd:Position_Organization_Assignments_Data&gt; &lt;wd:Cost_Center_Assignments_Reference&gt; &lt;wd:ID wd:type=&quot;Cost_Center_Reference_ID&quot;&gt;COST-CENTER_21005&lt;/wd:ID&gt; &lt;/wd:Cost_Center_Assignments_Reference&gt; &lt;/wd:Position_Organization_Assignments_Data&gt; &lt;/wd:Change_Organization_Assignments_Data&gt; &lt;/wd:Change_Organizaton_Assignments_HV&gt;";
		data10 = "&lt;wd:Change_Organizaton_Assignments_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Business_Process_Parameters&gt; &lt;wd:Auto_Complete&gt;false&lt;/wd:Auto_Complete&gt; &lt;wd:Run_Now&gt;true&lt;/wd:Run_Now&gt; &lt;/wd:Business_Process_Parameters&gt; &lt;wd:Change_Organization_Assignments_Data wd:Effective_Date=&quot;2023-04-14&quot;&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POSITION_21010&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;wd:Position_Organization_Assignments_Data&gt; &lt;wd:Cost_Center_Assignments_Reference&gt; &lt;wd:ID wd:type=&quot;Cost_Center_Reference_ID&quot;&gt;COST-CENTER_21010&lt;/wd:ID&gt; &lt;/wd:Cost_Center_Assignments_Reference&gt; &lt;/wd:Position_Organization_Assignments_Data&gt; &lt;/wd:Change_Organization_Assignments_Data&gt; &lt;/wd:Change_Organizaton_Assignments_HV&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Position_ID = POSITION_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Currency_Conversion_Rates_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Currency_Conversion_Rate_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Effective_Timestamp&gt;2023-04-17T00:00:00&lt;/wd:Effective_Timestamp&gt; &lt;wd:From_Currency_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;USD&lt;/wd:ID&gt; &lt;/wd:From_Currency_Reference&gt; &lt;wd:Target_Currency_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;CUR_21005&lt;/wd:ID&gt; &lt;/wd:Target_Currency_Reference&gt; &lt;wd:Currency_Rate_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_Rate_Type_ID&quot;&gt;TYPE-SSK&lt;/wd:ID&gt; &lt;/wd:Currency_Rate_Type_Reference&gt; &lt;/wd:Currency_Conversion_Rate_Data&gt;";
		data10 = "&lt;wd:Currency_Conversion_Rate_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Effective_Timestamp&gt;2023-04-17T00:00:00&lt;/wd:Effective_Timestamp&gt; &lt;wd:From_Currency_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;USD&lt;/wd:ID&gt; &lt;/wd:From_Currency_Reference&gt; &lt;wd:Target_Currency_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;CUR_21010&lt;/wd:ID&gt; &lt;/wd:Target_Currency_Reference&gt; &lt;wd:Currency_Rate_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_Rate_Type_ID&quot;&gt;TYPE-SSK&lt;/wd:ID&gt; &lt;/wd:Currency_Rate_Type_Reference&gt; &lt;/wd:Currency_Conversion_Rate_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " from Currency_ID = USD to Currency_ID = CUR_"+ getEmployeeID(x) + " as of 2023-04-17T00:00:00";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Supplier_Invoice_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Invoice_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Purchase_Item_Reference&gt; &lt;wd:ID wd:type=&quot;Purchase_Item_ID&quot;&gt;ITEM_21005&lt;/wd:ID&gt; &lt;/wd:Purchase_Item_Reference&gt; &lt;wd:Item_Description&gt;Request Item #5&lt;/wd:Item_Description&gt; &lt;/wd:Invoice_Line_Replacement_Data&gt;";
		data10 = "&lt;wd:Invoice_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Purchase_Item_Reference&gt; &lt;wd:ID wd:type=&quot;Purchase_Item_ID&quot;&gt;ITEM_21010&lt;/wd:ID&gt; &lt;/wd:Purchase_Item_Reference&gt; &lt;wd:Item_Description&gt;Request Item #10&lt;/wd:Item_Description&gt; &lt;/wd:Invoice_Line_Replacement_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Supplier_ID = SUPPLIER-SSK Company_Reference_ID = COMPANY-SSK Supplier_Invoice_Reference_ID = INVOICE-SSK Purchase_Item_ID = ITEM_"+ getEmployeeID(x) + " Request Item #" + String.valueOf(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Budget_High_Volume_Request() throws Exception {
		configureTest(null);
		
		String extraDetail = " for Project_Budget_ID = PROJECT-BUDGET-SSK Budget_Structure_ID = BUDGET-STRUCTURE-SSK Plan_ID = PLAN-SSK";
		
		data5 = "&lt;wd:Budget_Lines_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Company_Reference&gt; &lt;wd:ID wd:type=&quot;Company_Reference_ID&quot;&gt;COMPANY_5&lt;/wd:ID&gt; &lt;wd:ID wd:type=&quot;Organization_Reference_ID&quot;&gt;ORGANIZATION_5&lt;/wd:ID&gt; &lt;wd:ID wd:type=&quot;WID&quot;&gt;Not_A_Real_WID_SSK&lt;/wd:ID&gt; &lt;/wd:Company_Reference&gt; &lt;wd:Year&gt;5000.00&lt;/wd:Year&gt; &lt;/wd:Budget_Lines_Data&gt;";
		data10 = "&lt;wd:Budget_Lines_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Company_Reference&gt; &lt;wd:ID wd:type=&quot;Company_Reference_ID&quot;&gt;COMPANY_10&lt;/wd:ID&gt; &lt;wd:ID wd:type=&quot;WID&quot;&gt;Not_A_Real_WID_SSK&lt;/wd:ID&gt; &lt;/wd:Company_Reference&gt; &lt;wd:Year&gt;10000.00&lt;/wd:Year&gt; &lt;/wd:Budget_Lines_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail + " Organization_Reference_ID = ORGANIZATION_5", errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail + " Company_Reference_ID = COMPANY_10", errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else if (x == 1) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Organization_Reference_ID = ORGANIZATION_1", VALUE_WID_1, "", localIn, "");
			} else if (x == 2) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Company_Reference_ID = COMPANY_2", VALUE_WID_1, "", localIn, "");
			} else if (x == 3) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Organization_Reference_ID = ORGANIZATION_3", VALUE_WID_1, "", localIn, "");
			} else if (x == 4) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Company_Reference_ID = COMPANY_4", VALUE_WID_1, "", localIn, "");
			} else if (x == 6) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Company_Reference_ID = COMPANY_6", VALUE_WID_1, "", localIn, "");
			} else if (x == 7) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Organization_Reference_ID = ORGANIZATION_7", VALUE_WID_1, "", localIn, "");
			} else if (x == 8) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Company_Reference_ID = COMPANY_8", VALUE_WID_1, "", localIn, "");
			} else if (x == 9) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Organization_Reference_ID = ORGANIZATION_9", VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Student_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:External_Student_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21005&lt;/wd:ID&gt; &lt;/wd:Academic_Unit_Reference&gt; &lt;wd:External_Student_Student_Data&gt; &lt;wd:External_Student_Student_Subedit_Data&gt; &lt;wd:Student_ID&gt;STUDENT_21005&lt;/wd:Student_ID&gt; &lt;/wd:External_Student_Student_Subedit_Data&gt; &lt;/wd:External_Student_Student_Data&gt; &lt;/wd:External_Student_Data&gt;";
		data10 = "&lt;wd:External_Student_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21010&lt;/wd:ID&gt; &lt;/wd:Academic_Unit_Reference&gt; &lt;wd:External_Student_Student_Data&gt; &lt;wd:External_Student_Student_Subedit_Data&gt; &lt;wd:Student_ID&gt;STUDENT_21010&lt;/wd:Student_ID&gt; &lt;/wd:External_Student_Student_Subedit_Data&gt; &lt;/wd:External_Student_Student_Data&gt; &lt;/wd:External_Student_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Batch ID = SSK for Academic_Unit_ID = UNIT_"+ getEmployeeID(x) + " Student ID = STUDENT_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Bank_Statement_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Bank_Statement_Transaction_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Transaction_Date&gt;2023-04-05&lt;/wd:Transaction_Date&gt; &lt;wd:Amount&gt;5000.00&lt;/wd:Amount&gt; &lt;/wd:Bank_Statement_Transaction_Data&gt;";
		data10 = "&lt;wd:Bank_Statement_Transaction_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Transaction_Date&gt;2023-04-10&lt;/wd:Transaction_Date&gt; &lt;wd:Amount&gt;10000.00&lt;/wd:Amount&gt; &lt;/wd:Bank_Statement_Transaction_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Bank_Account_ID = ACCOUNT-SSK Bank_Statement_Reference_ID = STATEMENT-SSK Amount = "+ String.valueOf(x) + "000.00 on 2023-04-" + getPaddedNumber(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Ad_Hoc_Schedules_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Ad-Hoc_Schedule_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot; wd:Delete=&quot;false&quot;&gt; &lt;wd:Ad_Hoc_Schedule_ID&gt;SCHEDULE-21005&lt;/wd:Ad_Hoc_Schedule_ID&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POSITION_21005&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;wd:Schedule_Start_DateTime&gt;2023-04-14T06:36:28&lt;/wd:Schedule_Start_DateTime&gt; &lt;/wd:Ad-Hoc_Schedule_Data&gt;";
		data10 = "&lt;wd:Ad-Hoc_Schedule_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot; wd:Delete=&quot;false&quot;&gt; &lt;wd:Ad_Hoc_Schedule_ID&gt;SCHEDULE-21010&lt;/wd:Ad_Hoc_Schedule_ID&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POSITION_21010&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;wd:Schedule_Start_DateTime&gt;2023-04-14T06:36:28&lt;/wd:Schedule_Start_DateTime&gt; &lt;/wd:Ad-Hoc_Schedule_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Ad Hoc Schedule Event = SCHEDULE-"+ getEmployeeID(x) +" Employee_ID = "+ getEmployeeID(x) +" Position_ID = POSITION_"+ getEmployeeID(x) +" Start Time = 2023-04-14T06:36:28";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Payroll_Document_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:External_Payroll_Document_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;/wd:External_Payroll_Document_Data&gt;";
		data10 = "&lt;wd:External_Payroll_Document_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;/wd:External_Payroll_Document_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Batch ID = SSK for Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Customer_Invoice_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Customer_Invoice_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Sales_Item_Reference&gt; &lt;wd:ID wd:type=&quot;Sales_Item_ID&quot;&gt;ITEM_21005&lt;/wd:ID&gt; &lt;/wd:Sales_Item_Reference&gt; &lt;wd:Revenue_Category_Reference&gt; &lt;wd:ID wd:type=&quot;Revenue_Category_ID&quot;&gt;REV_CAT_21005&lt;/wd:ID&gt; &lt;/wd:Revenue_Category_Reference&gt; &lt;wd:Line_Item_Description&gt;Request Item #5&lt;/wd:Line_Item_Description&gt; &lt;wd:Quantity&gt;5000.00&lt;/wd:Quantity&gt; &lt;/wd:Customer_Invoice_Line_Replacement_Data&gt;";
		data10 = "&lt;wd:Customer_Invoice_Line_Replacement_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Sales_Item_Reference&gt; &lt;wd:ID wd:type=&quot;Sales_Item_ID&quot;&gt;ITEM_21010&lt;/wd:ID&gt; &lt;/wd:Sales_Item_Reference&gt; &lt;wd:Revenue_Category_Reference&gt; &lt;wd:ID wd:type=&quot;Revenue_Category_ID&quot;&gt;REV_CAT_21010&lt;/wd:ID&gt; &lt;/wd:Revenue_Category_Reference&gt; &lt;wd:Line_Item_Description&gt;Request Item #10&lt;/wd:Line_Item_Description&gt; &lt;wd:Quantity&gt;10000.00&lt;/wd:Quantity&gt; &lt;/wd:Customer_Invoice_Line_Replacement_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Customer_ID = CUSTOMER-SSK Company_Reference_ID = COMPANY-SSK Sales_Item_ID = ITEM_"+ getEmployeeID(x) + " Revenue_Category_ID = REV_CAT_"+ getEmployeeID(x) + " Request Item #" + String.valueOf(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Payroll_Input_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:External_Payroll_Input_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Payee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Payee_Reference&gt; &lt;wd:Pay_Component_Workday_Reference&gt; &lt;wd:ID wd:type=&quot;Earning_Code&quot;&gt;EARN_21005&lt;/wd:ID&gt; &lt;/wd:Pay_Component_Workday_Reference&gt; &lt;wd:Start_Date&gt;2023-04-17&lt;/wd:Start_Date&gt; &lt;/wd:External_Payroll_Input_Data&gt;";
		data10 = "&lt;wd:External_Payroll_Input_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Payee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Payee_Reference&gt; &lt;wd:Pay_Component_Workday_Reference&gt; &lt;wd:ID wd:type=&quot;Earning_Code&quot;&gt;EARN_21010&lt;/wd:ID&gt; &lt;/wd:Pay_Component_Workday_Reference&gt; &lt;wd:Start_Date&gt;2023-04-17&lt;/wd:Start_Date&gt; &lt;/wd:External_Payroll_Input_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Batch ID = SSK for Employee_ID = "+ getEmployeeID(x) + " Earning_Code = EARN_"+ getEmployeeID(x) + " on 2023-04-17";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Applications_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Student_Application xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Application_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_ID&quot;&gt;APP_21005&lt;/wd:ID&gt; &lt;/wd:Student_Application_Reference&gt; &lt;wd:Student_Application_Data&gt; &lt;wd:Student_Prospect_Stage_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Prospect_Stage_ID&quot;&gt;STAGE_21005&lt;/wd:ID&gt; &lt;/wd:Student_Prospect_Stage_Reference&gt; &lt;wd:Student_Applicant_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Tenanted_Student_Applicant_Type_ID&quot;&gt;TYPE_21005&lt;/wd:ID&gt; &lt;/wd:Student_Applicant_Type_Reference&gt; &lt;wd:Application_Date&gt;2007-10-26&lt;/wd:Application_Date&gt; &lt;/wd:Student_Application_Data&gt; &lt;/wd:Student_Application&gt;";
		data10 = "&lt;wd:Student_Application xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Application_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_ID&quot;&gt;APP_21010&lt;/wd:ID&gt; &lt;/wd:Student_Application_Reference&gt; &lt;wd:Student_Application_Data&gt; &lt;wd:Student_Prospect_Stage_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Prospect_Stage_ID&quot;&gt;STAGE_21010&lt;/wd:ID&gt; &lt;/wd:Student_Prospect_Stage_Reference&gt; &lt;wd:Student_Applicant_Type_Reference&gt; &lt;wd:ID wd:type=&quot;Tenanted_Student_Applicant_Type_ID&quot;&gt;TYPE_21010&lt;/wd:ID&gt; &lt;/wd:Student_Applicant_Type_Reference&gt; &lt;wd:Application_Date&gt;2007-10-26&lt;/wd:Application_Date&gt; &lt;/wd:Student_Application_Data&gt; &lt;/wd:Student_Application&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Load ID = SSK for Student_Application_ID = APP_"+ getEmployeeID(x) + " Student_Prospect_Stage_ID = STAGE_"+ getEmployeeID(x) + " Tenanted_Student_Applicant_Type_ID = TYPE_"+ getEmployeeID(x) + " on 2007-10-26";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Taxable_Document_Tax_Details_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Taxable_Document_Line_Tax_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Taxable_Document_Line_Reference&gt; &lt;wd:ID wd:type=&quot;Supplier_Invoice_Line_ID&quot; wd:parent_id=&quot;CONTRACT-SSK&quot; wd:parent_type=&quot;Supplier_Contract_ID&quot;&gt;LINE_21005&lt;/wd:ID&gt; &lt;/wd:Taxable_Document_Line_Reference&gt; &lt;wd:Tax_Applicability_Reference&gt; &lt;wd:ID wd:type=&quot;Tax_Applicability_ID&quot;&gt;APPLICABILITY_21005&lt;/wd:ID&gt; &lt;/wd:Tax_Applicability_Reference&gt; &lt;wd:Tax_Code_Reference&gt; &lt;wd:ID wd:type=&quot;Tax_Code_ID&quot;&gt;CODE_21005&lt;/wd:ID&gt; &lt;/wd:Tax_Code_Reference&gt; &lt;/wd:Taxable_Document_Line_Tax_Data&gt;";
		data10 = "&lt;wd:Taxable_Document_Line_Tax_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Taxable_Document_Line_Reference&gt; &lt;wd:ID wd:type=&quot;Supplier_Invoice_Line_ID&quot; wd:parent_id=&quot;CONTRACT-SSK&quot; wd:parent_type=&quot;Supplier_Contract_ID&quot;&gt;LINE_21010&lt;/wd:ID&gt; &lt;/wd:Taxable_Document_Line_Reference&gt; &lt;wd:Tax_Applicability_Reference&gt; &lt;wd:ID wd:type=&quot;Tax_Applicability_ID&quot;&gt;APPLICABILITY_21010&lt;/wd:ID&gt; &lt;/wd:Tax_Applicability_Reference&gt; &lt;wd:Tax_Code_Reference&gt; &lt;wd:ID wd:type=&quot;Tax_Code_ID&quot;&gt;CODE_21010&lt;/wd:ID&gt; &lt;/wd:Tax_Code_Reference&gt; &lt;/wd:Taxable_Document_Line_Tax_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Supplier_Invoice_Reference_ID = INVOICE-SSK Supplier_Invoice_Line_ID = LINE_"+ getEmployeeID(x) + " Tax_Applicability_ID = APPLICABILITY_"+ getEmployeeID(x) + " Tax_Code_ID = CODE_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Education_Test_Result_Request() throws Exception {
		configureTest(null);
		
		String extraDetail = " in Load ID = BATCH-SSK for";
		
		data5 = "&lt;wd:Academic_Person_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_and_Universal_ID_Data&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;STUDENT_21005&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;/wd:Student_and_Universal_ID_Data&gt; &lt;wd:Student_Education_Test_Result_Data&gt; &lt;wd:Has_Academic_Unit_Data&gt; &lt;wd:Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT-SSK&lt;/wd:ID&gt; &lt;/wd:Academic_Unit_Reference&gt; &lt;/wd:Has_Academic_Unit_Data&gt; &lt;wd:Date_Taken&gt;2016-09-16&lt;/wd:Date_Taken&gt; &lt;wd:Education_Test_Reference&gt; &lt;wd:ID wd:type=&quot;Education_Test_ID&quot;&gt;TEST-SSK&lt;/wd:ID&gt; &lt;/wd:Education_Test_Reference&gt; &lt;wd:Education_Test_Section_Result_Data&gt; &lt;wd:Test_Section_Reference&gt; &lt;wd:ID wd:type=&quot;Education_Test_Section_ID&quot;&gt;TEST-SECTION-SSK&lt;/wd:ID&gt; &lt;/wd:Test_Section_Reference&gt; &lt;wd:Score&gt;100&lt;/wd:Score&gt; &lt;/wd:Education_Test_Section_Result_Data&gt; &lt;/wd:Student_Education_Test_Result_Data&gt; &lt;/wd:Academic_Person_Data&gt;";
		data10 = "&lt;wd:Academic_Person_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_and_Universal_ID_Data&gt; &lt;wd:Universal_ID_Reference&gt; &lt;wd:ID wd:type=&quot;Universal_Identifier_ID&quot;&gt;UNIVERSAL_21010&lt;/wd:ID&gt; &lt;/wd:Universal_ID_Reference&gt; &lt;/wd:Student_and_Universal_ID_Data&gt; &lt;wd:Student_Education_Test_Result_Data&gt; &lt;wd:Has_Academic_Unit_Data&gt; &lt;wd:Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT-SSK&lt;/wd:ID&gt; &lt;/wd:Academic_Unit_Reference&gt; &lt;/wd:Has_Academic_Unit_Data&gt; &lt;wd:Date_Taken&gt;2016-09-16&lt;/wd:Date_Taken&gt; &lt;wd:Education_Test_Reference&gt; &lt;wd:ID wd:type=&quot;Education_Test_ID&quot;&gt;TEST-SSK&lt;/wd:ID&gt; &lt;/wd:Education_Test_Reference&gt; &lt;wd:Education_Test_Section_Result_Data&gt; &lt;wd:Test_Section_Reference&gt; &lt;wd:ID wd:type=&quot;Education_Test_Section_ID&quot;&gt;TEST-SECTION-SSK&lt;/wd:ID&gt; &lt;/wd:Test_Section_Reference&gt; &lt;wd:Score&gt;100&lt;/wd:Score&gt; &lt;/wd:Education_Test_Section_Result_Data&gt; &lt;/wd:Student_Education_Test_Result_Data&gt; &lt;/wd:Academic_Person_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String id = ((x % 2 == 0) ? " Universal_Identifier_ID = UNIVERSAL_" : " Student_ID = STUDENT_") + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail + id, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail + id, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else if (x == 1) {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + " Student_ID = STUDENT_21001 Universal_Identifier_ID = UNIVERSAL_21001", VALUE_WID_1, "", localIn, "");
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail + id, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Student_Transcript_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:External_Student_Transcript_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:External_Student_Transcript_Reference&gt; &lt;wd:ID wd:type=&quot;Student_External_Transcript_ID&quot;&gt;TRANSCRIPT_21005&lt;/wd:ID&gt; &lt;/wd:External_Student_Transcript_Reference&gt; &lt;wd:Student_External_Transcript_Data&gt; &lt;wd:Student_Prospect_Data&gt; &lt;wd:Student_and_Universal_ID_Data&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;STUDENT_21005&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;/wd:Student_and_Universal_ID_Data&gt; &lt;/wd:Student_Prospect_Data&gt; &lt;wd:Student_External_Transcript_Educational_Institution_Data&gt; &lt;wd:Name&gt;University of 21005&lt;/wd:Name&gt; &lt;/wd:Student_External_Transcript_Educational_Institution_Data&gt; &lt;wd:Student_External_Transcript_Summary_Data&gt; &lt;wd:Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21005&lt;/wd:ID&gt; &lt;/wd:Academic_Unit_Reference&gt; &lt;wd:Student_External_Transcript_Issued_Date&gt;2006-08-04&lt;/wd:Student_External_Transcript_Issued_Date&gt; &lt;/wd:Student_External_Transcript_Summary_Data&gt; &lt;/wd:Student_External_Transcript_Data&gt; &lt;/wd:External_Student_Transcript_Data&gt;";
		data10 = "&lt;wd:External_Student_Transcript_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:External_Student_Transcript_Reference&gt; &lt;wd:ID wd:type=&quot;Student_External_Transcript_ID&quot;&gt;TRANSCRIPT_21010&lt;/wd:ID&gt; &lt;/wd:External_Student_Transcript_Reference&gt; &lt;wd:Student_External_Transcript_Data&gt; &lt;wd:Student_Prospect_Data&gt; &lt;wd:Student_and_Universal_ID_Data&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;STUDENT_21010&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;/wd:Student_and_Universal_ID_Data&gt; &lt;/wd:Student_Prospect_Data&gt; &lt;wd:Student_External_Transcript_Educational_Institution_Data&gt; &lt;wd:Name&gt;University of 21010&lt;/wd:Name&gt; &lt;/wd:Student_External_Transcript_Educational_Institution_Data&gt; &lt;wd:Student_External_Transcript_Summary_Data&gt; &lt;wd:Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21010&lt;/wd:ID&gt; &lt;/wd:Academic_Unit_Reference&gt; &lt;wd:Student_External_Transcript_Issued_Date&gt;2006-08-04&lt;/wd:Student_External_Transcript_Issued_Date&gt; &lt;/wd:Student_External_Transcript_Summary_Data&gt; &lt;/wd:Student_External_Transcript_Data&gt; &lt;/wd:External_Student_Transcript_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " Batch ID = SSK Student_External_Transcript_ID = TRANSCRIPT_"+ getEmployeeID(x) +" Student_ID = STUDENT_"+ getEmployeeID(x) + " University of "+ getEmployeeID(x) + " Academic_Unit_ID = UNIT_"+ getEmployeeID(x) +" Transcript Issue Date = 2006-08-04";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Budget_Amendment_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Amendment_Entry_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Fiscal_Time_Interval_Reference&gt; &lt;wd:ID wd:type=&quot;Fiscal_Summary_Interval_ID&quot;&gt;INTERVAL_21005&lt;/wd:ID&gt; &lt;/wd:Fiscal_Time_Interval_Reference&gt; &lt;wd:Ledger_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Ledger_Account_ID&quot; wd:parent_id=&quot;SET-SSK&quot; wd:parent_type=&quot;Account_Set_ID&quot;&gt;LEDGER_21005&lt;/wd:ID&gt; &lt;/wd:Ledger_Account_Reference&gt; &lt;/wd:Amendment_Entry_Data&gt;";
		data10 = "&lt;wd:Amendment_Entry_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Fiscal_Time_Interval_Reference&gt; &lt;wd:ID wd:type=&quot;Fiscal_Summary_Interval_ID&quot;&gt;INTERVAL_21010&lt;/wd:ID&gt; &lt;/wd:Fiscal_Time_Interval_Reference&gt; &lt;wd:Ledger_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Ledger_Account_ID&quot; wd:parent_id=&quot;SET-SSK&quot; wd:parent_type=&quot;Account_Set_ID&quot;&gt;LEDGER_21010&lt;/wd:ID&gt; &lt;/wd:Ledger_Account_Reference&gt; &lt;/wd:Amendment_Entry_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Budget_Structure_ID = STRUCTURE-SSK Company_Reference_ID = COMPANY-SSK Budget_Amendment_ID = AMENDMENT-SSK Fiscal_Summary_Interval_ID = INTERVAL_"+ getEmployeeID(x) +" Ledger_Account_ID = LEDGER_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Charge_for_Student_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Charge_for_Student_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:ID&gt;STUDENT-CHARGE_21005&lt;/wd:ID&gt; &lt;wd:Adjust_Student_Charge_Data&gt; &lt;wd:Due_Date&gt;2023-04-14&lt;/wd:Due_Date&gt; &lt;/wd:Adjust_Student_Charge_Data&gt; &lt;/wd:Charge_for_Student_Data&gt;";
		data10 = "&lt;wd:Charge_for_Student_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Apply_Student_Charge_Data&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;STUDENT_21010&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;wd:Institution_Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT-SSK&lt;/wd:ID&gt; &lt;/wd:Institution_Academic_Unit_Reference&gt; &lt;wd:Due_Date&gt;2023-04-14&lt;/wd:Due_Date&gt; &lt;wd:Student_Charge_Item_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Charge_Item_ID&quot;&gt;ITEM_21010&lt;/wd:ID&gt; &lt;/wd:Student_Charge_Item_Reference&gt; &lt;wd:Amount&gt;10000.00&lt;/wd:Amount&gt; &lt;wd:Currency_Reference&gt; &lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;USD&lt;/wd:ID&gt; &lt;/wd:Currency_Reference&gt; &lt;/wd:Apply_Student_Charge_Data&gt; &lt;/wd:Charge_for_Student_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetailOdd = " for Charge ID = STUDENT-CHARGE_"+ getEmployeeID(x) +" Due On 2023-04-14";
			String extraDetailEvn = " for Student_ID = STUDENT_"+ getEmployeeID(x) +" Student_Charge_Item_ID = ITEM_"+ getEmployeeID(x) +" Due On 2023-04-14";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetailOdd, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetailEvn, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + (x%2 == 0 ? extraDetailEvn : extraDetailOdd), VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Employee_Reviews_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Employee_Review_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Employee_Review_Template_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_Review_Template_ID&quot;&gt;TEMPLATE_21005&lt;/wd:ID&gt; &lt;/wd:Employee_Review_Template_Reference&gt; &lt;/wd:Employee_Review_Data&gt;";
		data10 = "&lt;wd:Employee_Review_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Employee_Review_Template_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_Review_Template_ID&quot;&gt;TEMPLATE_21010&lt;/wd:ID&gt; &lt;/wd:Employee_Review_Template_Reference&gt; &lt;/wd:Employee_Review_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = "+ getEmployeeID(x) +" Employee_Review_Template_ID = TEMPLATE_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Total_Financial_Assistance_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Total_Financial_Assistance_Academic_Period_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Institutional_Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21005&lt;/wd:ID&gt; &lt;/wd:Institutional_Academic_Unit_Reference&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;wd:Academic_Period_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Period_ID&quot;&gt;PD_21005&lt;/wd:ID&gt; &lt;/wd:Academic_Period_Reference&gt; &lt;/wd:Total_Financial_Assistance_Academic_Period_Data&gt;";
		data10 = "&lt;wd:Total_Financial_Assistance_Academic_Period_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Institutional_Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21010&lt;/wd:ID&gt; &lt;/wd:Institutional_Academic_Unit_Reference&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;wd:Academic_Period_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Period_ID&quot;&gt;PD_21010&lt;/wd:ID&gt; &lt;/wd:Academic_Period_Reference&gt; &lt;/wd:Total_Financial_Assistance_Academic_Period_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Request ID = SSK for Academic_Unit_ID = UNIT_"+ getEmployeeID(x) +" Student_ID = "+ getEmployeeID(x) +" Academic_Period_ID = PD_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Statistic_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Statistic_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Statistic_Definition_Reference&gt; &lt;wd:ID wd:type=&quot;Statistic_Definition_ID&quot;&gt;STAT_21005&lt;/wd:ID&gt; &lt;/wd:Statistic_Definition_Reference&gt; &lt;/wd:Statistic_Data&gt;";
		data10 = "&lt;wd:Statistic_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Statistic_Definition_Reference&gt; &lt;wd:ID wd:type=&quot;Statistic_Definition_ID&quot;&gt;STAT_21010&lt;/wd:ID&gt; &lt;/wd:Statistic_Definition_Reference&gt; &lt;/wd:Statistic_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Statistic_ID = SSK Statistic_Definition_ID = STAT_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Housing_Assignment_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Student_Housing_Assignment_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_and_Universal_ID_Data&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;/wd:Student_and_Universal_ID_Data&gt; &lt;wd:Location_Reference&gt; &lt;wd:ID wd:type=&quot;Location_ID&quot;&gt;LOC_21005&lt;/wd:ID&gt; &lt;/wd:Location_Reference&gt; &lt;wd:Academic_Period_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Period_ID&quot;&gt;PD_21005&lt;/wd:ID&gt; &lt;/wd:Academic_Period_Reference&gt; &lt;/wd:Student_Housing_Assignment_Data&gt;";
		data10 = "&lt;wd:Student_Housing_Assignment_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_and_Universal_ID_Data&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;/wd:Student_and_Universal_ID_Data&gt; &lt;wd:Location_Reference&gt; &lt;wd:ID wd:type=&quot;Location_ID&quot;&gt;LOC_21010&lt;/wd:ID&gt; &lt;/wd:Location_Reference&gt; &lt;wd:Academic_Period_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Period_ID&quot;&gt;PD_21010&lt;/wd:ID&gt; &lt;/wd:Academic_Period_Reference&gt; &lt;/wd:Student_Housing_Assignment_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Request ID = SSK for Student_ID = "+ getEmployeeID(x) +" Location_ID = LOC_"+ getEmployeeID(x) +" Academic_Period_ID = PD_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Resource_Forecast_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Resource_Forecast_Line_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot; wd:Delete=&quot;true&quot;&gt; &lt;wd:Project_Resource_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Project_Resource_Reference&gt; &lt;/wd:Resource_Forecast_Line_Data&gt;";
		data10 = "&lt;wd:Resource_Forecast_Line_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot; wd:Delete=&quot;true&quot;&gt; &lt;wd:Project_Resource_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Project_Resource_Reference&gt; &lt;/wd:Resource_Forecast_Line_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Project_ID = PROJECT-SSK Resource_Forecast_ID = RESOURCE_FORECAST-SSK Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Award_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:External_Award_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;wd:Student_Award_Item_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Award_Item_ID&quot;&gt;AWARD_21005&lt;/wd:ID&gt; &lt;/wd:Student_Award_Item_Reference&gt; &lt;wd:Academic_Period_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Period_ID&quot;&gt;PERIOD_21005&lt;/wd:ID&gt; &lt;/wd:Academic_Period_Reference&gt; &lt;wd:Institutional_Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21005&lt;/wd:ID&gt; &lt;/wd:Institutional_Academic_Unit_Reference&gt; &lt;/wd:External_Award_Data&gt;";
		data10 = "&lt;wd:External_Award_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Reference&gt; &lt;wd:ID wd:type=&quot;Student_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Student_Reference&gt; &lt;wd:Student_Award_Item_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Award_Item_ID&quot;&gt;AWARD_21010&lt;/wd:ID&gt; &lt;/wd:Student_Award_Item_Reference&gt; &lt;wd:Academic_Period_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Period_ID&quot;&gt;PERIOD_21010&lt;/wd:ID&gt; &lt;/wd:Academic_Period_Reference&gt; &lt;wd:Institutional_Academic_Unit_Reference&gt; &lt;wd:ID wd:type=&quot;Academic_Unit_ID&quot;&gt;UNIT_21010&lt;/wd:ID&gt; &lt;/wd:Institutional_Academic_Unit_Reference&gt; &lt;/wd:External_Award_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Load ID = SSK for Student_ID = "+ getEmployeeID(x) +" Student_Award_Item_ID = AWARD_"+ getEmployeeID(x) +" Academic_Period_ID = PERIOD_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Application_Admission_Decision_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Student_Application_Decision_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Application_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_ID&quot;&gt;APP_21005&lt;/wd:ID&gt; &lt;/wd:Student_Application_Reference&gt; &lt;wd:Decision_Date&gt;2008-09-29&lt;/wd:Decision_Date&gt; &lt;/wd:Student_Application_Decision_Data&gt;";
		data10 = "&lt;wd:Student_Application_Decision_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Application_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_ID&quot;&gt;APP_21010&lt;/wd:ID&gt; &lt;/wd:Student_Application_Reference&gt; &lt;wd:Decision_Date&gt;2008-09-29&lt;/wd:Decision_Date&gt; &lt;/wd:Student_Application_Decision_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Load ID = SSK for Student_Application_ID = APP_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Application_GPA_Assignment_Values_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Student_Application_GPA_Assignments_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Application_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_ID&quot;&gt;APP_21005&lt;/wd:ID&gt; &lt;/wd:Student_Application_Reference&gt; &lt;wd:Student_Application_GPA_Assignment_Data&gt; &lt;wd:Student_Application_GPA_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_GPA_ID&quot;&gt;GPA_21005&lt;/wd:ID&gt; &lt;/wd:Student_Application_GPA_Reference&gt; &lt;wd:GPA_Value&gt;4.00&lt;/wd:GPA_Value&gt; &lt;/wd:Student_Application_GPA_Assignment_Data&gt; &lt;/wd:Student_Application_GPA_Assignments_Data&gt;";
		data10 = "&lt;wd:Student_Application_GPA_Assignments_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Student_Application_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_ID&quot;&gt;APP_21010&lt;/wd:ID&gt; &lt;/wd:Student_Application_Reference&gt; &lt;wd:Student_Application_GPA_Assignment_Data&gt; &lt;wd:Student_Application_GPA_Reference&gt; &lt;wd:ID wd:type=&quot;Student_Application_GPA_ID&quot;&gt;GPA_21010&lt;/wd:ID&gt; &lt;/wd:Student_Application_GPA_Reference&gt; &lt;wd:GPA_Value&gt;4.00&lt;/wd:GPA_Value&gt; &lt;/wd:Student_Application_GPA_Assignment_Data&gt; &lt;/wd:Student_Application_GPA_Assignments_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Request ID = SSK for Student_Application_ID = APP_"+ getEmployeeID(x) +" Student_Application_GPA_ID = GPA_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Learning_Enrollment_Request() throws Exception {
		configureTest(null);
		
		data5 = "&lt;wd:Learning_Enrollment_HV_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Learning_Enrollment_Data&gt; &lt;wd:Learning_Content_Reference&gt; &lt;wd:ID wd:type=&quot;Learning_Course_ID&quot;&gt;COURSE_21005&lt;/wd:ID&gt; &lt;/wd:Learning_Content_Reference&gt; &lt;wd:Learner_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Learner_Reference&gt; &lt;/wd:Learning_Enrollment_Data&gt; &lt;/wd:Learning_Enrollment_HV_Data&gt;";
		data10 = "&lt;wd:Learning_Enrollment_HV_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Learning_Enrollment_Data&gt; &lt;wd:Learning_Content_Reference&gt; &lt;wd:ID wd:type=&quot;Learning_Course_ID&quot;&gt;COURSE_21010&lt;/wd:ID&gt; &lt;/wd:Learning_Content_Reference&gt; &lt;wd:Learner_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Learner_Reference&gt; &lt;/wd:Learning_Enrollment_Data&gt; &lt;/wd:Learning_Enrollment_HV_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Learning_Course_ID = COURSE_"+ getEmployeeID(x) +" Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Maintain_Payroll_Reporting_Codes_for_Worker_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Worker_Payroll_Reporting_Code_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Effective_Date&gt;2008-09-29&lt;/wd:Effective_Date&gt; &lt;/wd:Worker_Payroll_Reporting_Code_Data&gt;";
		data10 = "&lt;wd:Worker_Payroll_Reporting_Code_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Employee_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Employee_Reference&gt; &lt;wd:Effective_Date&gt;2008-09-29&lt;/wd:Effective_Date&gt; &lt;/wd:Worker_Payroll_Reporting_Code_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Employee_ID = "+ getEmployeeID(x) +" on 2008-09-29";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Universal_Identifier_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Universal_Identifier_Data_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Universal_Identifier_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Universal_ID&gt;U_21005&lt;/wd:Universal_ID&gt; &lt;/wd:Universal_Identifier_Data&gt; &lt;/wd:Universal_Identifier_Data_HV&gt;";
		data10 = "&lt;wd:Universal_Identifier_Data_HV xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Universal_Identifier_Data&gt; &lt;wd:Person_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Person_Reference&gt; &lt;wd:Universal_ID&gt;U_21010&lt;/wd:Universal_ID&gt; &lt;/wd:Universal_Identifier_Data&gt; &lt;/wd:Universal_Identifier_Data_HV&gt;";
	
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " in Load ID = SSK for Employee_ID = "+ getEmployeeID(x) +" Universal ID = U_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Eligible_Earnings_Override_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Eligible_Earnings xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Eligible_Earnings_Data&gt; &lt;wd:Eligible_Earnings_ID&gt;21005_EARN_PD_2019&lt;/wd:Eligible_Earnings_ID&gt; &lt;wd:Employee_Reference&gt;&lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt;&lt;/wd:Employee_Reference&gt; &lt;wd:Apply_to_All_Bonus_Plans&gt;true&lt;/wd:Apply_to_All_Bonus_Plans&gt; &lt;wd:Position_Reference&gt;&lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_00021005&lt;/wd:ID&gt;&lt;/wd:Position_Reference&gt; &lt;wd:Amount&gt;21005.00&lt;/wd:Amount&gt; &lt;wd:Currency_Reference&gt;&lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;USD&lt;/wd:ID&gt;&lt;/wd:Currency_Reference&gt; &lt;/wd:Eligible_Earnings_Data&gt; &lt;/wd:Eligible_Earnings&gt;";
		data10 = "&lt;wd:Eligible_Earnings xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Eligible_Earnings_Data&gt; &lt;wd:Eligible_Earnings_ID&gt;21010_EARN_PD_2019&lt;/wd:Eligible_Earnings_ID&gt; &lt;wd:Employee_Reference&gt;&lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt;&lt;/wd:Employee_Reference&gt; &lt;wd:Apply_to_All_Bonus_Plans&gt;true&lt;/wd:Apply_to_All_Bonus_Plans&gt; &lt;wd:Position_Reference&gt;&lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_00021010&lt;/wd:ID&gt;&lt;/wd:Position_Reference&gt; &lt;wd:Amount&gt;21010.00&lt;/wd:Amount&gt; &lt;wd:Currency_Reference&gt;&lt;wd:ID wd:type=&quot;Currency_ID&quot;&gt;USD&lt;/wd:ID&gt;&lt;/wd:Currency_Reference&gt; &lt;/wd:Eligible_Earnings_Data&gt; &lt;/wd:Eligible_Earnings&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Eligible_Earnings_Period_ID = EARN_PD_2019 Employee_ID = "+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + " for Eligible_Earnings_Period_ID = EARN_PD_2019", errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Payroll_Input_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Payroll_Input_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot; wd:Last_Period_End_Date=&quot;2023-03-24&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Start_Date&gt;2023-03-30&lt;/wd:Start_Date&gt; &lt;wd:End_Date&gt;2023-03-31&lt;/wd:End_Date&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_00021005&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;wd:Earning_Reference&gt; &lt;wd:ID wd:type=&quot;Earning_Code&quot;&gt;EARN_00021005&lt;/wd:ID&gt; &lt;/wd:Earning_Reference&gt; &lt;wd:Amount&gt;21005.05&lt;/wd:Amount&gt; &lt;/wd:Payroll_Input_Data&gt;";
		data10 = "&lt;wd:Payroll_Input_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot; wd:Last_Period_End_Date=&quot;2023-03-24&quot;&gt; &lt;wd:Worker_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Worker_Reference&gt; &lt;wd:Start_Date&gt;2023-03-30&lt;/wd:Start_Date&gt; &lt;wd:End_Date&gt;2023-03-31&lt;/wd:End_Date&gt; &lt;wd:Position_Reference&gt; &lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_00021010&lt;/wd:ID&gt; &lt;/wd:Position_Reference&gt; &lt;wd:Deduction_Reference&gt; &lt;wd:ID wd:type=&quot;Deduction_Code&quot;&gt;DEDUCT_00021010&lt;/wd:ID&gt; &lt;/wd:Deduction_Reference&gt; &lt;wd:Amount&gt;21010.10&lt;/wd:Amount&gt; &lt;/wd:Payroll_Input_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetailOdd = " for Employee_ID = "+ getEmployeeID(x) +" Earning_Code = EARN_000"+ getEmployeeID(x) +" Start = 2023-03-30 in Batch ID = BATCH-SSK";
			String extraDetailEvn = " for Employee_ID = "+ getEmployeeID(x) +" Deduction_Code = DEDUCT_000"+ getEmployeeID(x) +" Start = 2023-03-30 in Batch ID = BATCH-SSK";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + " in Batch ID = BATCH-SSK", errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetailOdd, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetailEvn, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + (x%2 == 0 ? extraDetailEvn : extraDetailOdd), VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testCredit_Card_Header__HV__Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Credit_Card_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Corporate_Credit_Card_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Corporate_Credit_Card_Account_ID&quot;&gt;CC_21005&lt;/wd:ID&gt; &lt;/wd:Corporate_Credit_Card_Account_Reference&gt; &lt;wd:Cardholder_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21005&lt;/wd:ID&gt; &lt;/wd:Cardholder_Reference&gt; &lt;wd:Document_Status_Reference&gt; &lt;wd:ID wd:type=&quot;Document_Status_ID&quot;&gt;DOC_21005&lt;/wd:ID&gt; &lt;/wd:Document_Status_Reference&gt; &lt;/wd:Credit_Card_Data&gt;";
		data10 = "&lt;wd:Credit_Card_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Corporate_Credit_Card_Account_Reference&gt; &lt;wd:ID wd:type=&quot;Corporate_Credit_Card_Account_ID&quot;&gt;CC_21010&lt;/wd:ID&gt; &lt;/wd:Corporate_Credit_Card_Account_Reference&gt; &lt;wd:Cardholder_Reference&gt; &lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;21010&lt;/wd:ID&gt; &lt;/wd:Cardholder_Reference&gt; &lt;wd:Document_Status_Reference&gt; &lt;wd:ID wd:type=&quot;Document_Status_ID&quot;&gt;DOC_21010&lt;/wd:ID&gt; &lt;/wd:Document_Status_Reference&gt; &lt;/wd:Credit_Card_Data&gt;";
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " Cardholder_Listing_File_Number = SSK 2007-10-26 Corporate_Credit_Card_Account_ID = CC_"+ getEmployeeID(x) +" Employee_ID = "+ getEmployeeID(x) +" Document_Status_ID = DOC_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testCredit_Card_Transaction_Header__HV__Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Expense_Credit_Card_Transaction_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Transaction_Number&gt;21005&lt;/wd:Transaction_Number&gt; &lt;wd:Transaction_Date&gt;2018-11-01&lt;/wd:Transaction_Date&gt; &lt;/wd:Expense_Credit_Card_Transaction_Data&gt;";
		data10 = "&lt;wd:Expense_Credit_Card_Transaction_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Transaction_Number&gt;21010&lt;/wd:Transaction_Number&gt; &lt;wd:Transaction_Date&gt;2018-11-01&lt;/wd:Transaction_Date&gt; &lt;/wd:Expense_Credit_Card_Transaction_Data&gt;";
		
		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Credit_Card_Type_ID = VISA Expense_Credit_Card_File_Number = SSK Trxn No. = "+ getEmployeeID(x) +" Trxn Date = 2018-11-01";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + " for Credit_Card_Type_ID = VISA Expense_Credit_Card_File_Number = SSK", errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}
	
	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testSupplier_Item_Price_Update_Request() throws Exception {
		configureTest(null);

		data5 = "&lt;wd:Supplier_Item_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Supplier_Reference&gt; &lt;wd:ID wd:type=&quot;Supplier_ID&quot;&gt;SUPPLIER_ID_21005&lt;/wd:ID&gt; &lt;/wd:Supplier_Reference&gt; &lt;wd:Supplier_Item_Identifier&gt;ITEM_ID_21005&lt;/wd:Supplier_Item_Identifier&gt; &lt;/wd:Supplier_Item_Data&gt;";
		data10 = "&lt;wd:Supplier_Item_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt; &lt;wd:Supplier_Reference&gt; &lt;wd:ID wd:type=&quot;Supplier_ID&quot;&gt;SUPPLIER_ID_21010&lt;/wd:ID&gt; &lt;/wd:Supplier_Reference&gt; &lt;wd:Supplier_Item_Identifier&gt;ITEM_ID_21010&lt;/wd:Supplier_Item_Identifier&gt; &lt;/wd:Supplier_Item_Data&gt;";

		for (int x = 0; x <= 10; x++) {
			String extraDetail = " for Supplier_ID = SSK Item ID = ITEM_ID_"+ getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, VALUE_WID_1, code, localIn, "");
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail5, VALUE_WID_1, code, localIn, data5);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary + extraDetail, errorDetail10, VALUE_WID_1, code, localIn, data10);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail + extraDetail, VALUE_WID_1, "", localIn, "");
			}
		}
	}
	

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Validations
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@SuppressWarnings("rawtypes")
	@Override
	protected void extendedExitStateVerification(Throwable t) throws Exception {
		if (!isNotYetImplemented) {
			Object oList = ctx.getProperty(PROP_LOCAL_SSK118_XSLT_MESSAGES);
			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_LOCAL_SSK118_XSLT_MESSAGES), oList);
	
			List xsltMessages = (List)oList;
			assertEquals(
					String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_LOCAL_SSK118_XSLT_MESSAGES), 
					11, 
					xsltMessages.size());
	
			for (int x = 0; x <= 10; x++) {
				String expected = expectedMessages[x];
				String actual = xsltMessages.get(x).toString();
				
				assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_MATCH, "Message " + String.valueOf(x), expected, actual), expected.contentEquals(actual));
			}
		}
	}
	
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@AtComponent(id="RouteMessages_118")
	public Action mockRouteMessages118() throws Exception {
		return new StandardAction(Action.Type.terminate);
	}
	
	private String composeExpectedMessage(int number, String level, String summary, String detail, String refID, String code, String localIn, String data) {
		return "<lm><l>"+ level +"</l><m>"+ summary +"</m><d>"+ detail +"</d><r>"+ refID +"</r><n>"+ String.valueOf(number) +"</n><t>"+ localIn +"</t><c>"+ code +"</c><a>"+ ((data == "") ? "" : "The original import request data was: " + data) +"</a></lm>";
	}
	
	private String getEmployeeID(int x) {
		return "210" + StringUtils.leftPad(String.valueOf(x), 2, "0");
	}
	
	private String getPaddedNumber(int x) {
		return StringUtils.leftPad(String.valueOf(x), 2, "0");
	}
}
