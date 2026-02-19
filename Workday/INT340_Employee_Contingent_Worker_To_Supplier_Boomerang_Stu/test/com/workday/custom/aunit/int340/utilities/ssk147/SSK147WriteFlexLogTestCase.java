package com.workday.custom.aunit.int340.utilities.ssk147;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int340.utilities.UtilitiesTestCase;

@AssemblyTest(project="INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu")
public class SSK147WriteFlexLogTestCase extends UtilitiesTestCase {
	private Logger log = LogControl.getLogger(getClass());

	public static final String PROP_PARAMETER_IN_LOG_NAME = "inLogName";
	public static final String PROP_PARAMETER_IN_BEAN = "inFlexLogBean";
	public static final String VAR_CONFIG = "sskFlexLogConfiguration147";
	
	public static final String PROP_PARAMETER_IN_VISITOR = "inVisitorEndpoint";
	
	public static final String PROP_UPSTREAM_PARAMETER_IN_LEVEL = "inLogLevel";
	public static final String PROP_UPSTREAM_PARAMETER_IN_MESSAGE = "inLogMessage";
	public static final String PROP_UPSTREAM_PARAMETER_IN_DETAIL = "inLogDetail";
	public static final String PROP_UPSTREAM_PARAMETER_IN_A = "inUniqueA";
	public static final String PROP_UPSTREAM_PARAMETER_IN_B = "inUniqueB";
	public static final String PROP_UPSTREAM_PARAMETER_IN_C = "inUniqueC";
	public static final String PROP_UPSTREAM_PARAMETER_IN_D = "inUniqueD";
	
	public static final String VALUE_LOG1 = "log1";
	public static final String VALUE_LOG2 = "log2";
	
	public static final String LOG1_HEADER = "Timestamp,Severity,Summary,Details";
	public static final String LOG2_HEADER = "Timestamp,Severity,Summary,B Details,C Details,D Details";
	
	public static final String LOG1_ENTRY = ",info,Succinct Summary,Useful details";
	public static final String LOG2_ENTRY = ",warn,data for position A,data for position B,data for position C,data for position D";
	public static final String LOG2_ENTRY_BLANK_COLUMNS = ",error,data for position A,,,data for position D";
	
	public static final String XML_CONFIGURATION = "test/ssk/ssk147/SSK147_Configuration_WriteTests.xml";
	public static final String VALUE_FLEXLOG_VISITOR_ENDPOINT = "vm://INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/AUnitSupport_VisitorEndpoint_147";

	@Override
	protected String getFlexLogConfigurationFile() {
		return XML_CONFIGURATION;
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="CreateFlexLogEntry")
	public void testLog1AllProperties() {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_LEVEL, "info");
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_MESSAGE, "Succinct Summary");
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_DETAIL, "Useful details");
	}

	@UnitTest(startComponent="CreateFlexLogEntry")
	public void testLog2AllProperties() {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_LEVEL, "warn");
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_A, "data for position A");
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_B, "data for position B");
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_C, "data for position C");
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_D, "data for position D");
	}

	@UnitTest(startComponent="CreateFlexLogEntry")
	public void testLog2BlankColumns() {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_LEVEL, "error");
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_A, "data for position A");
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_D, "data for position D");
	}

	@UnitTest(startComponent="CreateFlexLogEntry")
	public void testLog2AllPropertiesByVisitor() {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_LEVEL, "warn");
		
		ctx.setProperty(PROP_PARAMETER_IN_VISITOR, VALUE_FLEXLOG_VISITOR_ENDPOINT);
	}

	@UnitTest(startComponent="CreateFlexLogEntry")
	public void testLog2AllAlias() {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		
		ctx.setProperty(PROP_UPSTREAM_PARAMETER_IN_LEVEL, "warn");
		
		ctx.setProperty(PROP_PARAMETER_IN_LOG_MESSAGE, "data for position A");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_MESSAGE_DETAIL, "data for position B");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_REFERENCE_ID, "data for position C");
		ctx.setProperty(PROP_PARAMETER_IN_EXTRA_SUPPORT_DATA, "data for position D");
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Validations
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@Override
	protected void extendedExitStateVerification(Throwable t) throws Exception {
		try {
			switch (getName()) {
				case "testLog1AllProperties" :
					assertFlexLogEntry(VALUE_LOG1, LOG1_HEADER);
					assertFlexLogEntry(VALUE_LOG1, LOG1_ENTRY);
					break;
					
				case "testLog2AllProperties" :
					assertFlexLogEntry(VALUE_LOG2, LOG2_HEADER);
					assertFlexLogEntry(VALUE_LOG2, LOG2_ENTRY);
					break;
					
				case "testLog2BlankColumns" :
					assertFlexLogEntry(VALUE_LOG2, LOG2_HEADER);
					assertFlexLogEntry(VALUE_LOG2, LOG2_ENTRY_BLANK_COLUMNS);
					break;
					
				case "testLog2AllPropertiesByVisitor" :
					assertFlexLogEntry(VALUE_LOG2, LOG2_HEADER);
					assertFlexLogEntry(VALUE_LOG2, LOG2_ENTRY);
					break;
					
				case "testLog2AllAlias" :
					assertFlexLogEntry(VALUE_LOG2, LOG2_HEADER);
					assertFlexLogEntry(VALUE_LOG2, LOG2_ENTRY);
					break;
					
				case "" :
					break;
					
				default :
					fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName()));
					break;
			}
		} catch (Throwable t2) {
			log.fatal("Exception raised in final verification.", t2);
			throw new Exception(t2);
		}
	}
	

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/

}
