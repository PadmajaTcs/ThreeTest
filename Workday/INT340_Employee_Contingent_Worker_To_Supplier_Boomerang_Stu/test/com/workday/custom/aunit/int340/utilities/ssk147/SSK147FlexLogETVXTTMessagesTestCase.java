package com.workday.custom.aunit.int340.utilities.ssk147;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int340.utilities.UtilitiesTestCase;
import com.workday.mediation.impl.mediators.etv.ETVInfo;
import com.workday.mediation.impl.mediators.etv.ETVInfoCollection;

@AssemblyTest(project="INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu")
public class SSK147FlexLogETVXTTMessagesTestCase extends UtilitiesTestCase {

	public static final String PROP_PARAMETER_IN_LOG_NAME = "inLogName";
	public static final String PROP_PARAMETER_IN_MESSAGES = "inMessages";
	public static final String PROP_PARAMETER_IN_IS_CLEAR_MESSAGES = "inIsClearMessages";
	public static final String PROP_PARAMETER_IN_MIN_LOG_LEVEL = "inMinLogLevel";

	public static final String VALUE_LOG1 = "log1";
	public static final String VALUE_LOG2 = "log2";
	public static final String VALUE_LOG3 = "log3";
	
	public static final String LOG1_HEADER = "Timestamp,Severity,Summary,Actual";
	public static final String LOG2_HEADER = "Timestamp,Severity,Summary,B Details,C Details,D Details";
	public static final String LOG3_HEADER = "Timestamp,Severity,Summary,Error Code,Target Of,Target,Target WID,Target ID,Actual";
	
	public static final String XML_CONFIGURATION = "test/ssk/ssk147/SSK147_Configuration_ETVXTT.xml";

	@Override
	protected String getFlexLogConfigurationFile() {
		return XML_CONFIGURATION;
	}

	Logger log = LogControl.getLogger(getClass());

	private void setupETVXTTTest(String minSeverity) {
		ETVInfoCollection etvInfo = new ETVInfoCollection();
		
		etvInfo.add(new ETVInfo("This is a message", ETVInfo.MessageSeverity.INFO));
		etvInfo.add(new ETVInfo("This is a warning message", ETVInfo.MessageSeverity.WARNING));
		etvInfo.add(new ETVInfo("This is an error message", ETVInfo.MessageSeverity.ERROR));
		etvInfo.add(new ETVInfo("This is a critical message", ETVInfo.MessageSeverity.CRITICAL));
		
		ctx.setProperty(PROP_PARAMETER_IN_MESSAGES, etvInfo);
		if (minSeverity != null) {
			ctx.setProperty(PROP_PARAMETER_IN_MIN_LOG_LEVEL, minSeverity);
			log.info("Testing with minSeverity = " + minSeverity);
		}
	}
	
	private void setupETVXTTTestMultiple(String minSeverity) {
		ETVInfoCollection etvInfo = new ETVInfoCollection();
		
		etvInfo.add(new ETVInfo("This is a message", ETVInfo.MessageSeverity.INFO));
		etvInfo.add(new ETVInfo("This is a warning message", ETVInfo.MessageSeverity.WARNING));
		etvInfo.add(new ETVInfo("This is an error message", ETVInfo.MessageSeverity.ERROR));
		etvInfo.add(new ETVInfo("This is a critical message", ETVInfo.MessageSeverity.CRITICAL));
		etvInfo.add(new ETVInfo("This is another message", ETVInfo.MessageSeverity.INFO));
		etvInfo.add(new ETVInfo("This is another warning message", ETVInfo.MessageSeverity.WARNING));
		etvInfo.add(new ETVInfo("This is another error message", ETVInfo.MessageSeverity.ERROR));
		etvInfo.add(new ETVInfo("This is another critical message", ETVInfo.MessageSeverity.CRITICAL));
		
		ctx.setProperty(PROP_PARAMETER_IN_MESSAGES, etvInfo);
		if (minSeverity != null) {
			ctx.setProperty(PROP_PARAMETER_IN_MIN_LOG_LEVEL, minSeverity);
			log.info("Testing with minSeverity = " + minSeverity);
		}
	}
	
	private void setupETVXTTTestMultiple2(String minSeverity) {
		ETVInfoCollection etvInfo = new ETVInfoCollection();
		
		etvInfo.add("This is a message", ETVInfo.MessageSeverity.INFO);
		etvInfo.add("This is a warning message", ETVInfo.MessageSeverity.WARNING);
		etvInfo.add("This is an error message", ETVInfo.MessageSeverity.ERROR);
		etvInfo.add("This is a critical message", ETVInfo.MessageSeverity.CRITICAL);
		etvInfo.add("This is another message", ETVInfo.MessageSeverity.INFO);
		etvInfo.add("This is another warning message", ETVInfo.MessageSeverity.WARNING);
		etvInfo.add("This is another error message", ETVInfo.MessageSeverity.ERROR);
		etvInfo.add("This is another critical message", ETVInfo.MessageSeverity.CRITICAL);
		
		ctx.setProperty(PROP_PARAMETER_IN_MESSAGES, etvInfo);
		if (minSeverity != null) {
			ctx.setProperty(PROP_PARAMETER_IN_MIN_LOG_LEVEL, minSeverity);
			log.info("Testing with minSeverity = " + minSeverity);
		}
	}
	
	private void setupETVXTTTestMultipleBundled(String minSeverity) {
		ETVInfoCollection etvInfo = new ETVInfoCollection();
		
		etvInfo.add("This is a message", ETVInfo.MessageSeverity.INFO);
		etvInfo.add("This is a warning message", ETVInfo.MessageSeverity.WARNING);
		etvInfo.add("This is another warning message", ETVInfo.MessageSeverity.WARNING);
		etvInfo.add("This is an error message", ETVInfo.MessageSeverity.ERROR);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21001", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21001", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21002", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21003", null);
		etvInfo.add("This is a critical message", ETVInfo.MessageSeverity.CRITICAL);
		etvInfo.add("This is another critical message", ETVInfo.MessageSeverity.CRITICAL);
		
		ctx.setProperty(PROP_PARAMETER_IN_MESSAGES, etvInfo);
		if (minSeverity != null) {
			ctx.setProperty(PROP_PARAMETER_IN_MIN_LOG_LEVEL, minSeverity);
			log.info("Testing with minSeverity = " + minSeverity);
		}
	}
	
	private void setupETVXTTTestMultipleBundledErrorsOnly(String minSeverity) {
		ETVInfoCollection etvInfo = new ETVInfoCollection();
		
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21001", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21001", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21002", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21003", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21004", null);
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, null, null, "21005", null);
		
		ctx.setProperty(PROP_PARAMETER_IN_MESSAGES, etvInfo);
		if (minSeverity != null) {
			ctx.setProperty(PROP_PARAMETER_IN_MIN_LOG_LEVEL, minSeverity);
			log.info("Testing with minSeverity = " + minSeverity);
		}
	}
	
	private void setupEmptyETVXTTTest() {
		ETVInfoCollection etvInfo = new ETVInfoCollection();
		
		ctx.setProperty(PROP_PARAMETER_IN_MESSAGES, etvInfo);
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LOG_LEVEL, "info");
	}
	
	private void setupAllFields() {
		ETVInfoCollection etvInfo = new ETVInfoCollection();
		
		etvInfo.add("This is a message", ETVInfo.MessageSeverity.INFO, "0", "Employee", "Steve Morgan", VALUE_WID_1, "21002", "Test Info");
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, "1", "Employee", "Logan McNeil", VALUE_WID_2, "21001", "Test Bundled");
		etvInfo.add("This is a bundled error message", ETVInfo.MessageSeverity.ERROR, "1", "Employee", "Steve Morgan", VALUE_WID_1, "21002", "Test Bundled");
		etvInfo.add("This is a different bundled error message", ETVInfo.MessageSeverity.ERROR, "2", "Employee", "Logan McNeil", VALUE_WID_2, "21001", "Test Different Bundled");
		etvInfo.add("This is a different bundled error message", ETVInfo.MessageSeverity.ERROR, "2", "Employee", "Steve Morgan", VALUE_WID_1, "21002", "Test Different Bundled");
		
		ctx.setProperty(PROP_PARAMETER_IN_MESSAGES, etvInfo);
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LOG_LEVEL, "info");
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	// LOG 1
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTNoMessagesLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupEmptyETVXTTTest();
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTDefaultMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTest(null);
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTWarnMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTest("WARNING");
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTErrorMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTest("ERROR");
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTCriticalMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTest("CRITICAL");
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesDefaultMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTestMultiple(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiples2DefaultMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTestMultiple2(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesBundledDefaultMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTestMultipleBundled(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesBundledErrorsOnlyDefaultMinLevelLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupETVXTTTestMultipleBundledErrorsOnly(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTAllFieldsLog1() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG1);
		setupAllFields();
	}

	// LOG 2
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTNoMessagesLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupEmptyETVXTTTest();
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTDefaultMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTest(null);
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTWarnMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTest("WARNING");
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTErrorMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTest("ERROR");
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTCriticalMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTest("CRITICAL");
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesDefaultMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTestMultiple(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiples2DefaultMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTestMultiple2(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesBundledDefaultMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTestMultipleBundled(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesBundledErrorsOnlyDefaultMinLevelLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupETVXTTTestMultipleBundledErrorsOnly(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTAllFieldsLog2() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		setupAllFields();
	}

	// LOG 3
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTNoMessagesLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupEmptyETVXTTTest();
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTDefaultMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTest(null);
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTWarnMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTest("WARNING");
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTErrorMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTest("ERROR");
	}
	
	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTCriticalMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTest("CRITICAL");
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesDefaultMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTestMultiple(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiples2DefaultMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTestMultiple2(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesBundledDefaultMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTestMultipleBundled(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTMultiplesBundledErrorsOnlyDefaultMinLevelLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupETVXTTTestMultipleBundledErrorsOnly(null);
	}

	@UnitTest(startComponent="FlexLogETVXTTMessages")
	public void testETVXTTAllFieldsLog3() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG3);
		setupAllFields();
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
		if ("testETVXTTNoMessagesLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEmpty(VALUE_LOG1);
		} else if ("testETVXTTDefaultMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("info", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("warn", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("critical", "", ""));
		} else if ("testETVXTTWarnMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("warn", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("critical", "", ""));
		} else if ("testETVXTTErrorMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("critical", "", ""));
		} else if ("testETVXTTCriticalMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("critical", "", ""));
		} else if ("testETVXTTMultiplesDefaultMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("info", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("warn", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("critical", "", ""));
		} else if ("testETVXTTMultiples2DefaultMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("info", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("warn", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("critical", "", ""));
		} else if ("testETVXTTMultiplesBundledDefaultMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("info", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("warn", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("critical", "", ""));
		} else if ("testETVXTTMultiplesBundledErrorsOnlyDefaultMinLevelLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
		} else if ("testETVXTTAllFieldsLog1".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("info", "", ""));
			assertFlexLogEntry(VALUE_LOG1, composeMessageLog1("error", "", ""));
		} else if ("testETVXTTNoMessagesLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEmpty(VALUE_LOG2);
		} else if ("testETVXTTDefaultMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("info", "This is a message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is a warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is an error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is a critical message", "", "", ""));
		} else if ("testETVXTTWarnMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is a warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is an error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is a critical message", "", "", ""));
		} else if ("testETVXTTErrorMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is an error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is a critical message", "", "", ""));
		} else if ("testETVXTTCriticalMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is a critical message", "", "", ""));
		} else if ("testETVXTTMultiplesDefaultMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("info", "This is a message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is a warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is an error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is a critical message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("info", "This is another message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is another warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is another error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is another critical message", "", "", ""));
		} else if ("testETVXTTMultiples2DefaultMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("info", "This is a message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is a warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is an error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is a critical message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("info", "This is another message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is another warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is another error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is another critical message", "", "", ""));
		} else if ("testETVXTTMultiplesBundledDefaultMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("info", "This is a message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is a warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("warn", "This is another warning message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is an error message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21001"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21002"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21003"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is a critical message", "", "", ""));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("critical", "This is another critical message", "", "", ""));
		} else if ("testETVXTTMultiplesBundledErrorsOnlyDefaultMinLevelLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21001"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21002"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21003"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21004"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "", "", "21005"));
		} else if ("testETVXTTAllFieldsLog2".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("info", "This is a message", "Test Info", VALUE_WID_1, "21002"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "Test Bundled", VALUE_WID_2, "21001"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a bundled error message", "Test Bundled", VALUE_WID_1, "21002"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a different bundled error message", "Test Different Bundled", VALUE_WID_2, "21001"));
			assertFlexLogEntry(VALUE_LOG2, composeMessageLog2("error", "This is a different bundled error message", "Test Different Bundled", VALUE_WID_1, "21002"));
		} else if ("testETVXTTNoMessagesLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEmpty(VALUE_LOG3);
		} else if ("testETVXTTDefaultMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("info", "This is a message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is a warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is an error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is a critical message", "", "", "", "", "", ""));
		} else if ("testETVXTTWarnMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is a warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is an error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is a critical message", "", "", "", "", "", ""));
		} else if ("testETVXTTErrorMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is an error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is a critical message", "", "", "", "", "", ""));
		} else if ("testETVXTTCriticalMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is a critical message", "", "", "", "", "", ""));
		} else if ("testETVXTTMultiplesDefaultMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("info", "This is a message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is a warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is an error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is a critical message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("info", "This is another message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is another warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is another error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is another critical message", "", "", "", "", "", ""));
		} else if ("testETVXTTMultiples2DefaultMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("info", "This is a message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is a warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is an error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is a critical message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("info", "This is another message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is another warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is another error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is another critical message", "", "", "", "", "", ""));
		} else if ("testETVXTTMultiplesBundledDefaultMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("info", "This is a message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is a warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("warn", "This is another warning message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is an error message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21001", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21002", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21003", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is a critical message", "", "", "", "", "", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("critical", "This is another critical message", "", "", "", "", "", ""));
		} else if ("testETVXTTMultiplesBundledErrorsOnlyDefaultMinLevelLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21001", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21002", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21003", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21004", ""));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "", "", "", "", "21005", ""));
		} else if ("testETVXTTAllFieldsLog3".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("info", "This is a message", "0", "Employee", "Steve Morgan", VALUE_WID_1, "21002", "Test Info"));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "1", "Employee", "Logan McNeil", VALUE_WID_2, "21001", "Test Bundled"));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a bundled error message", "1", "Employee", "Steve Morgan", VALUE_WID_1, "21002", "Test Bundled"));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a different bundled error message", "2", "Employee", "Logan McNeil", VALUE_WID_2, "21001", "Test Different Bundled"));
			assertFlexLogEntry(VALUE_LOG3, composeMessageLog3("error", "This is a different bundled error message", "2", "Employee", "Steve Morgan", VALUE_WID_1, "21002", "Test Different Bundled"));
		}
	}

	private String composeMessageLog1(String level, String summary, String actual) {
		return new StringBuilder().append(level).append(",").append(summary).append(",").append(actual).toString();
	}

	private String composeMessageLog2(String level, String summary, String actual, String targetWID, String targetOf) {
		return new StringBuilder().append(level).append(",").append(summary).append(",").append(actual).append(",").append(targetWID).append(",").append(targetOf).toString();
	}

	private String composeMessageLog3(String level, String summary, String errorCode, String targetOf, String target, String targetWID, String targetID, String actual) {
		return new StringBuilder().append(level).append(",").append(summary).append(",").append(errorCode).append(",").append(targetOf).append(",").append(target).append(",").append(targetWID).append(",").append(targetID).append(",").append(actual).toString();
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
}
