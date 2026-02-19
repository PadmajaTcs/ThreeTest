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
public class SSKComponent118ImportRegressionFullFlexTestCase extends UtilitiesTestCase {

	public static final String PROP_PARAMETER_IN_PROCESS_WID = "inProcessWID";
	public static final String PROP_LOCAL_NODE_NAME = "localRootNodeName118";
	public static final String PROP_PARAMETER_IN_LOG_SUCCESS = "inIsLogSuccessfulRecords";
	public static final String PROP_LOCAL_XSLT_USES_FLEXLOG = "localIsXsltUsesFlexLog118";
	public static final String PROP_LOCAL_FLEXLOG_TARGET = "localFlexLogTarget118";
	public static final String PROP_LOCAL_CUSTOM_FX_PATH = "localFlexLogCustomFunctionPath118";
	public static final String PROP_LOCAL_XSLT_PATH = "localXsltFilePath118";

	public static final String PROP_LOCAL_SSK118_XSLT_MESSAGES = "localXsltMessages118";
	
	public static final String VALUE_CUSTOM_FX_FILE = "test/ssk/ssk118/SSK118_FlexLog_customLogFunction.xsl";
	public static final String VALUE_DATA_PREFIX = "test/ssk/ssk118/SSK118_localPreTransformData118_";
	public static final String VALUE_XSLT_PATH = "xslt/ssk118/REQUEST.xsl";
	
	public static final String VAR_SOURCE = "localPreTransformData118";

	private static final String SEPARATOR = "<ssk:fl>";
	private static final String EMPTY = "<ssk:nil>";
	private static final String LOG_TARGET = "regression";
	
	private String request = "";

	private String successSummary = "";
	private String errorSummary = "";
	
	private String successDetail = "No Errors were reported";
	private String errorDetail0 = "Testing a Line_Number Zero Error applicable to the whole import job and not any specific record";
	private String errorDetail5 = "Invalid ID value.  '5' is a line position evenly divisible by 5 and therefore is not a valid value for type = 'AUnit Test'";
	private String errorDetail10 = "Invalid ID value.  '10' is a line position evenly divisible by 5 and therefore is not a valid value for type = 'AUnit Test'";
	
	private String success = "info";
	private String error = "error";

	String attributeValue = EMPTY;
	String summary1Value = EMPTY;
	String summary2Value = EMPTY;
	String recordValue = EMPTY;

	private String[] expectedMessages = new String[11];

	public static final String FLEXLOG_CONFIGURATION = "test/ssk/ssk118/SSK118_FlexLogForTests.xml";
	public static final String FLEXLOG_CUSTOM_LOG_FX = "test/ssk/ssk118/SSK118_FlexLog_customLogFunction.xsl";

	@Override
	protected String getFlexLogConfigurationFile() {
		return FLEXLOG_CONFIGURATION;
	}
	
	@Override
	protected void setUp() throws Exception {
		super.setUp();
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_WID, VALUE_WID_1);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, true);

		ctx.setProperty(PROP_LOCAL_XSLT_USES_FLEXLOG, true);
		ctx.setProperty(PROP_LOCAL_FLEXLOG_TARGET, LOG_TARGET);
		
		ctx.setProperty(PROP_LOCAL_CUSTOM_FX_PATH, SSKUtils.getContextualURL(ctx, VALUE_CUSTOM_FX_FILE).replace("WSAR-INF/", ""));
	}

	private void configureTest(String nameOverride) throws Exception {
		request = (nameOverride == null) ? getName().substring(4) : nameOverride;
		
		successSummary = request + " Success";
		errorSummary = request + " Error";
		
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
		
		attributeValue = "false";
		summary1Value = "idJournal";
		summary2Value = "idCompany";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "idLedger" + StringUtils.leftPad(String.valueOf(x), 2, "0");
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Reported_Time_Blocks_Request() throws Exception {
		configureTest(null);
		
		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Payroll_Offcycle_Payment_Request() throws Exception {
		configureTest("Import_Payroll_Off-cycle_Payment_Request");

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Ad_hoc_Bank_Transaction_Request() throws Exception {
		configureTest(null);

		attributeValue = "false";
		summary1Value = "TRANSACTION-00";
		summary2Value = "COMPANY-00";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "LEDGER_" + String.valueOf(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Time_Clock_Events_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "EVENT_" + String.valueOf(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Time_Off_Request_Event_Batch_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_Compensation_Change_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "COMP_CHANGE_EVENT";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_OneTime_Payment_Request() throws Exception {
		configureTest("Import_Request_One-Time_Payment_Request");

		attributeValue = EMPTY;
		summary1Value = "OTP-REQUEST";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Payroll_Result_Request() throws Exception {
		configureTest(null);
		
		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Work_Contact_Information_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_Leave_of_Absence_Events_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Employee_Awards_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Hire_Employee_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			String prefix = "";
			switch (x) {
			case 1:
				prefix = "Applicant_";
				break;
			case 2:
				prefix = "Former_Worker_";
				break;
			case 3:
				prefix = "Student_";
				break;
			case 4:
				prefix = "Academic_Affiliate_";
				break;
			case 6:
				prefix = "Applicant_";
				break;
			case 7:
				prefix = "Former_Worker_";
				break;
			case 8:
				prefix = "Student_";
				break;
			case 9:
				prefix = "Academic_Affiliate_";
				break;
			}
			recordValue = prefix + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, EMPTY);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Request_Return_from_Leave_Batch_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Home_Contact_Information_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "string";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Job_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Contract_Contingent_Worker_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			switch (x) {
			case 2:
				recordValue = "FORMER_" + getEmployeeID(x);
				break;
			case 3:
				recordValue = "STUDENT_" + getEmployeeID(x);
				break;
			case 4:
				recordValue = EMPTY;
				break;
			case 10:
				recordValue = EMPTY;
				break;
			default:
				recordValue = "APPLICANT_" + getEmployeeID(x);
				break;
			}
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Person_Photo_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Change_Organization_Assignment_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "POSITION_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Currency_Conversion_Rates_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "USD";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "CUR_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Supplier_Invoice_Request() throws Exception {
		configureTest(null);

		attributeValue = "false";
		summary1Value = "INVOICE-SSK";
		summary2Value = "COMPANY-SSK";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "ITEM_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Budget_High_Volume_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "PLAN-SSK";
		summary2Value = "BUDGET-STRUCTURE-SSK";
		
		for (int x = 0; x <= 10; x++) {
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				recordValue = "ORGANIZATION_" + String.valueOf(x);
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				recordValue = "COMPANY_" + String.valueOf(x);
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				recordValue = (x%2 == 0 ? "COMPANY_" + String.valueOf(x) : "ORGANIZATION_" + String.valueOf(x));
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Student_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "UNIT_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Bank_Statement_Request() throws Exception {
		configureTest(null);

		attributeValue = "false";
		summary1Value = "STATEMENT-SSK";
		summary2Value = "ACCOUNT-SSK";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "2023-04-" + getPaddedNumber(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Ad_Hoc_Schedules_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Payroll_Document_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Customer_Invoice_Request() throws Exception {
		configureTest(null);

		attributeValue = "false";
		summary1Value = "INVOICE-SSK";
		summary2Value = "COMPANY-SSK";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "ITEM_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Payroll_Input_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Applications_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "APP_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Taxable_Document_Tax_Details_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "INVOICE-SSK";
		summary2Value = "true";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "CODE_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Education_Test_Result_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "BATCH-SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			if (x < 3) {
				recordValue = "UNIVERSAL_" + getEmployeeID(x);
			} else if (x%2 == 0) {
				recordValue = "UNIVERSAL_" + getEmployeeID(x);
			} else {
				recordValue = "STUDENT_" + getEmployeeID(x);
			}
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Student_Transcript_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "TRANSCRIPT_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Budget_Amendment_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "AMENDMENT-SSK";
		summary2Value = "COMPANY-SSK";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "LEDGER_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Charge_for_Student_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "2023-04-14";
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Employee_Reviews_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Total_Financial_Assistance_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "UNIT_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Statistic_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "false";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "STAT_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Housing_Assignment_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "LOC_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Resource_Forecast_Request() throws Exception {
		configureTest(null);

		attributeValue = "true";
		summary1Value = "RESOURCE_FORECAST-SSK";
		summary2Value = "PROJECT-SSK";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_External_Award_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Application_Admission_Decision_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "APP_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Student_Application_GPA_Assignment_Values_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "APP_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Learning_Enrollment_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "COURSE_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Maintain_Payroll_Reporting_Codes_for_Worker_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = EMPTY;
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Universal_Identifier_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Eligible_Earnings_Override_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "EARN_PD_2019";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testImport_Payroll_Input_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "BATCH-SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testCredit_Card_Header__HV__Request() throws Exception {
		configureTest(null);

		attributeValue = "false";
		summary1Value = "SSK";
		summary2Value = "2007-10-26";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "CC_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testCredit_Card_Transaction_Header__HV__Request() throws Exception {
		configureTest(null);

		attributeValue = "false";
		summary1Value = "SSK";
		summary2Value = "VISA";
		
		for (int x = 0; x <= 10; x++) {
			recordValue = getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
			}
		}
	}
	
	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testSupplier_Item_Price_Update_Request() throws Exception {
		configureTest(null);

		attributeValue = EMPTY;
		summary1Value = "SSK";
		summary2Value = EMPTY;
		
		for (int x = 0; x <= 10; x++) {
			recordValue = "SUPPLIER_ID_" + getEmployeeID(x);
			if (x == 0) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail0, attributeValue, summary1Value, summary2Value, EMPTY);
			} else if (x == 5) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail5, attributeValue, summary1Value, summary2Value, recordValue);
			} else if (x == 10) {
				expectedMessages[x] = composeExpectedMessage(x, error, errorSummary, errorDetail10, attributeValue, summary1Value, summary2Value, recordValue);
			} else {
				expectedMessages[x] = composeExpectedMessage(x, success, successSummary, successDetail, attributeValue, summary1Value, summary2Value, recordValue);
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
			
			assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_MATCH, "Message " + String.valueOf(x), expected, actual), actual.endsWith(expected));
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
	
	private String composeExpectedMessage(int number, String level, String headline, String detail, String attribute, String summary1, String summary2, String record) {
		return SEPARATOR + level + SEPARATOR + headline + SEPARATOR + detail + SEPARATOR + attribute + SEPARATOR + summary1 + SEPARATOR + summary2 + SEPARATOR + record + SEPARATOR + String.valueOf(number);
	}
	
	private String getEmployeeID(int x) {
		return "210" + StringUtils.leftPad(String.valueOf(x), 2, "0");
	}
	
	private String getPaddedNumber(int x) {
		return StringUtils.leftPad(String.valueOf(x), 2, "0");
	}
}
