package com.workday.custom.aunit.int343b.utilities.ssk161;

import com.capeclear.capeconnect.transport.BadRequestException;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.AssertBefore;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int343b.utilities.UtilitiesTestCase;
import com.workday.custom.int343b.MediationConstants;

@AssemblyTest(project="INT343b_Update_PO_Fields_from_PR_Boomerang")
public class SSKComponent161TestCase extends UtilitiesTestCase {

	public static final String PROP_PARAMETER_IN_TOKEN = "inAccessToken";
	public static final String PROP_PARAMETER_IN_GATEWAY_ENDPOINT = "inGatewayEndpoint";
	public static final String PROP_PARAMETER_IN_API_PATH = "inApiPath";
	public static final String PROP_PARAMETER_IN_HTTP_METHOD = "inHttpMethod";
	public static final String PROP_PARAMETER_IN_PAGINATED_GET = "inIsPaginatedGet";
	public static final String PROP_PARAMETER_IN_IS_BULK = "inIsBulkRequest";
	public static final String PROP_PARAMETER_IN_LIMIT = "inLimitForPaginatedGet";
	public static final String PROP_PARAMETER_IN_OFFSET = "inOffsetForPaginatedGet";
	public static final String PROP_PARAMETER_IN_RETRIEVE_ALL = "inIsRetrieveAllForPaginatedGet";
	public static final String PROP_PARAMETER_IN_DATA_LOCATION = "inDataLocation";
	public static final String PROP_PARAMETER_IN_HEADER_ACCEPT = "inHttpHeaderAccept";
	public static final String PROP_PARAMETER_IN_RETURN_AS_XML = "inReturnResultsAsXml";
	
	public static final String PROP_PARAMETER_OUT_ACCESS_TOKEN = "outAccessToken160";
	public static final String PROP_PARAMETER_OUT_TOTAL_COUNT = "outTotalRecordCountForPagination161";
	
	public static final String PROP_LOCAL_ENDPOINT = "localEndpoint161";
	public static final String PROP_LOCAL_CLIENT = "localHttpClientCache161";
	public static final String PROP_LOCAL_OFFSET = "localOffset161";
	public static final String PROP_LOCAL_ERROR_COUNTER = "localResponsePositionCounter161";
	public static final String PROP_LOCAL_ERROR_STATUS = "localStatus161";
	public static final String PROP_LOCAL_ERROR_FLAG = "localIsError161";
	public static final String PROP_LOCAL_ERROR_SUMMARY = "localSummary161";
	public static final String PROP_LOCAL_ERROR_SUPPORT = "localSupport161";

	public static final String VAR_LOCAL_RESPONSE = "responseAsXml161";
	public static final String VAR_LOCAL_CACHE = "requestCache161";
	public static final String VAR_LOCAL_REQUEST_ELEMENT = "localRequestElement161";

    public static final String VALUE_ACCESS_TOKEN = "ac09rao09svn5udbtsrh2kgdvar";
    public static final String VALUE_TENANT_ENDPOINT = "https://wcpdev-services1.wd101.myworkday.com/ccx/api";
    public static final String VALUE_TENANT_API_PATH_GET_NO_PAGE = "/staffing/v3/<tenant>/workers/6dcb8106e8b74b5aabb1fc3ab8ef2b92";
    public static final String VALUE_TENANT_API_PATH_GET_PAGINATED = "/staffing/v3/<tenant>/workers";
    public static final String VALUE_TENANT_API_PATH_POST = "/connect/v2/<tenant>/sendMessage";
    public static final String VALUE_EXTEND_ENDPOINT = "https://api.workday.com";
    public static final String VALUE_EXTEND_API_PATH_GET_NO_PAGE = "/staffing/v3/workers/6dcb8106e8b74b5aabb1fc3ab8ef2b92";
    public static final String VALUE_EXTEND_API_PATH_GET_PAGINATED = "/staffing/v3/workers";
    public static final String VALUE_EXTEND_API_PATH_POST = "/connect/v2/sendMessage";
    public static final String VALUE_HTTP_METHOD_GET = "GET";
    public static final String VALUE_HTTP_METHOD_POST = "POST";
    public static final int VALUE_PAGE_SIZE = 5;
    public static final int VALUE_TOTAL_SIZE = 20;

    public static final String VAR_MY_DATA = "myDataVariable";

    public static final String MOCK_POST_BODY = "test/ssk/ssk161/SSK161_POST_Body.json";
    public static final String MOCK_RESPONSE_POST_JSON = "test/ssk/ssk161/SSK161_POST_Response.json";
    public static final String MOCK_RESULT_POST_XML = "test/ssk/ssk161/SSK161_POST_Response.xml";

	public static final String MOCK_RESPONSE_BAD_REQUEST_EXCEPTION = "test/ssk/ssk161/SSK161_HttpResponse_BadRequestException.json";
	public static final String MOCK_RESPONSE_NONE_JSON = "test/ssk/ssk161/SSK161_GET_NoResults.json";
	public static final String MOCK_RESULT_NONE_XML = "test/ssk/ssk161/SSK161_GET_NoResults.xml";
	public static final String MOCK_RESPONSE_NONE_PAGINATED_JSON = "test/ssk/ssk161/SSK161_GET_NoResults_Paginated.json";
	public static final String MOCK_RESULT_NONE_PAGINATED_JSON = "test/ssk/ssk161/SSK161_GET_NoResults_Paginated-return.json";
	public static final String MOCK_RESULT_NONE_PAGINATED_XML = "test/ssk/ssk161/SSK161_GET_NoResults_Paginated.xml";
	public static final String MOCK_RESPONSE_SINGLE_JSON = "test/ssk/ssk161/SSK161_GET_Result.json";
	public static final String MOCK_RESULT_SINGLE_XML = "test/ssk/ssk161/SSK161_GET_Result.xml";
	public static final String MOCK_RESPONSE_ALL_JSON = "test/ssk/ssk161/SSK161_GET_AllResults.json";
	public static final String MOCK_RESPONSE_PAGE0_JSON = "test/ssk/ssk161/SSK161_GET_ResultPage-0.json";
	public static final String MOCK_RESULT_PAGE0_JSON = "test/ssk/ssk161/SSK161_GET_ResultPage-0-return.json";
	public static final String MOCK_RESULT_PAGE0_XML = "test/ssk/ssk161/SSK161_GET_ResultPage-0-return.xml";
	public static final String MOCK_RESPONSE_PAGE1_JSON = "test/ssk/ssk161/SSK161_GET_ResultPage-1.json";
	public static final String MOCK_RESPONSE_PAGE2_JSON = "test/ssk/ssk161/SSK161_GET_ResultPage-2.json";
	public static final String MOCK_RESPONSE_PAGE3_JSON = "test/ssk/ssk161/SSK161_GET_ResultPage-3.json";
	public static final String MOCK_RESULT_AGGREGATED_JSON = "test/ssk/ssk161/SSK161_GET_AllResults_Aggregated.json";
	public static final String MOCK_RESULT_AGGREGATED_XML = "test/ssk/ssk161/SSK161_GET_AllResults_Aggregated.xml";

	public static final String MOCK_BULK_REQUEST_JSON = "test/ssk/ssk161/SSK161_BULK_POST_Request.json";

	public static final String MOCK_BULK_REQUEST_JSON_0 = "test/ssk/ssk161/SSK161_BULK_POST_Request_Index0.json";
	public static final String MOCK_BULK_REQUEST_JSON_1 = "test/ssk/ssk161/SSK161_BULK_POST_Request_Index1.json";
	public static final String MOCK_BULK_REQUEST_JSON_2 = "test/ssk/ssk161/SSK161_BULK_POST_Request_Index2.json";
	public static final String MOCK_BULK_REQUEST_JSON_3 = "test/ssk/ssk161/SSK161_BULK_POST_Request_Index3.json";
	public static final String MOCK_BULK_REQUEST_JSON_4 = "test/ssk/ssk161/SSK161_BULK_POST_Request_Index4.json";

	public static final String MOCK_RESPONSE_BULK_ERRORS = "test/ssk/ssk161/SSK161_Response_BulkErrors.json";
	public static final String MOCK_RESPONSE_BULK_MIXED = "test/ssk/ssk161/SSK161_Response_BulkMixed.json";
	public static final String MOCK_RESPONSE_BULK_SUCCESS = "test/ssk/ssk161/SSK161_Response_BulkSuccess.json";
	public static final String MOCK_RESPONSE_SINGLE_ERROR_400 = "test/ssk/ssk161/SSK161_Response_SingleError400.json";
	public static final String MOCK_RESPONSE_SINGLE_ERROR_401 = "test/ssk/ssk161/SSK161_Response_SingleError401.json";
	public static final String MOCK_RESPONSE_SINGLE_ERROR_500 = "test/ssk/ssk161/SSK161_Response_SingleError500.json";

	public static final String MOCK_RESPONSE_BULK_ERRORS_0 = "test/ssk/ssk161/SSK161_Response_BulkErrors_Index0.json";
	public static final String MOCK_RESPONSE_BULK_ERRORS_1 = "test/ssk/ssk161/SSK161_Response_BulkErrors_Index1.json";
	public static final String MOCK_RESPONSE_BULK_ERRORS_2 = "test/ssk/ssk161/SSK161_Response_BulkErrors_Index2.json";
	public static final String MOCK_RESPONSE_BULK_ERRORS_3 = "test/ssk/ssk161/SSK161_Response_BulkErrors_Index3.json";
	public static final String MOCK_RESPONSE_BULK_ERRORS_4 = "test/ssk/ssk161/SSK161_Response_BulkErrors_Index4.json";
	
	public static final String MOCK_RESPONSE_BULK_MIXED_0 = "test/ssk/ssk161/SSK161_Response_BulkMixed_Index0.json";
	public static final String MOCK_RESPONSE_BULK_MIXED_1 = "test/ssk/ssk161/SSK161_Response_BulkMixed_Index1.json";
	public static final String MOCK_RESPONSE_BULK_MIXED_2 = "test/ssk/ssk161/SSK161_Response_BulkMixed_Index2.json";
	public static final String MOCK_RESPONSE_BULK_MIXED_3 = "test/ssk/ssk161/SSK161_Response_BulkMixed_Index3.json";
	public static final String MOCK_RESPONSE_BULK_MIXED_4 = "test/ssk/ssk161/SSK161_Response_BulkMixed_Index4.json";

	public static final String MOCK_FLEXLOG_CONFIG = "test/ssk/ssk161/SSK161_FlexLogConfiguration.xml";
	public static final String VALUE_LOG_PROPERTY = "property";
	public static final String VALUE_LOG_ALIAS = "alias";

	private int pageCounter;

	@Override
	protected String getFlexLogConfigurationFile() {
		if (getName().startsWith("testFlexLog")) {
			return MOCK_FLEXLOG_CONFIG;
		} else {
			return super.getFlexLogConfigurationFile();
		}
	}
	
	@Override
	protected void setUp() throws Exception {
		super.setUp();

		pageCounter = -1;
		
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, "primary");
		ctx.setProperty(PROP_PARAMETER_IN_ABORT_ON_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);
		
		ctx.setProperty(PROP_PARAMETER_OUT_ACCESS_TOKEN, VALUE_ACCESS_TOKEN);
		
		registerComponentProperty(PROP_LOCAL_ENDPOINT);
		registerComponentProperty(PROP_LOCAL_CLIENT);
		registerComponentProperty(PROP_LOCAL_OFFSET);
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetNoPageToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetNoPageToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetNoPageToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetNoPageToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetSinglePageToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetSinglePageToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetSinglePageToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetSinglePageToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveOneToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveOneToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveOneToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveOneToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveAllToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveAllToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveAllToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetMultiPageRetrieveAllToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetNoPageEmptyResultToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetNoPageEmptyResultToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetSinglePageEmptyResultToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, 20);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantGetSinglePageEmptyResultToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, 20);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromMessageToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromMessageToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromMessageToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromMessageToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromVariableToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromVariableToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromVariableToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testTenantPostFromVariableToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}
	
	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetNoPageToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetNoPageToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetNoPageToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetNoPageToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetSinglePageToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetSinglePageToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetSinglePageToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetSinglePageToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_TOTAL_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveOneToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveOneToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveOneToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveOneToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveAllToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveAllToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveAllToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetMultiPageRetrieveAllToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, VALUE_PAGE_SIZE);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetNoPageEmptyResultToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetNoPageEmptyResultToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetSinglePageEmptyResultToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, 20);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendGetSinglePageEmptyResultToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_GET_PAGINATED);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, true);
		ctx.setProperty(PROP_PARAMETER_IN_LIMIT, 20);
		ctx.setProperty(PROP_PARAMETER_IN_OFFSET, 0);
		ctx.setProperty(PROP_PARAMETER_IN_RETRIEVE_ALL, true);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromMessageToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromMessageToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromMessageToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromMessageToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromVariableToMessageAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromVariableToMessageAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromVariableToVariableAsJson() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testExtendPostFromVariableToVariableAsXml() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_EXTEND_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_MY_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, true);

		setVariable(VAR_MY_DATA, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testErrorBadRequestException() throws Throwable {
		expectHandledException();
		
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testFlexLogErrorBadRequestExceptionByProperty() throws Throwable {
		expectHandledException();
		
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG_PROPERTY);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testFlexLogErrorBadRequestExceptionByAlias() throws Throwable {
		expectHandledException();
		
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_TENANT_API_PATH_GET_NO_PAGE);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET_DATA_MESSAGES, VALUE_LOG_ALIAS);

		setMessagePart(0, MOCK_POST_BODY, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testMultiStateStatusSuccess() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_GET);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testMultiStateStatusErrors() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_IS_BULK, true);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);
		
		setMessagePart(0, MOCK_BULK_REQUEST_JSON, CONTENT_TYPE_APPLICATION_JSON);
	}

	@UnitTest(startComponent="CallRestApi")
	public void testMultiStateStatusMixed() throws Throwable {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, VALUE_TENANT_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_API_PATH, VALUE_EXTEND_API_PATH_POST);
		ctx.setProperty(PROP_PARAMETER_IN_HTTP_METHOD, VALUE_HTTP_METHOD_POST);
		ctx.setProperty(PROP_PARAMETER_IN_IS_BULK, true);
		ctx.setProperty(PROP_PARAMETER_IN_PAGINATED_GET, false);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_AS_XML, false);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);
		
		setMessagePart(0, MOCK_BULK_REQUEST_JSON, CONTENT_TYPE_APPLICATION_JSON);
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
		int expectedTotal = (getName().contains("Empty") || getName().contains("Error") || !(boolean)ctx.getProperty(PROP_PARAMETER_IN_PAGINATED_GET)) ? 0 : VALUE_TOTAL_SIZE;

		Object totalCount = ctx.getProperty(PROP_PARAMETER_OUT_TOTAL_COUNT);
		if ("testErrorDataLocationRequiredByMethod".equalsIgnoreCase(getName())) {
			assertNull(String.format(MESSAGE_UNEXPECTED_PROPERTY_PRESENT, PROP_PARAMETER_OUT_TOTAL_COUNT), totalCount);		
		} else {
			assertNotNull(String.format(MESSAGE_EXPECTED_VALUE_MISSING, PROP_PARAMETER_OUT_TOTAL_COUNT, expectedTotal), totalCount);		
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_PARAMETER_OUT_TOTAL_COUNT), expectedTotal, totalCount);
		}
		
		if ("testFlexLogErrorBadRequestExceptionByProperty".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG_PROPERTY, "error,REST API Error,400");
		} else if ("testFlexLogErrorBadRequestExceptionByAlias".equalsIgnoreCase(getName())) {
			assertFlexLogEntry(VALUE_LOG_ALIAS, "error,An error occurred calling the REST API endpoint at https://wcpdev-services1.wd101.myworkday.com/ccx/api/staffing/v3/testTenant/workers/6dcb8106e8b74b5aabb1fc3ab8ef2b92.  No additional error detail was received in the response body.,-1");
		}

		if (!isExpectedException()) {
			String expectedResult = null;
			String contentType = null;
			Comparator comparatorType = null;
			
			if (getName().contains("AsJson")) {
				contentType = CONTENT_TYPE_APPLICATION_JSON;
				comparatorType = Comparator.text;
	
				if (getName().contains("GetNoPageEmptyResult")) {
					expectedResult = MOCK_RESPONSE_NONE_JSON;
				} else if (getName().contains("GetSinglePageEmptyResult")) {
					expectedResult = MOCK_RESULT_NONE_PAGINATED_JSON;
				} else if (getName().contains("GetNoPage")) {
					expectedResult = MOCK_RESPONSE_SINGLE_JSON;
				} else if (getName().contains("GetSinglePage")) {
					expectedResult = MOCK_RESULT_AGGREGATED_JSON;
				} else if (getName().contains("GetMultiPageRetrieveOne")) {
					expectedResult = MOCK_RESULT_PAGE0_JSON;
				} else if (getName().contains("GetMultiPageRetrieveAll")) {
					expectedResult = MOCK_RESULT_AGGREGATED_JSON;
				} else if (getName().contains("Post")) {
					expectedResult = MOCK_RESPONSE_POST_JSON;
				} else {
					fail("Unable to determine test exit criteria for result evaluation.");
				}
			} else if (getName().contains("AsXml")) {
				contentType = CONTENT_TYPE_TEXT_XML;
				comparatorType = Comparator.dom;
				
				if (getName().contains("GetNoPageEmptyResult")) {
					expectedResult = MOCK_RESULT_NONE_XML;
				} else if (getName().contains("GetSinglePageEmptyResult")) {
					expectedResult = MOCK_RESULT_NONE_PAGINATED_XML;
				} else if (getName().contains("GetNoPage")) {
					expectedResult = MOCK_RESULT_SINGLE_XML;
				} else if (getName().contains("GetSinglePage")) {
					expectedResult = MOCK_RESULT_AGGREGATED_XML;
				} else if (getName().contains("GetMultiPageRetrieveOne")) {
					expectedResult = MOCK_RESULT_PAGE0_XML;
				} else if (getName().contains("GetMultiPageRetrieveAll")) {
					expectedResult = MOCK_RESULT_AGGREGATED_XML;
				} else if (getName().contains("Post")) {
					expectedResult = MOCK_RESULT_POST_XML;
				} else {
					fail("Unable to determine test exit criteria for result evaluation.");
				}
			} 
			
			if (getName().contains("ToMessage")) {
				assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, expectedResult),
						compareAgainstMessageRoot(contentType, expectedResult, contentType, comparatorType));
			} else if (getName().contains("ToVariable")) {
				assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_VARIABLE, VAR_MY_DATA),
						compareAgainstVariable(VAR_MY_DATA, contentType, expectedResult, contentType, comparatorType));
			}
		}
	}

	@AssertAfter(id="InitializeAndFinalize_161", step="InitValues")
	public void verifyApiPath() throws Exception {
		if (!getName().contains("Error")) {
			String actualValue = (String)ctx.getProperty(PROP_PARAMETER_IN_API_PATH);
			String expectedValue = null;
			
			if (getName().contains("Post")) {
				expectedValue = (getName().startsWith("testTenant")) ? "/connect/v2/testTenant/sendMessage" : "/connect/v2/sendMessage";
			} else if (getName().contains("GetNoPage")) {
				expectedValue = (getName().startsWith("testTenant")) ? "/staffing/v3/testTenant/workers/6dcb8106e8b74b5aabb1fc3ab8ef2b92" : "/staffing/v3/workers/6dcb8106e8b74b5aabb1fc3ab8ef2b92";
			} else if (getName().contains("MultiState")) {
				expectedValue = "/connect/v2/sendMessage";
			} else {
				expectedValue = (getName().startsWith("testTenant")) ? "/staffing/v3/testTenant/workers" : "/staffing/v3/workers";
			}
			
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_PARAMETER_IN_API_PATH), expectedValue, actualValue);
		}
	}
	
	@AssertAfter(id="ApiCatch_161")
	public void verifyRequestCache() throws Exception {
		switch (getName()) {
		case "testMultiStateStatusErrors":
			assertTrue(String.format(MESSAGE_VARIABLE_NOT_ADDED, VAR_LOCAL_CACHE), ctx.getVariables().keySet().contains(VAR_LOCAL_CACHE));
			assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_VARIABLE, VAR_LOCAL_CACHE),
					compareAgainstVariable(VAR_LOCAL_CACHE, CONTENT_TYPE_APPLICATION_JSON, MOCK_BULK_REQUEST_JSON, CONTENT_TYPE_APPLICATION_JSON, Comparator.text));
			break;
			
		case "testMultiStateStatusMixed":
			assertTrue(String.format(MESSAGE_VARIABLE_NOT_ADDED, VAR_LOCAL_CACHE), ctx.getVariables().keySet().contains(VAR_LOCAL_CACHE));
			assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_VARIABLE, VAR_LOCAL_CACHE),
					compareAgainstVariable(VAR_LOCAL_CACHE, CONTENT_TYPE_APPLICATION_JSON, MOCK_BULK_REQUEST_JSON, CONTENT_TYPE_APPLICATION_JSON, Comparator.text));
			break;
			
		default:
			assertFalse(String.format(MESSAGE_UNEXPECTED_VARIABLE_PRESENT, VAR_LOCAL_CACHE), ctx.getVariables().keySet().contains(VAR_LOCAL_CACHE));
		}
		
	}

	@AssertAfter(id="PrepareForLog_161")
	public void verifyMultiStatusLogPrep() throws Exception {
		int index = Integer.parseInt(ctx.getProperty(PROP_LOCAL_ERROR_COUNTER).toString());
		boolean isError = Boolean.parseBoolean(ctx.getProperty(PROP_LOCAL_ERROR_FLAG).toString());
		
		switch (getName()) {
		case "testMultiStateStatusErrors":
			switch (index) {
			case 0:
				assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_RESPONSE_BULK_ERRORS_0),
						compareAgainstMessageRoot(CONTENT_TYPE_APPLICATION_JSON, MOCK_RESPONSE_BULK_ERRORS_0, CONTENT_TYPE_APPLICATION_JSON, Comparator.text));

				assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_VARIABLE, VAR_LOCAL_REQUEST_ELEMENT),
						compareAgainstVariable(VAR_LOCAL_REQUEST_ELEMENT, CONTENT_TYPE_APPLICATION_JSON, MOCK_BULK_REQUEST_JSON_0, CONTENT_TYPE_APPLICATION_JSON, Comparator.text));

				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_LOCAL_ERROR_FLAG), true, isError);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_LOCAL_ERROR_SUMMARY), "invalid request: validation errors", ctx.getProperty(PROP_LOCAL_ERROR_SUMMARY));
				break;
				
			case 1:
				break;
				
			case 2:
				break;
				
			case 3:
				break;
				
			case 4:
				break;
				
			default:
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " response iteration (" + index + ")"));
				break;
				
			}
			break;
			
		case "testMultiStateStatusMixed":
			break;
			
		default:
			fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName()));
		}
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@AssertBefore(id="ApiCatch_161", step="SetHeaders")
	public void incrementPageCounter() throws Exception {
		pageCounter++;
	}
	
	@Override
	protected String getResourceFileForSSK161() {
		if (getName().contains("GetNoPageEmptyResult")) {
			return MOCK_RESPONSE_NONE_JSON;
		} else if (getName().contains("GetSinglePageEmptyResult")) {
			return MOCK_RESPONSE_NONE_PAGINATED_JSON;
		} else if (getName().contains("GetNoPage")) {
			return MOCK_RESPONSE_SINGLE_JSON;
		} else if (getName().contains("GetSinglePage")) {
			return MOCK_RESPONSE_ALL_JSON;
		} else if (getName().contains("GetMultiPageRetrieveOne")) {
			return MOCK_RESPONSE_PAGE0_JSON;
		} else if (getName().contains("GetMultiPageRetrieveAll")) {
			if (pageCounter == 0) {
				return MOCK_RESPONSE_PAGE0_JSON;
			} else if (pageCounter == 1) {
				return MOCK_RESPONSE_PAGE1_JSON;
			} else if (pageCounter == 2) {
				return MOCK_RESPONSE_PAGE2_JSON;
			} else if (pageCounter == 3) {
				return MOCK_RESPONSE_PAGE3_JSON;
			} else {
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName()));
				return super.getResourceFileForSSK161();
			}
		} else if (getName().equalsIgnoreCase("testMultiStateStatusSuccess")) {
			ctx.setProperty(MediationConstants.STUDIO_PROPERTY_HTTP_RESPONSE_CODE, 207);
			return MOCK_RESPONSE_BULK_SUCCESS;
		} else if (getName().equalsIgnoreCase("testMultiStateStatusErrors")) {
			ctx.setProperty(MediationConstants.STUDIO_PROPERTY_HTTP_RESPONSE_CODE, 207);
			return MOCK_RESPONSE_BULK_ERRORS;
		} else if (getName().equalsIgnoreCase("testMultiStateStatusMixed")) {
			ctx.setProperty(MediationConstants.STUDIO_PROPERTY_HTTP_RESPONSE_CODE, 207);
			return MOCK_RESPONSE_BULK_MIXED;
		} else if (getName().contains("Post")) {
			return MOCK_RESPONSE_POST_JSON;
		} else if (getName().contains("BadRequestException")) {
			return MOCK_EMPTY_CONTENT;
		} else {
			return super.getResourceFileForSSK161();
		}
	}

	@Override
	protected boolean isNullContentForSSK161() {
		if (getName().contains("BadRequestException")) {
			return true;
		} else {
			return super.isNullContentForSSK161();
		}
	}

	@Override
	protected Throwable getExceptionForSSK161() {
		if (getName().contains("BadRequestException")) {
			ctx.setProperty(MediationConstants.STUDIO_PROPERTY_HTTP_RESPONSE_CODE, 400);
			return new BadRequestException("{\"error\": \"invalid_grant\"}", "400");
		} else {
			return super.getExceptionForSSK161();
		}
	}
}
