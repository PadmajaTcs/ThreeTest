package com.workday.custom.aunit.int340.utilities.ssk129;

import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int340.utilities.UtilitiesTestCase;

@AssemblyTest(project="INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu")
public class SSKComponent129TestCase extends UtilitiesTestCase {
	public static final String PROP_PARAMETER_IN_LOG_NAME = "inLogName";
	public static final String PROP_PARAMETER_IN_BEAN = "inFlexLogBean";
	public static final String VAR_CONFIG = "sskFlexLogConfiguration147";
	
	public static final String PROP_UPSTREAM_PARAMETER_IN_LEVEL = "inLogLevel";
	public static final String PROP_UPSTREAM_PARAMETER_IN_MESSAGE = "inLogMessage";
	public static final String PROP_UPSTREAM_PARAMETER_IN_DETAIL = "inLogDetail";
	public static final String PROP_UPSTREAM_PARAMETER_IN_A = "inUniqueA";
	public static final String PROP_UPSTREAM_PARAMETER_IN_B = "inUniqueB";
	public static final String PROP_UPSTREAM_PARAMETER_IN_C = "inUniqueC";
	public static final String PROP_UPSTREAM_PARAMETER_IN_D = "inUniqueD";
	
	public static final String VALUE_LOG1 = "log1";
	public static final String VALUE_LOG2 = "log2";
	
	public static final String XML_CONFIGURATION = "test/ssk/ssk129/SSK129_Configuration_WriteTests.xml";
	
	public static final String VAR_GLOBAL_INPUT_DATA = "globalInputData";
	public static final String VAR_GLOBAL_OUTPUT_DATA = "globalOutputData";
	
	public static final String PROP_PARAMETER_IN_DATA_LOCATION = "inDataLocation";
	public static final String PROP_PARAMETER_IN_XSLT = "inPathToXsltFile";
	public static final String PROP_PARAMETER_IN_RETURN_LOCATION = "inReturnOutputLocation";
	public static final String PROP_PARAMETER_IN_MIN_LEVEL = "inMinLogLevel";
	public static final String PROP_PARAMETER_IN_LOG_TARGET = "inLogTarget";
	public static final String PROP_PARAMETER_IN_ABORT_ON_ERROR = "inIsAbortOnError";
	
	public static final String MOCK_XML_DATA_7 = "test/ssk/ssk129/SSK129_XML_7Records.xml";
	public static final String MOCK_XML_DATA_1 = "test/ssk/ssk129/SSK129_XML_1Record.xml";
	public static final String MOCK_XML_BAD_DATA = "test/ssk/ssk129/SSK129_XML_ResultWithBadData.xml";
	public static final String MOCK_XML_BAD_DATA_RESULT = "test/ssk/ssk129/SSK129_XML_BadDataTransformResult.xml";
	
	public static final String MOCK_XSLT_GOOD_NOLOG = "test/ssk/ssk129/SSK129_StreamingCopyTemplate.xsl";
	public static final String MOCK_XSLT_GOOD_LOG = "test/ssk/ssk129/SSK129_CopyTemplateWithLog.xsl";
	public static final String MOCK_XSLT_BAD = "test/ssk/ssk129/SSK129_UnitTest_MalformedTransform.xsl";
	public static final String MOCK_XSLT_TRY_CATCH_JAVA = "test/ssk/ssk129/SSK129_TransformWithJavaMessages.xsl";
	public static final String MOCK_XSLT_TRY_CATCH_XSLT = "test/ssk/ssk129/SSK129_TransformWithXsltMessages.xsl";

	public static final String MOCK_XSLT_FLEX_LOG_JAVA = "test/ssk/ssk129/SSK129_TransformWithJavaFlexLog.xsl";
	public static final String MOCK_XSLT_FLEX_LOG_XSLT = "test/ssk/ssk129/SSK129_TransformWithXsltFlexLog.xsl";
	public static final String MOCK_XSLT_FLEX_LOG_XSLT_DEFAULT = "test/ssk/ssk129/SSK129_TransformWithXsltFlexLogDefault.xsl";

	public static final String MOCK_XSLT_FUNCTIONS = "test/ssk/ssk129/SSK129_CloudLogXsltFunctions.xsl";
	@Override
	protected void setUp() throws Exception {
		super.setUp();

		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, "primary");
		ctx.setProperty(PROP_PARAMETER_IN_ABORT_ON_ERROR, true);
	}
	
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
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformNoLogMessagesFromMessageToMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_GOOD_NOLOG));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setMessagePart(0, MOCK_XML_DATA_7, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="XsltPlus")
	public void testTransformNoLogMessagesFromMessageToVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_GOOD_NOLOG));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, VAR_GLOBAL_OUTPUT_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setMessagePart(0, MOCK_XML_DATA_7, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformNoLogMessagesFromVariableToMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_GLOBAL_INPUT_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_GOOD_NOLOG));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, VAR_GLOBAL_OUTPUT_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setVariable(VAR_GLOBAL_INPUT_DATA, MOCK_XML_DATA_7, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformNoLogMessagesFromVariableToVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_GLOBAL_INPUT_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_GOOD_NOLOG));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, VAR_GLOBAL_OUTPUT_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setVariable(VAR_GLOBAL_INPUT_DATA, MOCK_XML_DATA_7, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformWithMessagesFromMessageToMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_GOOD_LOG));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setMessagePart(0, MOCK_XML_DATA_1, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformHardErrorFromMessageToMessage() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_BAD));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setMessagePart(0, MOCK_XML_DATA_1, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformWithErrorTryCatchFromMessageToMessageJavaLog() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_TRY_CATCH_JAVA));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setMessagePart(0, MOCK_XML_BAD_DATA, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformWithErrorTryCatchFromMessageToMessageXsltLog() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_TRY_CATCH_XSLT));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		
		setMessagePart(0, MOCK_XML_BAD_DATA, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformWithFlexLogJavaFromMessageToMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_FLEX_LOG_JAVA));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG2);
		
		setMessagePart(0, MOCK_XML_BAD_DATA, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformWithFlexLogXsltFromMessageToMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_FLEX_LOG_XSLT));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG2);
	
		setMessagePart(0, MOCK_XML_BAD_DATA, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformWithFlexLogDefaultTargetXsltFromMessageToMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_FLEX_LOG_XSLT_DEFAULT));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "info");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG_FLEXLOG_DEFAULT);
	
		setMessagePart(0, MOCK_XML_BAD_DATA, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="XsltPlus")
	public void testTransformWithXsltFunctions() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_XSLT, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_XSLT_FUNCTIONS));
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_MIN_LEVEL, "debug");
		
		setMessagePart(0, MOCK_XML_BAD_DATA, CONTENT_TYPE_TEXT_XML);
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
		if (!testsExpectingHandledExceptions.contains(getName())) {
			if ("testTransformWithMessagesFromMessageToMessage".equalsIgnoreCase(getName())) {
				assertPrimaryCloudLogEntryHTML("info", "Summary Message", "Message details", null, null, null, null, null);
			} else if ("testTransformWithMessagesFromMessageToMessage".equalsIgnoreCase(getName())) {
				assertPrimaryCloudLogEntryHTML("warn", "Error occurred during date calculation", "Invalid date \"`1959-05-22-07:00\" (Non-numeric year component)", "21002", "mctx:vars/localInMemoryXslt", "err:FORG0001", "", "`1959-05-22-07:00");
			} else if (getName().startsWith("testTransformWithFlexLog")) {
				assertFlexLogEntry("log2", "warn,\"Invalid date \"\"`1959-05-22-07:00\"\" (Non-numeric year component)\",err:FORG0001,21002,mctx:vars/localInMemoryXslt");
			} else if ("testTransformWithXsltFunctions".equalsIgnoreCase(getName())) {
				String cleanSummary = "Summary Characters";
				String cleanDetails = "Detail Characters";
				String cleanReference = "Reference Characters";
				String cleanLocalIn = "LocalIn Characters";
				String cleanNumber = "Number Characters";
				String cleanCode = "Code Characters";
				String cleanSupport = "Support Characters";

				String specialSummary = "Summary & < > \\\" ' Characters";
				String specialDetails = "Detail & < > \\\" ' Characters";
				String specialReference = "Reference & < > \\\" ' Characters";
				String specialLocalIn = "LocalIn & < > \\\" ' Characters";
				String specialNumber = "Number & < > \\\" ' Characters";
				String specialCode = "Code & < > \\\" ' Characters";
				String specialSupport = "Support & < > \\\" ' Characters";
				    
				String encodedSummary = "Summary & < > \\\" ' Characters";
				String encodedDetails = "Detail & < > \\\" ' Characters";
				String encodedReference = "Reference & < > \\\" ' Characters";
				String encodedLocalIn = "LocalIn & < > \\\" ' Characters";
				String encodedNumber = "Number & < > \\\" ' Characters";
				String encodedCode = "Code & < > \\\" ' Characters";
				String encodedSupport = "Support & < > \\\" ' Characters";
				    
				String mixedSummary = "Summary & < > \\\" ' $ & < > \\\" ' . Characters";
				String mixedDetails = "Detail & < > \\\" ' $ & < > \\\" ' . Characters";
				String mixedReference = "Reference & < > \\\" ' $ & < > \\\" ' . Characters";
				String mixedLocalIn = "LocalIn & < > \\\" ' $ & < > \\\" ' . Characters";
				String mixedNumber = "Number & < > \\\" ' $ & < > \\\" ' . Characters";
				String mixedCode = "Code & < > \\\" ' $ & < > \\\" ' . Characters";
				String mixedSupport = "Support & < > \\\" ' $ & < > \\\" ' . Characters";

				// 01
				assertPrimaryCloudLogEntryHTML("info", cleanSummary, null, null, null, null, null, null);
				// 02
				assertPrimaryCloudLogEntryHTML("info", specialSummary, null, null, null, null, null, null);
				// 03
				assertPrimaryCloudLogEntryHTML("info", encodedSummary, null, null, null, null, null, null);
				// 04
				assertPrimaryCloudLogEntryHTML("info", mixedSummary, null, null, null, null, null, null);
				// 05
				assertPrimaryCloudLogEntryHTML("debug", cleanSummary, null, null, null, null, null, null);
				// 06
				assertPrimaryCloudLogEntryHTML("debug", specialSummary, null, null, null, null, null, null);
				// 07
				assertPrimaryCloudLogEntryHTML("debug", encodedSummary, null, null, null, null, null, null);
				// 08
				assertPrimaryCloudLogEntryHTML("debug", mixedSummary, null, null, null, null, null, null);
				// 09
				assertPrimaryCloudLogEntryHTML("warn", cleanSummary, null, null, null, null, null, null);
				// 10
				assertPrimaryCloudLogEntryHTML("warn", specialSummary, null, null, null, null, null, null);
				// 11
				assertPrimaryCloudLogEntryHTML("warn", encodedSummary, null, null, null, null, null, null);
				// 12
				assertPrimaryCloudLogEntryHTML("warn", mixedSummary, null, null, null, null, null, null);
				// 13
				assertPrimaryCloudLogEntryHTML("error", cleanSummary, cleanDetails, null, null, null, null, null);
				// 14
				assertPrimaryCloudLogEntryHTML("error", specialSummary, specialDetails, null, null, null, null, null);
				// 15
				assertPrimaryCloudLogEntryHTML("error", encodedSummary, encodedDetails, null, null, null, null, null);
				// 16
				assertPrimaryCloudLogEntryHTML("error", mixedSummary, mixedDetails, null, null, null, null, null);
				// 17
				assertPrimaryCloudLogEntryHTML("critical", cleanSummary, null, cleanReference, null, null, null, null);
				// 18
				assertPrimaryCloudLogEntryHTML("critical", specialSummary, null, specialReference, null, null, null, null);
				// 19
				assertPrimaryCloudLogEntryHTML("critical", encodedSummary, null, encodedReference, null, null, null, null);
				// 20
				assertPrimaryCloudLogEntryHTML("critical", mixedSummary, null, mixedReference, null, null, null, null);
				// 21
				assertPrimaryCloudLogEntryHTML("debug", cleanSummary, cleanDetails, cleanReference, null, null, null, null);
				// 22
				assertPrimaryCloudLogEntryHTML("debug", specialSummary, specialDetails, specialReference, null, null, null, null);
				// 23
				assertPrimaryCloudLogEntryHTML("debug", encodedSummary, encodedDetails, encodedReference, null, null, null, null);
				// 24
				assertPrimaryCloudLogEntryHTML("debug", mixedSummary, mixedDetails, mixedReference, null, null, null, null);
				// 25
				assertPrimaryCloudLogEntryHTML("warn", cleanSummary, null, cleanReference, cleanLocalIn, cleanCode, cleanNumber, cleanSupport);
				// 26
				assertPrimaryCloudLogEntryHTML("warn", specialSummary, null, specialReference, specialLocalIn, specialCode, specialNumber, specialSupport);
				// 27
				assertPrimaryCloudLogEntryHTML("warn", encodedSummary, null, encodedReference, encodedLocalIn, encodedCode, encodedNumber, encodedSupport);
				// 28
				assertPrimaryCloudLogEntryHTML("warn", mixedSummary, null, mixedReference, mixedLocalIn, mixedCode, mixedNumber, mixedSupport);
				// 29
				assertPrimaryCloudLogEntryHTML("info", cleanSummary, cleanDetails, cleanReference, cleanLocalIn, cleanCode, cleanNumber, cleanSupport);
				// 30
				assertPrimaryCloudLogEntryHTML("info", specialSummary, specialDetails, specialReference, specialLocalIn, specialCode, specialNumber, specialSupport);
				// 31
				assertPrimaryCloudLogEntryHTML("info", encodedSummary, encodedDetails, encodedReference, encodedLocalIn, encodedCode, encodedNumber, encodedSupport);
				// 32
				assertPrimaryCloudLogEntryHTML("info", mixedSummary, mixedDetails, mixedReference, mixedLocalIn, mixedCode, mixedNumber, mixedSupport);
			}
		}
	}

	@Override
	protected void handledExceptionVerification(Throwable t) throws Exception {
		super.handledExceptionVerification(t);
		
		if ("testTransformHardErrorFromMessageToMessage".equalsIgnoreCase(getName())) {
			
		}
	}
	
	@AssertAfter(id="ApplyTransform_129")
	public void verifyTransform() throws Exception {
		if ("testTransformNoLogMessagesFromMessageToMessage".equalsIgnoreCase(getName()) ||
				"testTransformNoLogMessagesFromVariableToMessage".equalsIgnoreCase(getName())) {
			assertTrue(String.format("Application of the XSLT copy template did not match [%1$s]", MOCK_XML_DATA_7),
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_7, CONTENT_TYPE_TEXT_XML));
		} else if ("testTransformNoLogMessagesFromMessageToVariable".equalsIgnoreCase(getName()) ||
				"testTransformNoLogMessagesFromVariableToVariable".equalsIgnoreCase(getName())) {
			assertTrue(String.format("Application of the XSLT copy template did not match [%1$s]", MOCK_XML_DATA_7),
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_7, CONTENT_TYPE_TEXT_XML));
		} else if ("testTransformWithMessagesFromMessageToMessage".equalsIgnoreCase(getName())) {
			assertTrue(String.format("Application of the XSLT copy template did not match [%1$s]", MOCK_XML_DATA_1),
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_1, CONTENT_TYPE_TEXT_XML));
		} else if ("testTransformWithErrorTryCatchFromMessageToMessageJavaLog".equalsIgnoreCase(getName())) {
			assertTrue(String.format("Application of the XSLT copy template did not match [%1$s]", MOCK_XML_BAD_DATA_RESULT),
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_XML_BAD_DATA_RESULT, CONTENT_TYPE_TEXT_XML));
		} else if ("testTransformWithErrorTryCatchFromMessageToMessageXsltLog".equalsIgnoreCase(getName())) {
			assertTrue(String.format("Application of the XSLT copy template did not match [%1$s]", MOCK_XML_BAD_DATA_RESULT),
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_XML_BAD_DATA_RESULT, CONTENT_TYPE_TEXT_XML));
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
