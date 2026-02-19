package com.workday.custom.aunit.int239.utilities.ssk147;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int239.utilities.UtilitiesTestCase;

@AssemblyTest(project="INT239_UNDP_Payment_Studio_Integration_with_all_Layouts")
public class WriteMessageTestCase extends UtilitiesTestCase {
	private Logger log = LogControl.getLogger(getClass());

	public static final String PROP_PARAMETER_IN_LOG_NAME = "inLogName";
	public static final String PROP_PARAMETER_IN_BEAN = "inFlexLogBean";
	public static final String VAR_CONFIG = "sskFlexLogConfiguration147";
	
	public static final String PROP_PARAMETER_IN_VISITOR = "inVisitorEndpoint";
	public static final String PROP_PARAMETER_IN_RETRIEVAL_DOCUMENT_TAG = "inRetrievalDocTag";
	public static final String PROP_PARAMETER_IN_NO_LOG_ERROR = "isNoLogError";
	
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
	public static final String VALUE_FLEXLOG_VISITOR_ENDPOINT = "vm://INT239_UNDP_Payment_Studio_Integration_with_all_Layouts/AUnitSupport_VisitorEndpoint_147";

	public static final String MOCK_INITIALIZATION_SSK147_EVENT_DOCUMENTS_3RETRIEVED = "test/ssk/ssk147/SSK147_SOAP_Get_Event_Documents_Response3.xml";
	public static final String MOCK_INITIALIZATION_SSK147_EVENT_DOCUMENTS_1RETRIEVED = "test/ssk/ssk147/SSK147_SOAP_Get_Event_Documents_Response1.xml";
	public static final String MOCK_INITIALIZATION_SSK147_EVENT_DOCUMENTS_0RETRIEVED = "test/ssk/ssk147/SSK147_SOAP_Get_Event_Documents_Response0.xml";

	public static final String MOCK_FILE_SSK147_VENDOR1_XML = "test/ssk/ssk147/log2_1.csv";
	public static final String VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED = "cc-retrieve";
	public static final String VALUE_FILE1_CSV_EVENT_DOCUMENT_ENTRYID = "50684860-7622-412a-3014-4f092f012129";
	public static final String VALUE_FILE2_CSV_EVENT_DOCUMENT_ENTRYID = "7277537f-4505-4b38-243c-242a3f21220d";
	public static final String VALUE_FILE3_CSV_EVENT_DOCUMENT_ENTRYID = "4d5b7233-586b-444b-3d4c-215811332815";
	
	public static final String LOG2_PRIME_ENTRY_1 = "2023-12-12T16:45:00.000,info,a1,b1,c1,d1";
	public static final String LOG2_PRIME_ENTRY_2 = "2023-12-12T16:45:00.000,warn,a2,b2,c2,d2";
	public static final String LOG2_PRIME_ENTRY_3 = "2023-12-12T16:45:00.000,error,a3,b3,c3,d3";

	public static final String VALUE_PRIME_DOC_TAG = "SSK_FlexLog_Continuation";

	@Override
	protected String getFlexLogConfigurationFile() {
		return XML_CONFIGURATION;
	}

	
	@Override
	protected String getFileForSetIntegrationEventDocuments() {
		String returnValue = super.getFileForSetIntegrationEventDocuments();
		
		switch (getName()) {
		case "testPrimeFlexLogMultipleLogError":
			returnValue = MOCK_INITIALIZATION_SSK147_EVENT_DOCUMENTS_3RETRIEVED;
			break;
			
		case "testPrimeFlexLogNoLogError":
			returnValue = MOCK_INITIALIZATION_SSK147_EVENT_DOCUMENTS_0RETRIEVED;
			break;
			
		case "testPrimeFlexLogNoLogNoError":
			returnValue = MOCK_INITIALIZATION_SSK147_EVENT_DOCUMENTS_0RETRIEVED;
			break;
			
		case "testPrimeFlexLogSuccess":
			returnValue = MOCK_INITIALIZATION_SSK147_EVENT_DOCUMENTS_1RETRIEVED;
			break;
		}
		
		return returnValue;
	}

	private void mockOneFile() throws Exception {
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK147_VENDOR1_XML, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE1_CSV_EVENT_DOCUMENT_ENTRYID, CONTENT_TYPE_TEXT_CSV);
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
	
	@UnitTest(startComponent="PrimeFlexLog")
	public void testPrimeFlexLogNoLogError() {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVAL_DOCUMENT_TAG, VALUE_PRIME_DOC_TAG);
		ctx.setProperty(PROP_PARAMETER_IN_NO_LOG_ERROR, Boolean.TRUE);
	}
	
	@UnitTest(startComponent="PrimeFlexLog")
	public void testPrimeFlexLogNoLogNoError() {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVAL_DOCUMENT_TAG, VALUE_PRIME_DOC_TAG);
		ctx.setProperty(PROP_PARAMETER_IN_NO_LOG_ERROR, Boolean.FALSE);
	}
	
	@UnitTest(startComponent="PrimeFlexLog")
	public void testPrimeFlexLogMultipleLogError() {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVAL_DOCUMENT_TAG, VALUE_PRIME_DOC_TAG);
		ctx.setProperty(PROP_PARAMETER_IN_NO_LOG_ERROR, Boolean.TRUE);
	}
	
	@UnitTest(startComponent="PrimeFlexLog")
	public void testPrimeFlexLogSuccess() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_LOG_NAME, VALUE_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVAL_DOCUMENT_TAG, VALUE_PRIME_DOC_TAG);
		
		mockOneFile();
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
					
				case "testPrimeFlexLogSuccess" :
					assertFlexLogEntry(VALUE_LOG2, LOG2_HEADER);
					assertFlexLogEntry(VALUE_LOG2, LOG2_PRIME_ENTRY_1);
					assertFlexLogEntry(VALUE_LOG2, LOG2_PRIME_ENTRY_2);
					assertFlexLogEntry(VALUE_LOG2, LOG2_PRIME_ENTRY_3);
					break;
					
				case "testPrimeFlexLogNoLogError" :
					break;
					
				case "testPrimeFlexLogNoLogNoError" :
					break;
					
				case "testPrimeFlexLogMultipleLogError" :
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
