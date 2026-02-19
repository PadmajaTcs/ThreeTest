package com.workday.custom.aunit.int340.utilities.ssk118;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;

import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.AssertBefore;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int340.utilities.UtilitiesTestCase;
import com.workday.custom.int340.MediationConstants;
import com.workday.custom.int340.ssk147.FlexLogBean;

@AssemblyTest(project="INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu")
public class SSKComponent118FlexLogTestCase extends UtilitiesTestCase {
	
	public static final String VAR_LOCAL_SSK118_RESPONSE = "c2pAggregatedResult118";
	public static final String VAR_LOCAL_SSK118_PRE_TRANSFORM = "localPreTransformData118";
	public static final String VAR_LOCAL_SSK118_ORIGINAL_REQUESTS = "localOriginalRequests118";

	public static final String PROP_PARAMETER_IN_INTEGRATION_EVENT_WID = "inImportIntegrationEventWID";
	public static final String PROP_PARAMETER_IN_REQUEST_FILENAME = "inRequestFilename";
	public static final String PROP_PARAMETER_IN_NO_IMPORT_LOG_LEVEL = "inLogLevelForNoImportProcessesFound";
	public static final String PROP_PARAMETER_IN_LOG_SUCCESS = "inIsLogSuccessfulRecords";
	
	public static final String PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH = "inFlexLogCustomFunctionPath";
	public static final String PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE = "inIsForceSingleFlexLog";

	public static final String PROP_LOCAL_PROCESS_WID = "localProcessWID";
	public static final String PROP_LOCAL_IS_IMPORT_REQUESTS = "localIsImportRequests";
	public static final String PROP_LOCAL_IS_DO_NOT_MATCH = "localIsDoNotMatch";
	public static final String PROP_LOCAL_NODE_NAME = "localRootNodeName118";
	public static final String PROP_LOCAL_EFFECTIVE_DATE= "localEffectiveAsOf";
	public static final String PROP_LOCAL_ENTRY_DATETIME = "localEntryAsOf";
	public static final String PROP_LOCAL_SSK118_XSLT_MESSAGES = "localXsltMessages118";
	public static final String PROP_LOCAL_C2P_DATA = "localIsC2PData";
	public static final String PROP_LOCAL_XSLT_USES_FLEXLOG = "localIsXsltUsesFlexLog118";
	public static final String PROP_LOCAL_FLEXLOG_PATH = "localFxPath118";
	public static final String PROP_LOCAL_CUSTOM_FX_PATH = "localFlexLogCustomFunctionPath118";
	public static final String PROP_LOCAL_FLEXLOG_TARGET = "localFlexLogTarget118";

	public static final String VALUE_EVENT_DOCUMENT_COLLECTION_CLOUD = "cloud";
	public static final String VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED = "cc-retrieve";
	public static final String VALUE_FILE_VENDOR1_XML_EVENT_DOCUMENT_ENTRYID = "50684860-7622-412a-3014-4f092f012129";
	public static final String VALUE_FILE_VENDOR2_XML_EVENT_DOCUMENT_ENTRYID = "7277537f-4505-4b38-243c-242a3f21220d";
	public static final String VALUE_FILE_VENDOR3_XML_EVENT_DOCUMENT_ENTRYID = "4d5b7233-586b-444b-3d4c-215811332815";
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYID4 = "73567631-5c0e-495c-3d25-26150c6b550c";
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYID5 = "0d540205-1e3b-4d4e-1f3a-053d317d7c7b";
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYID9 = "29640a54-6e1e-4128-396b-0f2f1e231d20";
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYIDA = "2c51086e-1c5e-4d3f-0e79-291209501364";
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYIDB = "566e4c0a-4247-4270-2e2d-2b7b6458420a";
	
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYID6 = "21500d2f-1442-4176-063e-344938211d4e";
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYID7 = "33574522-7a07-412c-2c32-197b042c6547";
	public static final String VALUE_FILE_EVENT_DOCUMENT_ENTRYID8 = "7c465452-0c6c-493b-362b-173042292a1b";
	
	public static final String VALUE_DEFAULT_ARCHIVE_FILENAME = "ImportRequests.zip";

	public static final String VALUE_FLEXLOG_TARGET_LOG1 = "log1";
	public static final String VALUE_FLEXLOG_TARGET_LOG2 = "log2";
	public static final String VALUE_FLEXLOG_TARGET_EARNING = "Import_Eligible_Earnings_Override_Request";
	public static final String VALUE_FLEXLOG_TARGET_PAYROLL = "Import_Payroll_Input_Request";
	public static final String VALUE_FLEXLOG_VISITOR_ENDPOINT = "vm://INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/AUnitSupport_VisitorEndpoint_118";

	public static final String MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES = "test/ssk/ssk118/SSK118_localImportProcessMessages118_Results.xml";
	public static final String MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES_NONE = "test/ssk/ssk118/SSK118_localImportProcessMessages118_NoResults.xml";
	public static final String MOCK_FILE_SSK118_REQUESTS_SINGLE_NO_DETAIL = "test/ssk/ssk118/SSK118_1Requests_NoDetail.zip";
	public static final String MOCK_FILE_SSK118_REQUESTS_SINGLE_WITH_DETAIL = "test/ssk/ssk118/SSK118_1Requests_WithDetail.zip";
	public static final String MOCK_FILE_SSK118_REQUESTS_DOUBLE_NO_DETAIL = "test/ssk/ssk118/SSK118_2Requests_NoDetail.zip";
	public static final String MOCK_FILE_SSK118_REQUESTS_DOUBLE_WITH_DETAIL = "test/ssk/ssk118/SSK118_2Requests_WithDetail.zip";
	public static final String MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL = "test/ssk/ssk118/SSK118_3Requests_WithDetail.zip";
	public static final String MOCK_FILE_SSK118_REQUESTS_TRIPLE_NO_DETAIL = "test/ssk/ssk118/SSK118_3Requests_NoDetail.zip";
	public static final String MOCK_FILE_SSK118_REQUESTS_NONE = "test/ssk/ssk118/SSK118_NoRequests.zip";
	public static final String MOCK_FILE_SSK118_REQUESTS_SPECIAL_CHARS = "test/ssk/ssk118/SSK118_XML_SpecialCharacters.zip";
	public static final String MOCK_SSK118_RESPONSE_GET_EVENT_DOCUMENTS = "test/ssk/ssk118/SSK118_SOAP_Get_Event_Documents.xml";
	public static final String MOCK_SSK118_RESPONSE_GET_EVENT_DOCUMENTS_NONE = "test/ssk/ssk118/SSK118_SOAP_Get_Event_Documents_NoFiles.xml";
	public static final String MOCK_SSK118_RESPONSE_GET_EVENT_DOCUMENTS_MULTI = "test/ssk/ssk118/SSK118_SOAP_Get_Event_Documents_MultiFiles.xml";
	public static final String MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_0b09 = "test/ssk/ssk118/SSK118_SOAP_GetImportProcessMessagesRequest_0b09.xml";
	public static final String MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_964d = "test/ssk/ssk118/SSK118_SOAP_GetImportProcessMessagesRequest_964d.xml";
	public static final String MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_daf1 = "test/ssk/ssk118/SSK118_SOAP_GetImportProcessMessagesRequest_daf1.xml";
	public static final String MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_49bf= "test/ssk/ssk118/SSK118_SOAP_GetImportProcessMessagesRequest_49bf.xml";
	public static final String MOCK_SSK118_PRE_TRANSFORM_RESULTS_0b09 = "test/ssk/ssk118/SSK118_localPreTransformData118_0b09_Results.xml";
	public static final String MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_964d = "test/ssk/ssk118/SSK118_localPreTransformData118_964d_NoResults.xml";
	public static final String MOCK_SSK118_PRE_TRANSFORM_RESULTS_964d = "test/ssk/ssk118/SSK118_localPreTransformData118_964d_Results.xml";
	public static final String MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_daf1 = "test/ssk/ssk118/SSK118_localPreTransformData118_daf1_NoResults.xml";
	public static final String MOCK_SSK118_PRE_TRANSFORM_RESULTS_daf1 = "test/ssk/ssk118/SSK118_localPreTransformData118_daf1_Results.xml";
	public static final String MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_49bf = "test/ssk/ssk118/SSK118_localPreTransformData118_49bf_NoResults.xml";
	public static final String MOCK_SSK118_PRE_TRANSFORM_RESULTS_49bf = "test/ssk/ssk118/SSK118_localPreTransformData118_49bf_Results.xml";
	public static final String MOCK_SSK118_XSLT_OVERRIDE = "test/ssk/ssk118/SSK118_XSLT_Override.xsl";

	protected boolean isExecuting964d = false;
	protected boolean isExecutingdaf1 = false;
	protected boolean isExecuting49bf = false;
	protected boolean isExecuting0b09 = false;
	protected boolean isExecuted964d = false;
	protected boolean isExecuteddaf1 = false;
	protected boolean isExecuted49bf = false;
	protected boolean isExecuted0b09 = false;
	
	protected boolean isExecuteRouteLogChoice = true;
	
	public static final String PROP_LOCAL_AUNIT_LOGBY = "aunitLogBy";
	public static final String VALUE_AUNIT_LOG_PROPERTY = "Property";
	public static final String VALUE_AUNIT_LOG_ALIAS = "Alias";
	
	public static final String FLEXLOG_CONFIGURATION = "test/ssk/ssk118/SSK118_FlexLogForTests.xml";
	public static final String FLEXLOG_CUSTOM_LOG_FX = "test/ssk/ssk118/SSK118_FlexLog_customLogFunction.xsl";
	
	public static final String LOG1_PARAM_SUMMARY = "flSummary";
	public static final String LOG1_PARAM_DETAIL = "flDetail";
	public static final String LOG1_PARAM_REFERENCE = "flReference";
	public static final String LOG1_PARAM_NUMBER = "flNumber";

	public static final String LOG2_PARAM_DETAIL = "flDetail";
	public static final String LOG2_PARAM_NUMBER = "flLineNumber";
	public static final String LOG2_PARAM_EMPLOYEE = "flEmployee";
	public static final String LOG2_PARAM_POSITION = "flPosition";
	public static final String LOG2_PARAM_AMOUNT = "flAmount";
	
	public static final String REQUEST_PARAM_PERIOD = "flPeriod";
	public static final String REQUEST_PARAM_BATCH = "flBatch";
	public static final String REQUEST_PARAM_START = "flStart";
	public static final String REQUEST_PARAM_END = "flEnd";
	
	private int expectedMessageCount;
	
	@Override
	protected void setUp() throws Exception {
		super.setUp();
		
		ctx.setProperty(PROP_PARAMETER_IN_API_VERSION, VALUE_API_VERSION);
		ctx.setProperty(PROP_PARAMETER_IN_VALIDATE_ONLY, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_ABORT_ON_ERROR, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);
		ctx.setProperty(PROP_PARAMETER_IN_NO_IMPORT_LOG_LEVEL, "warn");

		ctx.setProperty(PROP_PARAMETER_IN_INTEGRATION_EVENT_WID, VALUE_WID_1);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.FALSE);

		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_SINGLE_NO_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_VENDOR1_XML_EVENT_DOCUMENT_ENTRYID, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_SINGLE_WITH_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_VENDOR2_XML_EVENT_DOCUMENT_ENTRYID, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_DOUBLE_NO_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_VENDOR3_XML_EVENT_DOCUMENT_ENTRYID, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_DOUBLE_WITH_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_EVENT_DOCUMENT_ENTRYID4, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_TRIPLE_NO_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_EVENT_DOCUMENT_ENTRYIDA, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_EVENT_DOCUMENT_ENTRYID9, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_NONE, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_EVENT_DOCUMENT_ENTRYID5, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_SPECIAL_CHARS, VALUE_EVENT_DOCUMENT_COLLECTION_RETRIEVED, VALUE_FILE_EVENT_DOCUMENT_ENTRYIDB, CONTENT_TYPE_APPLICATION_ZIP);

		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_SINGLE_NO_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_CLOUD, VALUE_FILE_EVENT_DOCUMENT_ENTRYID6, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_SINGLE_WITH_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_CLOUD, VALUE_FILE_EVENT_DOCUMENT_ENTRYID7, CONTENT_TYPE_APPLICATION_ZIP);
		registerBlobitoryResourceToInitialize(MOCK_FILE_SSK118_REQUESTS_DOUBLE_NO_DETAIL, VALUE_EVENT_DOCUMENT_COLLECTION_CLOUD, VALUE_FILE_EVENT_DOCUMENT_ENTRYID8, CONTENT_TYPE_APPLICATION_ZIP);
		
		expectedMessageCount = 0;
	}
	
	@Override
	protected void tearDown() throws Exception {
		FlexLogBean flBean = ((FlexLogBean)ctx.getProperty(MediationConstants.PROPERTY_SSK_FLEX_LOG));
		for (String logName : flBean.getAllLogNames()) {
			(flBean.getFlexLog(logName)).getLogData();
		}

		super.tearDown();
	}

	@Override
	protected String getFlexLogConfigurationFile() {
		return FLEXLOG_CONFIGURATION;
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestNoDetailsLogByPropertyClear() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_NO_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG1);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_VISITOR, VALUE_FLEXLOG_VISITOR_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_CLEAR, Boolean.TRUE);
		
		this.ctx.setProperty(PROP_LOCAL_AUNIT_LOGBY, VALUE_AUNIT_LOG_PROPERTY);
		
		expectedMessageCount = 3;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestNoDetailsLogByPropertyNoClear() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_NO_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG1);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_VISITOR, VALUE_FLEXLOG_VISITOR_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_CLEAR, Boolean.FALSE);
		
		this.ctx.setProperty(PROP_LOCAL_AUNIT_LOGBY, VALUE_AUNIT_LOG_PROPERTY);
		
		expectedMessageCount = 3;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestNoDetailsLogByAliasClear() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_NO_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG1);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_VISITOR, VALUE_FLEXLOG_VISITOR_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_CLEAR, Boolean.TRUE);
		
		this.ctx.setProperty(PROP_LOCAL_AUNIT_LOGBY, VALUE_AUNIT_LOG_ALIAS);
		
		expectedMessageCount = 3;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsForceLog2AllRecords() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.TRUE);
		
		expectedMessageCount = 11;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsByRequestLog2AllRecords() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.TRUE);
		
		expectedMessageCount = 11;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsByRequestDefaultAllRecords() throws Exception {
		expectUnhandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG_FLEXLOG_DEFAULT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.TRUE);
		
		expectedMessageCount = 0;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsForceDefaultAllRecords() throws Exception {
		expectUnhandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG_FLEXLOG_DEFAULT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.TRUE);
		
		expectedMessageCount = 0;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsForceLog2ErrorsOnly() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.FALSE);
		
		expectedMessageCount = 3;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsByRequestLog2ErrorsOnly() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.FALSE);
		
		expectedMessageCount = 3;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsByRequestDefaultErrorsOnly() throws Exception {
		expectUnhandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG_FLEXLOG_DEFAULT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.FALSE);
		
		expectedMessageCount = 0;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testTripleRequestWithDetailsForceDefaultErrorsOnly() throws Exception {
		expectUnhandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_TRIPLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG_FLEXLOG_DEFAULT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.FALSE);
		
		expectedMessageCount = 0;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testNoRequestsExpectingNoDetails() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_NONE, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG1);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_VISITOR, VALUE_FLEXLOG_VISITOR_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_CLEAR, Boolean.FALSE);
		
		this.ctx.setProperty(PROP_LOCAL_AUNIT_LOGBY, VALUE_AUNIT_LOG_PROPERTY);
		
		expectedMessageCount = 0;
	}
	
	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testNoRequestsExpectingDetail() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_NONE, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		
		expectedMessageCount = 0;
	}
	
	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testNoRequestsDebug() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_NONE, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG1);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		
		expectedMessageCount = 0;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testNoFileFound() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_DOUBLE_WITH_DETAIL, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FUNCTION_PATH, FLEXLOG_CUSTOM_LOG_FX);
		
		expectedMessageCount = 0;
	}

	@UnitTest(startComponent="ReportResultsOfCallSoapImport")
	public void testXsltOverrideSingleRequestWithDetailsByRequestLog2AllRecords() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_REQUEST_FILENAME, StringUtils.substringAfterLast(MOCK_FILE_SSK118_REQUESTS_SPECIAL_CHARS, "/"));
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_FLEXLOG_TARGET_LOG2);
		ctx.setProperty(PROP_PARAMETER_IN_FLEXLOG_FORCE_SINGLE, Boolean.FALSE);
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, Boolean.TRUE);
		ctx.setProperty(PROP_PARAMETER_IN_XSLT_PATH, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, MOCK_SSK118_XSLT_OVERRIDE));
		
		expectedMessageCount = 11;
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
		List<String> defaultMessages = new ArrayList<String>();
		List<String> log1Messages = new ArrayList<String>();
		List<String> log2Messages = new ArrayList<String>();
		List<String> earningMessages = new ArrayList<String>();
		List<String> inputMessages = new ArrayList<String>();
		
		if (!StringUtils.contains(getName(), "NoErrors") && (!this.testsExpectingHandledExceptions.contains(getName()))) {
			if (isExecuted964d) {
				verifyLoggedMessagesFor964d(defaultMessages, log1Messages, log2Messages, earningMessages, inputMessages);
			} 
			if (isExecuteddaf1) {
				verifyLoggedMessagesFordaf1(defaultMessages, log1Messages, log2Messages, earningMessages, inputMessages);
			} 
			if (isExecuted49bf) {
				verifyLoggedMessagesFor49bf(defaultMessages, log1Messages, log2Messages, earningMessages, inputMessages);
			}
			if (isExecuted0b09) {
				verifyLoggedMessagesFor0b09(defaultMessages, log1Messages, log2Messages, earningMessages, inputMessages);
			}
		} else if ("testNoFileFound".equalsIgnoreCase(getName())) {
			verifyLoggedMessageNoImports();
		} else if ("testNoRequests".equalsIgnoreCase(getName()) || "testNoRequestsDebug".equalsIgnoreCase(getName())) {
			verifyLoggedMessageEmptyFile();
		}
		
		assertFlexLogEntries(VALUE_LOG_FLEXLOG_DEFAULT, defaultMessages);
		assertFlexLogEntries(VALUE_FLEXLOG_TARGET_LOG1, log1Messages);
		assertFlexLogEntries(VALUE_FLEXLOG_TARGET_LOG2, log2Messages);
		assertFlexLogEntries(VALUE_FLEXLOG_TARGET_EARNING, earningMessages);
		assertFlexLogEntries(VALUE_FLEXLOG_TARGET_PAYROLL, inputMessages);
		
		List<String> localPropertiesRemovedInCleanUp = new ArrayList<String>();
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_PROCESS_WID);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_IS_IMPORT_REQUESTS);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_IS_DO_NOT_MATCH);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_NODE_NAME);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_SSK118_XSLT_MESSAGES);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_EFFECTIVE_DATE);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_ENTRY_DATETIME);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_C2P_DATA);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_XSLT_USES_FLEXLOG);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_FLEXLOG_PATH);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_CUSTOM_FX_PATH);
		localPropertiesRemovedInCleanUp.add(PROP_LOCAL_FLEXLOG_TARGET);
		
		Iterator<?> propertyNameIterator = ctx.getPropertyNames();

		while (propertyNameIterator.hasNext()) {
			String propertyName = String.valueOf(propertyNameIterator.next());

			if (localPropertiesRemovedInCleanUp.contains(propertyName)) {
				assertFalse(String.format(MESSAGE_PROPERTY_NOT_REMOVED,  propertyName), ctx.containsProperty(propertyName));
			}

			verifyGlobalPropertyNotModified(propertyName, null);
		}
		
		List<String> localVariablesRemovedInCleanUp = new ArrayList<String>();
		localVariablesRemovedInCleanUp.add(VAR_LOCAL_SSK118_RESPONSE);
		localVariablesRemovedInCleanUp.add(VAR_LOCAL_SSK118_PRE_TRANSFORM);
		localVariablesRemovedInCleanUp.add(VAR_LOCAL_SSK118_ORIGINAL_REQUESTS);
		
		verifyMediationContextVariablesRemoved(localVariablesRemovedInCleanUp);
	}
		
	@AssertAfter(id="LoggingDetail_118", step="InitValues")
	public void maintainTrackingState() throws Exception {
		String processWID = String.valueOf(ctx.getProperty(PROP_LOCAL_PROCESS_WID));
		
		isExecuting964d = VALUE_WID_20.equalsIgnoreCase(processWID);
		isExecutingdaf1 = VALUE_WID_21.equalsIgnoreCase(processWID);
		isExecuting49bf = VALUE_WID_22.equalsIgnoreCase(processWID);
		isExecuting0b09 = VALUE_WID_23.equalsIgnoreCase(processWID);
		
		isExecuted964d = isExecuted964d || isExecuting964d;
		isExecuteddaf1 = isExecuteddaf1 || isExecutingdaf1;
		isExecuted49bf = isExecuted49bf || isExecuting49bf;
		isExecuted0b09 = isExecuted0b09 || isExecuting0b09;
	}
	
	@AssertAfter(id="GetImportProcessMessages_InitializeAndFinalize_118")
	public void verifyGetImportProcessMessagesPrepareSoap() throws Exception {
		Map<String, String> replacements = new HashMap<String, String>();
		replacements.put(PROP_LOCAL_EFFECTIVE_DATE, String.valueOf(ctx.getProperty(PROP_LOCAL_EFFECTIVE_DATE)));
		replacements.put(PROP_LOCAL_ENTRY_DATETIME, String.valueOf(ctx.getProperty(PROP_LOCAL_ENTRY_DATETIME)));
		
		if (isExecuting964d) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_964d), 
					dynamicCompareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_964d, CONTENT_TYPE_TEXT_XML, replacements));
		} else if (isExecutingdaf1) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_daf1), 
					dynamicCompareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_daf1, CONTENT_TYPE_TEXT_XML, replacements));
		} else if (isExecuting49bf) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_49bf), 
					dynamicCompareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_49bf, CONTENT_TYPE_TEXT_XML, replacements));
		} else if (isExecuting0b09) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_0b09), 
					dynamicCompareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_SSK118_REQUEST_GET_IMPORT_PROCESS_MESSAGES_0b09, CONTENT_TYPE_TEXT_XML, replacements));
		}
	}
	
	@AssertBefore(id="RouteLogChoice_118")
	public void verifyGetImportProcessMessages() throws Exception {
		if (isExecuteRouteLogChoice) {
			isExecuteRouteLogChoice = false; 

			if (StringUtils.contains(getName(), "NoErrors")) {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_RESPONSE, MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES_NONE), 
						compareAgainstVariable(VAR_LOCAL_SSK118_RESPONSE, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES_NONE, CONTENT_TYPE_TEXT_XML));
			} else {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_RESPONSE, MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES), 
						compareAgainstVariable(VAR_LOCAL_SSK118_RESPONSE, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES, CONTENT_TYPE_TEXT_XML));
			}
		}
	}
	
	@AssertBefore(id="PrepareDetailedMessages_118")
	public void verifyMergeRequestsWithResponses() throws Exception {
		if (ctx.containsProperty(PROP_LOCAL_CUSTOM_FX_PATH)) {
			String url = ctx.getProperty(PROP_LOCAL_CUSTOM_FX_PATH).toString();
			if (url.contains("test/")) {
				ctx.setProperty(PROP_LOCAL_CUSTOM_FX_PATH, url.replace("WSAR-INF/", ""));
			}
		}

		if (isExecuting964d) {
			if (StringUtils.contains(getName(), "NoErrors")) {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_PRE_TRANSFORM, MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_964d), 
						compareAgainstVariable(VAR_LOCAL_SSK118_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_964d, CONTENT_TYPE_TEXT_XML));
			} else {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_PRE_TRANSFORM, MOCK_SSK118_PRE_TRANSFORM_RESULTS_964d), 
						compareAgainstVariable(VAR_LOCAL_SSK118_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_PRE_TRANSFORM_RESULTS_964d, CONTENT_TYPE_TEXT_XML));
			}
		} else if (isExecutingdaf1) {
			if (StringUtils.contains(getName(), "NoErrors")) {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_PRE_TRANSFORM, MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_daf1), 
						compareAgainstVariable(VAR_LOCAL_SSK118_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_daf1, CONTENT_TYPE_TEXT_XML));
			} else {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_PRE_TRANSFORM, MOCK_SSK118_PRE_TRANSFORM_RESULTS_daf1), 
						compareAgainstVariable(VAR_LOCAL_SSK118_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_PRE_TRANSFORM_RESULTS_daf1, CONTENT_TYPE_TEXT_XML));
			}
		} else if (isExecuting49bf) {
			if (StringUtils.contains(getName(), "NoErrors")) {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_PRE_TRANSFORM, MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_49bf), 
						compareAgainstVariable(VAR_LOCAL_SSK118_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_PRE_TRANSFORM_NO_RESULTS_49bf, CONTENT_TYPE_TEXT_XML));
			} else {
				assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_PRE_TRANSFORM, MOCK_SSK118_PRE_TRANSFORM_RESULTS_49bf), 
						compareAgainstVariable(VAR_LOCAL_SSK118_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_PRE_TRANSFORM_RESULTS_49bf, CONTENT_TYPE_TEXT_XML));
			}
		} else if (isExecuting0b09) {
			assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_LOCAL_SSK118_PRE_TRANSFORM, MOCK_SSK118_PRE_TRANSFORM_RESULTS_0b09), 
					compareAgainstVariable(VAR_LOCAL_SSK118_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_SSK118_PRE_TRANSFORM_RESULTS_0b09, CONTENT_TYPE_TEXT_XML));
		}
	}
	
	@SuppressWarnings("rawtypes")
	@AssertAfter(id="PrepareDetailedMessages_118")
	public void verifyDecoratedMessages() throws Exception {
		List messages = ((List)ctx.getProperty(PROP_LOCAL_SSK118_XSLT_MESSAGES));
		assertEquals(
				String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_LOCAL_SSK118_XSLT_MESSAGES), 
				expectedMessageCount, 
				messages.size());
	}

	private String composeMessageDefault(String separator, String level, String summary, String detail, String reference, String number) {
		return new StringBuilder().append(level).append(separator).append(summary).append(separator).append(detail).append(separator).append(reference).append(separator).append(number).toString();
	}
	
	private String composeMessageLog1(String separator, String level, String summary, String detail, String reference, String number) {
		return new StringBuilder().append(level).append(separator).append(summary).append(separator).append(detail).append(separator).append(reference).append(separator).append(number).toString();
	}
	
	private String composeMessageLog2(String separator, String level, String detail, String number, String employee, String position, String amount) {
		return new StringBuilder().append(level).append(separator).append(detail).append(separator).append(number).append(separator).append(employee).append(separator).append(position).append(separator).append(amount).toString();
	}
	
	private String composeMessageLogEarning(String separator, String level, String detail, String number, String period, String employee, String position, String amount) {
		return new StringBuilder().append(level).append(separator).append(detail).append(separator).append(number).append(separator).append(period).append(separator).append(employee).append(separator).append(position).append(separator).append(amount).toString();
	}
	
	private String composeMessageLogPayroll(String separator, String level, String detail, String number, String batch, String employee, String position, String amount, String start, String end) {
		return new StringBuilder().append(level).append(separator).append(detail).append(separator).append(number).append(separator).append(batch).append(separator).append(employee).append(separator).append(position).append(separator).append(amount).append(separator).append(start).append(separator).append(end).toString();
	}
	
	private void verifyLoggedMessagesFor964d(List<String> defaultMessages, List<String> log1Messages, List<String> log2Messages, List<String> earningMessages, List<String> inputMessages) throws Exception {
		//daf1 = VALUE_WID_21		49bf = VALUE_WID_22

		String sbSplit = ",";
		String reference = VALUE_WID_20;
		String number0 = "0";
		String number1 = "1";
		String number2 = "2";
		String number3 = "3";
		String number4 = "4";
		String number5 = "5";
		String number6 = "6";
		String number7 = "7";
		String number8 = "8";
		String number9 = "9";
		String number10 = "10";
		String severitySuccess = "info";
		String severityError = "error";
		String detail0 = "Testing a Line_Number Zero Error applicable to the whole import job and not any specific record";
		String detail5 = "Invalid ID value.  'POS_21015' is not a valid ID value for type = 'Position_ID'";
		String detail10 = "Invalid ID value.  'POS_21020' is not a valid ID value for type = 'Position_ID'";
		String detailSuccess = "No errors reported";
		String employee1 = "31001";
		String employee2 = "31002";
		String employee3 = "31003";
		String employee4 = "31004";
		String employee5 = "31005";
		String employee6 = "31006";
		String employee7 = "31007";
		String employee8 = "31008";
		String employee9 = "31009";
		String employee10 = "31010";
		String position1 = "POS_00031001";
		String position2 = "POS_00031002";
		String position3 = "POS_00031003";
		String position4 = "POS_00031004";
		String position5 = "POS_00031005";
		String position6 = "POS_00031006";
		String position7 = "POS_00031007";
		String position8 = "POS_00031008";
		String position9 = "POS_00031009";
		String position10 = "POS_00031010";
		String period = "EARN_PD_2019";
		String earnAmount1 = "31001.00";
		String earnAmount2 = "31002.00";
		String earnAmount3 = "31003.00";
		String earnAmount4 = "31004.00";
		String earnAmount5 = "31005.00";
		String earnAmount6 = "31006.00";
		String earnAmount7 = "31007.00";
		String earnAmount8 = "31008.00";
		String earnAmount9 = "31009.00";
		String earnAmount10 = "31010.00";

		String log1SummaryProperty = "Issue with Import WWS Data by Property";
		String log1SummaryAlias = "Issue with Import WWS Data by Alias";
		
		String defaultSuccess = "Import_Eligible_Earnings_Override_Request Success";
		String defaultError = "Import_Eligible_Earnings_Override_Request Error";

		if ("testTripleRequestNoDetailsLogByPropertyClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail10, reference, number10));
		} else if ("testTripleRequestNoDetailsLogByPropertyNoClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail10, reference, number10));
		} else if ("testTripleRequestNoDetailsLogByAliasClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail10, reference, number10));
		} else if ("testTripleRequestWithDetailsForceLog2AllRecords".equalsIgnoreCase(getName())) {
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail0, number0, "", "", ""));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number1, employee1, position1, earnAmount1));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number2, employee2, position2, earnAmount2));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number3, employee3, position3, earnAmount3));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number4, employee4, position4, earnAmount4));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail5, number5, employee5, position5, earnAmount5));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number6, employee6, position6, earnAmount6));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number7, employee7, position7, earnAmount7));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number8, employee8, position8, earnAmount8));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number9, employee9, position9, earnAmount9));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail10, number10, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestLog2AllRecords".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number1, period, employee1, position1, earnAmount1));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number2, period, employee2, position2, earnAmount2));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number3, period, employee3, position3, earnAmount3));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number4, period, employee4, position4, earnAmount4));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number6, period, employee6, position6, earnAmount6));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number7, period, employee7, position7, earnAmount7));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number8, period, employee8, position8, earnAmount8));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number9, period, employee9, position9, earnAmount9));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestDefaultAllRecords".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number1, period, employee1, position1, earnAmount1));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number2, period, employee2, position2, earnAmount2));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number3, period, employee3, position3, earnAmount3));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number4, period, employee4, position4, earnAmount4));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number6, period, employee6, position6, earnAmount6));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number7, period, employee7, position7, earnAmount7));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number8, period, employee8, position8, earnAmount8));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number9, period, employee9, position9, earnAmount9));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsForceDefaultAllRecords".equalsIgnoreCase(getName())) {
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail0, reference, number0));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number1));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number2));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number3));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number4));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail5, reference, number5));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number6));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number7));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number8));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number9));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail10, reference, number10));
		} else if ("testTripleRequestWithDetailsForceLog2ErrorsOnly".equalsIgnoreCase(getName())) {
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail0, number0, "", "", ""));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail5, number5, employee5, position5, earnAmount5));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail10, number10, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestLog2ErrorsOnly".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestDefaultErrorsOnly".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsForceDefaultErrorsOnly".equalsIgnoreCase(getName())) {
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail0, reference, number0));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail5, reference, number5));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail10, reference, number10));
		}
	}
	
	private void verifyLoggedMessagesFordaf1(List<String> defaultMessages, List<String> log1Messages, List<String> log2Messages, List<String> earningMessages, List<String> inputMessages) throws Exception {
		String sbSplit = ",";
		String reference = VALUE_WID_21;
		String number0 = "0";
		String number1 = "1";
		String number2 = "2";
		String number3 = "3";
		String number4 = "4";
		String number5 = "5";
		String number6 = "6";
		String number7 = "7";
		String number8 = "8";
		String number9 = "9";
		String number10 = "10";
		String severitySuccess = "info";
		String severityError = "error";
		String detail0 = "Testing a Line_Number Zero Error applicable to the whole import job and not any specific record";
		String detail5 = "Invalid ID value.  'POS_21015' is not a valid ID value for type = 'Position_ID'";
		String detail10 = "Invalid ID value.  'POS_21020' is not a valid ID value for type = 'Position_ID'";
		String detailSuccess = "No errors reported";
		String employee1 = "31001";
		String employee2 = "31002";
		String employee3 = "31003";
		String employee4 = "31004";
		String employee5 = "31005";
		String employee6 = "31006";
		String employee7 = "31007";
		String employee8 = "31008";
		String employee9 = "31009";
		String employee10 = "31010";
		String position1 = "POS_00031001";
		String position2 = "POS_00031002";
		String position3 = "POS_00031003";
		String position4 = "POS_00031004";
		String position5 = "POS_00031005";
		String position6 = "POS_00031006";
		String position7 = "POS_00031007";
		String position8 = "POS_00031008";
		String position9 = "POS_00031009";
		String position10 = "POS_00031010";
		String period = "EARN_PD_2019";
		String earnAmount1 = "31001.00";
		String earnAmount2 = "31002.00";
		String earnAmount3 = "31003.00";
		String earnAmount4 = "31004.00";
		String earnAmount5 = "31005.00";
		String earnAmount6 = "31006.00";
		String earnAmount7 = "31007.00";
		String earnAmount8 = "31008.00";
		String earnAmount9 = "31009.00";
		String earnAmount10 = "31010.00";

		String log1SummaryProperty = "Issue with Import WWS Data by Property";
		String log1SummaryAlias = "Issue with Import WWS Data by Alias";
		
		String defaultSuccess = "Import_Eligible_Earnings_Override_Request Success";
		String defaultError = "Import_Eligible_Earnings_Override_Request Error";

		if ("testTripleRequestNoDetailsLogByPropertyClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail10, reference, number10));
		} else if ("testTripleRequestNoDetailsLogByPropertyNoClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail10, reference, number10));
		} else if ("testTripleRequestNoDetailsLogByAliasClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail10, reference, number10));
		} else if ("testTripleRequestWithDetailsForceLog2AllRecords".equalsIgnoreCase(getName())) {
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail0, number0, "", "", ""));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number1, employee1, position1, earnAmount1));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number2, employee2, position2, earnAmount2));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number3, employee3, position3, earnAmount3));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number4, employee4, position4, earnAmount4));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail5, number5, employee5, position5, earnAmount5));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number6, employee6, position6, earnAmount6));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number7, employee7, position7, earnAmount7));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number8, employee8, position8, earnAmount8));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number9, employee9, position9, earnAmount9));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail10, number10, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestLog2AllRecords".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number1, period, employee1, position1, earnAmount1));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number2, period, employee2, position2, earnAmount2));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number3, period, employee3, position3, earnAmount3));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number4, period, employee4, position4, earnAmount4));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number6, period, employee6, position6, earnAmount6));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number7, period, employee7, position7, earnAmount7));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number8, period, employee8, position8, earnAmount8));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number9, period, employee9, position9, earnAmount9));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestDefaultAllRecords".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number1, period, employee1, position1, earnAmount1));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number2, period, employee2, position2, earnAmount2));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number3, period, employee3, position3, earnAmount3));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number4, period, employee4, position4, earnAmount4));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number6, period, employee6, position6, earnAmount6));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number7, period, employee7, position7, earnAmount7));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number8, period, employee8, position8, earnAmount8));
			earningMessages.add(composeMessageLogEarning(sbSplit, severitySuccess, defaultSuccess, number9, period, employee9, position9, earnAmount9));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsForceDefaultAllRecords".equalsIgnoreCase(getName())) {
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail0, reference, number0));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number1));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number2));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number3));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number4));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail5, reference, number5));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number6));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number7));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number8));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number9));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail10, reference, number10));
		} else if ("testTripleRequestWithDetailsForceLog2ErrorsOnly".equalsIgnoreCase(getName())) {
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail0, number0, "", "", ""));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail5, number5, employee5, position5, earnAmount5));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail10, number10, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestLog2ErrorsOnly".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsByRequestDefaultErrorsOnly".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail0, number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, severityError, detail10, number10, period, employee10, position10, earnAmount10));
		} else if ("testTripleRequestWithDetailsForceDefaultErrorsOnly".equalsIgnoreCase(getName())) {
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail0, reference, number0));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail5, reference, number5));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail10, reference, number10));
		}
	}
	
	private void verifyLoggedMessagesFor49bf(List<String> defaultMessages, List<String> log1Messages, List<String> log2Messages, List<String> earningMessages, List<String> inputMessages) throws Exception {
		String sbSplit = ",";
		String reference = VALUE_WID_22;
		String number0 = "0";
		String number1 = "1";
		String number2 = "2";
		String number3 = "3";
		String number4 = "4";
		String number5 = "5";
		String number6 = "6";
		String number7 = "7";
		String number8 = "8";
		String number9 = "9";
		String number10 = "10";
		String severitySuccess = "info";
		String severityError = "error";
		String detail0 = "Testing a Line_Number Zero Error applicable to the whole import job and not any specific record";
		String detail5 = "Invalid ID value.  'POS_21015' is not a valid ID value for type = 'Position_ID'";
		String detail10 = "Invalid ID value.  'POS_21020' is not a valid ID value for type = 'Position_ID'";
		String detailSuccess = "No errors reported";
		String employee1 = "30001";
		String employee2 = "30002";
		String employee3 = "30003";
		String employee4 = "30004";
		String employee5 = "30005";
		String employee6 = "30006";
		String employee7 = "30007";
		String employee8 = "30008";
		String employee9 = "30009";
		String employee10 = "30010";
		String position1 = "POS_00030001";
		String position2 = "POS_00030002";
		String position3 = "POS_00030003";
		String position4 = "POS_00030004";
		String position5 = "POS_00030005";
		String position6 = "POS_00030006";
		String position7 = "POS_00030007";
		String position8 = "POS_00030008";
		String position9 = "POS_00030009";
		String position10 = "POS_00030010";
		String batch = "batch-235a6f366da848fcab358f9c18bb49bf";
		String payAmount1 = "30001.01";
		String payAmount2 = "30002.02";
		String payAmount3 = "30003.03";
		String payAmount4 = "30004.04";
		String payAmount5 = "30005.05";
		String payAmount6 = "30006.06";
		String payAmount7 = "30007.07";
		String payAmount8 = "30008.08";
		String payAmount9 = "30009.09";
		String payAmount10 = "30010.10";
		String start = "2023-03-30";
		String end = "2023-03-31";

		String log1SummaryProperty = "Issue with Import WWS Data by Property";
		String log1SummaryAlias = "Issue with Import WWS Data by Alias";
		
		String defaultSuccess = "Import_Payroll_Input_Request Success";
		String defaultError = "Import_Payroll_Input_Request Error";

		if ("testTripleRequestNoDetailsLogByPropertyClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail10, reference, number10));
		} else if ("testTripleRequestNoDetailsLogByPropertyNoClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryProperty, detail10, reference, number10));
		} else if ("testTripleRequestNoDetailsLogByAliasClear".equalsIgnoreCase(getName())) {
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail0, reference, number0));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail5, reference, number5));
			log1Messages.add(composeMessageLog1(sbSplit, severityError, log1SummaryAlias, detail10, reference, number10));
		} else if ("testTripleRequestWithDetailsForceLog2AllRecords".equalsIgnoreCase(getName())) {
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail0, number0, "", "", ""));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number1, employee1, position1, payAmount1));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number2, employee2, position2, payAmount2));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number3, employee3, position3, payAmount3));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number4, employee4, position4, payAmount4));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail5, number5, employee5, position5, payAmount5));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number6, employee6, position6, payAmount6));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number7, employee7, position7, payAmount7));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number8, employee8, position8, payAmount8));
			log2Messages.add(composeMessageLog2(sbSplit, severitySuccess, defaultSuccess, number9, employee9, position9, payAmount9));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail10, number10, employee10, position10, payAmount10));
		} else if ("testTripleRequestWithDetailsByRequestLog2AllRecords".equalsIgnoreCase(getName())) {
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail0, number0, batch, "", "", "", "", ""));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number1, batch, employee1, position1, payAmount1, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number2, batch, employee2, position2, payAmount2, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number3, batch, employee3, position3, payAmount3, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number4, batch, employee4, position4, payAmount4, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail5, number5, batch, employee5, position5, payAmount5, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number6, batch, employee6, position6, payAmount6, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number7, batch, employee7, position7, payAmount7, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number8, batch, employee8, position8, payAmount8, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number9, batch, employee9, position9, payAmount9, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail10, number10, batch, employee10, position10, payAmount10, start, end));
		} else if ("testTripleRequestWithDetailsByRequestDefaultAllRecords".equalsIgnoreCase(getName())) {
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail0, number0, batch, "", "", "", "", ""));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number1, batch, employee1, position1, payAmount1, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number2, batch, employee2, position2, payAmount2, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number3, batch, employee3, position3, payAmount3, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number4, batch, employee4, position4, payAmount4, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail5, number5, batch, employee5, position5, payAmount5, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number6, batch, employee6, position6, payAmount6, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number7, batch, employee7, position7, payAmount7, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number8, batch, employee8, position8, payAmount8, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severitySuccess, defaultSuccess, number9, batch, employee9, position9, payAmount9, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail10, number10, batch, employee10, position10, payAmount10, start, end));
		} else if ("testTripleRequestWithDetailsForceDefaultAllRecords".equalsIgnoreCase(getName())) {
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail0, reference, number0));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number1));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number2));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number3));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number4));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail5, reference, number5));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number6));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number7));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number8));
			defaultMessages.add(composeMessageDefault(sbSplit, severitySuccess, defaultSuccess, detailSuccess, reference, number9));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail10, reference, number10));
		} else if ("testTripleRequestWithDetailsForceLog2ErrorsOnly".equalsIgnoreCase(getName())) {
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail0, number0, "", "", ""));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail5, number5, employee5, position5, payAmount5));
			log2Messages.add(composeMessageLog2(sbSplit, severityError, detail10, number10, employee10, position10, payAmount10));
		} else if ("testTripleRequestWithDetailsByRequestLog2ErrorsOnly".equalsIgnoreCase(getName())) {
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail0, number0, batch, "", "", "", "", ""));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail5, number5, batch, employee5, position5, payAmount5, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail10, number10, batch, employee10, position10, payAmount10, start, end));
		} else if ("testTripleRequestWithDetailsByRequestDefaultErrorsOnly".equalsIgnoreCase(getName())) {
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail0, number0, batch, "", "", "", "", ""));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail5, number5, batch, employee5, position5, payAmount5, start, end));
			inputMessages.add(composeMessageLogPayroll(sbSplit, severityError, detail10, number10, batch, employee10, position10, payAmount10, start, end));
		} else if ("testTripleRequestWithDetailsForceDefaultErrorsOnly".equalsIgnoreCase(getName())) {
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail0, reference, number0));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail5, reference, number5));
			defaultMessages.add(composeMessageDefault(sbSplit, severityError, defaultError, detail10, reference, number10));
		}
	}
	
	private void verifyLoggedMessagesFor0b09(List<String> defaultMessages, List<String> log1Messages, List<String> log2Messages, List<String> earningMessages, List<String> inputMessages) throws Exception {
		String sbSplit = ",";
		String number0 = "0";
		String number1 = "1";
		String number2 = "2";
		String number3 = "3";
		String number4 = "4";
		String number5 = "5";
		String number6 = "6";
		String number7 = "7";
		String number8 = "8";
		String number9 = "9";
		String number10 = "10";
		String info = "info";
		String error = "error";
		String employee1 = "31001";
		String employee2 = "31002";
		String employee3 = "31003";
		String employee4 = "31004";
		String employee5 = "31005";
		String employee6 = "31006";
		String employee7 = "31007";
		String employee8 = "31008";
		String employee9 = "31009";
		String employee10 = "31010";
		String position1 = "POS_00031001";
		String position2 = "POS_00031002";
		String position3 = "POS_00031003";
		String position4 = "POS_00031004";
		String position5 = "POS_00031005";
		String position6 = "POS_00031006";
		String position7 = "POS_00031007";
		String position8 = "POS_00031008";
		String position9 = "POS_00031009";
		String position10 = "POS_00031010";
		String period = "EARN_PD_2019";
		String earnAmount1 = "31001.00";
		String earnAmount2 = "31002.00";
		String earnAmount3 = "31003.00";
		String earnAmount4 = "31004.00";
		String earnAmount5 = "31005.00";
		String earnAmount6 = "31006.00";
		String earnAmount7 = "31007.00";
		String earnAmount8 = "31008.00";
		String earnAmount9 = "31009.00";
		String earnAmount10 = "31010.00";

		String special1 = "\"Special Character Test Quotes: \"\"\"";
		String special2 = "\"Special Character Test Quotes: \"\"\"";
		String special3 = "Special Character Test Apostrophe: '";
		String special4 = "Special Character Test Apostrophe: '";
		String special5 = "Special Character Test Ampersand: &";
		String special6 = "Special Character Test Ampersand: &";
		String special7 = "Special Character Test Less Than: <";
		String special8 = "Special Character Test Less Than: <";
		String special9 = "Special Character Test Greater Than: >";
		String special10 = "Special Character Test Greater Than: >";

		if ("testXsltOverrideSingleRequestWithDetailsByRequestLog2AllRecords".equalsIgnoreCase(getName())) {
			earningMessages.add(composeMessageLogEarning(sbSplit, error, "", number0, period, "", "", ""));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special1, number1, "", employee1, position1, earnAmount1));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special2, number2, "", employee2, position2, earnAmount2));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special3, number3, "", employee3, position3, earnAmount3));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special4, number4, "", employee4, position4, earnAmount4));
			earningMessages.add(composeMessageLogEarning(sbSplit, error, special5, number5, period, employee5, position5, earnAmount5));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special6, number6, "", employee6, position6, earnAmount6));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special7, number7, "", employee7, position7, earnAmount7));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special8, number8, "", employee8, position8, earnAmount8));
			earningMessages.add(composeMessageLogEarning(sbSplit, info, special9, number9, "", employee9, position9, earnAmount9));
			earningMessages.add(composeMessageLogEarning(sbSplit, error, special10, number10, period, employee10, position10, earnAmount10));
		}
	}
	
	private void verifyLoggedMessageNoImports() throws Exception {
		String level = "WARN";
		String message = "No Import Process File Found";
		String messageDetail = "The ImportRequests.zip file was not found; therefore, the background process WIDs are unknown and status cannot be queried.";
		String reference = VALUE_WID_1;
		String localIn = "DocumentAccessor_118";
		String errorCode = "11800";
		String recordNumber = "";
		String supportData = "ImportRequests.zip was not found on Integration Event.  See the Reference Id for the WID of that event.";
		
		assertPrimaryCloudLogEntryHTML(level, message, messageDetail, reference, localIn, errorCode, recordNumber, supportData);
	}

	private void verifyLoggedMessageEmptyFile() throws Exception {
		String level = "WARN";
		String message = "No Import Processes Found Within File";
		String messageDetail = "The ImportRequests.zip file was found; however, it did not contain any files identifying the background process WIDs.";
		String reference = VALUE_WID_1;
		String localIn = "ImportRequestsSplitter_118";
		String errorCode = "11801";
		String recordNumber = "";
		String supportData = "ImportRequests.zip was found on the Integration Event, but was empty.  See the Reference Id for the WID of that event.";
		
		assertPrimaryCloudLogEntryHTML(level, message, messageDetail, reference, localIn, errorCode, recordNumber, supportData);
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@Override
	protected String getFileForSetIntegrationEventDocuments() {
		String returnValue = super.getFileForSetIntegrationEventDocuments();

		if ("testNoFileFound".equalsIgnoreCase(getName())) {
			returnValue = MOCK_SSK118_RESPONSE_GET_EVENT_DOCUMENTS_NONE;
		} else {
			returnValue = MOCK_SSK118_RESPONSE_GET_EVENT_DOCUMENTS;
		}
		
		return returnValue;
	}
	
	@Override
	protected String getResourceTargetForSSK118() {
		return VAR_LOCAL_SSK118_RESPONSE;
	}

	@Override
	protected String getResourceFileForSSK118() {
		String returnValue = super.getResourceFileForSSK118();

		if (StringUtils.contains(getName(), "NoErrors")) {
			returnValue = MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES_NONE;
		} else {
			returnValue = MOCK_SSK118_AGGREGATED_GET_IMPORT_PROCESS_MESSAGES;
		}
		
		return returnValue;
	}
}
