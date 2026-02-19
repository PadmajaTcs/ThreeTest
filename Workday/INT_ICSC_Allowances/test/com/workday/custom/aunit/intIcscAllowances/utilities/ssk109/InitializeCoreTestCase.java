package com.workday.custom.aunit.intIcscAllowances.utilities.ssk109;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.intIcscAllowances.CommonTestCase;
import com.workday.custom.intIcscAllowances.MediationConstants;
import com.workday.custom.intIcscAllowances.ssk144.StringDeduplicator;

import wd.esb.mc.shaded.org.apache.commons.lang.StringUtils;

@AssemblyTest(project="INT_ICSC_Allowances")
public class InitializeCoreTestCase extends CommonTestCase {

	public static final String MOCK_XML_LP_COMPLETE = "test/ssk/ssk109/SSK109_SOAP_LP_Complete.xml";
	public static final String MOCK_XML_LP_LISTENER = "test/ssk/ssk109/SSK109_SOAP_LP_ListenerService.xml";

	public static final String MOCK_XML_LP_DEBUG = "test/ssk/ssk109/SSK109_SOAP_LP_NoDebug.xml";
	public static final String MOCK_XML_LP_VALIDATION = "test/ssk/ssk109/SSK109_SOAP_LP_NoValidation.xml";
	public static final String MOCK_XML_LP_DEBUG_WID = "test/ssk/ssk109/SSK109_SOAP_LP_NoDebugWID.xml";
	public static final String MOCK_XML_LP_LOG_CHAIN_WID = "test/ssk/ssk109/SSK109_SOAP_LP_NoLogChainWID.xml";

	public static final String MOCK_XML_INTSYS_PRIMARYLOG_AGG_SET = "test/ssk/ssk109/SSK109_SOAP_Attr_PrimaryLogAggregation.xml";
	public static final String MOCK_XML_INTSYS_SECONDARYLOG_AGG_SET = "test/ssk/ssk109/SSK109_SOAP_Attr_SecondaryLogAggregation.xml";
	
	public static final String MOCK_XML_INTSYS_GENERAL_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoGeneralService.xml";
	public static final String MOCK_XML_INTSYS_PRIMARY_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrimaryLogService.xml";
	public static final String MOCK_XML_INTSYS_SECONDARY_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoSecondaryLogService.xml";
	public static final String MOCK_XML_INTSYS_LOGAGG_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggService.xml";
	public static final String MOCK_XML_INTSYS_FUNCTIONAL_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoFunctionalService.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_BASIC_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_Complete_QueueBasic.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_OAUTH_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_Complete_QueueOAuth.xml";
	public static final String MOCK_XML_INTSYS_SERVICE_CONFLICT_QUEUES = "test/ssk/ssk109/SSK109_SOAP_Attr_Conflict-mutex-services_MQOAuth_MQBasic.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueServices.xml";
	public static final String MOCK_XML_INTSYS_COMPLETE_EXTEND = "test/ssk/ssk109/SSK109_SOAP_Attr_Complete_WorkdayExtend.xml";
	public static final String MOCK_XML_INTSYS_COMPLETE_REST = "test/ssk/ssk109/SSK109_SOAP_Attr_Complete_WorkdayREST.xml";
	public static final String MOCK_XML_INTSYS_SERVICE_CONFLICT_EXTEND_REST = "test/ssk/ssk109/SSK109_SOAP_Attr_Conflict-mutex-services_Extend_REST.xml";
	public static final String MOCK_XML_INTSYS_SERVICE_NO_REST = "test/ssk/ssk109/SSK109_SOAP_Attr_NoRESTServices.xml";
	public static final String MOCK_XML_INTSYS_PRISM_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrismService.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveService.xml";
	public static final String MOCK_XML_INTSYS_LISTENER_SERVICE = "test/ssk/ssk109/SSK109_SOAP_Attr_ListenerService.xml";

	public static final String MOCK_XML_INTSYS_GENERAL_FLEXLOG = "test/ssk/ssk109/SSK109_SOAP_Attr_NoGeneralFlexlog.xml";
	public static final String MOCK_XML_INTSYS_GENERAL_RETENTION = "test/ssk/ssk109/SSK109_SOAP_Attr_NoGeneralRetention.xml";

	public static final String MOCK_XML_INTSYS_PRIMARY_FILENAME = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrimaryLogFilename.xml";
	public static final String MOCK_XML_INTSYS_PRIMARY_FORMAT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrimaryLogFormat.xml";
	public static final String MOCK_XML_INTSYS_PRIMARY_MAX_SIZE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrimaryLogMaxSize.xml";
	public static final String MOCK_XML_INTSYS_PRIMARY_RETENTION = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrimaryLogRetention.xml";

	public static final String MOCK_XML_INTSYS_SECONDARY_EVENT_STATUS = "test/ssk/ssk109/SSK109_SOAP_Attr_NoSecondaryEventStatus.xml";
	public static final String MOCK_XML_INTSYS_SECONDARY_FILENAME = "test/ssk/ssk109/SSK109_SOAP_Attr_NoSecondaryLogFilename.xml";
	public static final String MOCK_XML_INTSYS_SECONDARY_FORMAT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoSecondaryLogFormat.xml";
	public static final String MOCK_XML_INTSYS_SECONDARY_MAX_SIZE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoSecondaryLogMaxSize.xml";
	public static final String MOCK_XML_INTSYS_SECONDARY_RETENTION = "test/ssk/ssk109/SSK109_SOAP_Attr_NoSecondaryLogRetention.xml";

	public static final String MOCK_XML_INTSYS_LOGAGG_FILENAME = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggFilename.xml";
	public static final String MOCK_XML_INTSYS_LOGAGG_NO_LOGS_WARNING = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggNoLogsWarning.xml";
	public static final String MOCK_XML_INTSYS_LOGAGG_PRIMARY_TAB = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggPrimaryTab.xml";
	public static final String MOCK_XML_INTSYS_LOGAGG_PRIMARY_TAGS = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggPrimaryTags.xml";
	public static final String MOCK_XML_INTSYS_LOGAGG_SECONDARY_TAB = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggSecondaryTab.xml";
	public static final String MOCK_XML_INTSYS_LOGAGG_SECONDARY_TAGS = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggSecondaryTags.xml";
	public static final String MOCK_XML_INTSYS_LOGAGG_SYSTEM = "test/ssk/ssk109/SSK109_SOAP_Attr_NoLogAggSystem.xml";

	public static final String MOCK_XML_INTSYS_FUNCTIONAL_DELIVERY_TAG = "test/ssk/ssk109/SSK109_SOAP_Attr_NoFunctionalDeliveryTag.xml";
	public static final String MOCK_XML_INTSYS_FUNCTIONAL_OUTPUT_FILENAME = "test/ssk/ssk109/SSK109_SOAP_Attr_NoFunctionalOutputFilename.xml";
	public static final String MOCK_XML_INTSYS_FUNCTIONAL_RETRIEVAL_TAG = "test/ssk/ssk109/SSK109_SOAP_Attr_NoFunctionalRetrievalTag.xml";
	public static final String MOCK_XML_INTSYS_FUNCTIONAL_RETRIEVAL_TYPE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoFunctionalRetrievalType.xml";

	public static final String MOCK_XML_INTSYS_QUEUE_BASIC_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueBasicEndpoint.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_BASIC_NAME = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueBasicName.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_BASIC_PASSWORD = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueBasicPassword.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_BASIC_USERNAME = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueBasicUsername.xml";

	public static final String MOCK_XML_INTSYS_QUEUE_OAUTH_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueOAuthApiEndpoint.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_OAUTH_TOKEN_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueOAuthTokenEndpoint.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_OAUTH_CLIENT_ID = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueOAuthClientID.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_OAUTH_CLIENT_SECRET = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueOAuthClientSecret.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_OAUTH_REFRESH_TOKEN = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueOAuthRefreshToken.xml";
	public static final String MOCK_XML_INTSYS_QUEUE_OAUTH_TENANT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoQueueOAuthTenant.xml";

	public static final String MOCK_XML_INTSYS_EXTEND_SANDBOX = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayExtendSandbox.xml";
	public static final String MOCK_XML_INTSYS_EXTEND_CLIENT_ID = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayExtendClientID.xml";
	public static final String MOCK_XML_INTSYS_EXTEND_CLIENT_SECRET = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayExtendClientSecret.xml";
	public static final String MOCK_XML_INTSYS_EXTEND_API_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayExtendGatewayEndpoint.xml";
	public static final String MOCK_XML_INTSYS_EXTEND_REFRESH_TOKEN = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayExtendRefreshToken.xml";
	public static final String MOCK_XML_INTSYS_EXTEND_TENANT_ALIAS = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayExtendTenantAlias.xml";
	public static final String MOCK_XML_INTSYS_EXTEND_TOKEN_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayExtendTokenEndpoint.xml";
	public static final String MOCK_XML_INTSYS_EXTEND_SANDBOX_VALIDATION = "test/ssk/ssk109/SSK109_SOAP_Attr_WorkdayExtendSandboxValidationError.xml";

	public static final String MOCK_XML_INTSYS_REST_API_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayRESTApiEndpoint.xml";
	public static final String MOCK_XML_INTSYS_REST_CLIENT_ID = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayRESTClientID.xml";
	public static final String MOCK_XML_INTSYS_REST_CLIENT_SECRET = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayRESTClientSecret.xml";
	public static final String MOCK_XML_INTSYS_REST_REFRESH_TOKEN = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayRESTRefreshToken.xml";
	public static final String MOCK_XML_INTSYS_REST_TOKEN_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoWorkdayRESTTokenEndpoint.xml";

	public static final String MOCK_XML_INTSYS_PRISM_API_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrismApiEndpoint.xml";
	public static final String MOCK_XML_INTSYS_PRISM_CLIENT_ID = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrismClientID.xml";
	public static final String MOCK_XML_INTSYS_PRISM_CLIENT_SECRET = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrismClientSecret.xml";
	public static final String MOCK_XML_INTSYS_PRISM_REFRESH_TOKEN = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrismRefreshToken.xml";
	public static final String MOCK_XML_INTSYS_PRISM_TOKEN_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoPrismTokenEndpoint.xml";

	public static final String MOCK_XML_INTSYS_ADAPTIVE_USER_SYNC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveUserSync.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_API_ENDPOINT = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveApiEndpoint.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_INSTANCE_CODE = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveInstanceCode.xml";

	public static final String MOCK_XML_INTSYS_ADAPTIVE_CLIENT_ID_OAUTH = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveClientIDOAuth.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_CLIENT_SECRET_OAUTH = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveClientSecretOAuth.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_PLANNING_ENDPOINT_OAUTH = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptivePlanningEndpointOAuth.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_REFRESH_TOKEN_OAUTH = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveRefreshTokenOAuth.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_TOKEN_ENDPOINT_OAUTH = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveTokenEndpointOAuth.xml";

	public static final String MOCK_XML_INTSYS_ADAPTIVE_USERNAME_OAUTH = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveUsernameOAuth.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_PASSWORD_OAUTH = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptivePasswordOAuth.xml";

	public static final String MOCK_XML_INTSYS_ADAPTIVE_CLIENT_ID_BASIC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveClientIDBasic.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_CLIENT_SECRET_BASIC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveClientSecretBasic.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_PLANNING_ENDPOINT_BASIC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptivePlanningEndpointBasic.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_REFRESH_TOKEN_BASIC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveRefreshTokenBasic.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_TOKEN_ENDPOINT_BASIC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveTokenEndpointBasic.xml";

	public static final String MOCK_XML_INTSYS_ADAPTIVE_USERNAME_BASIC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptiveUsernameBasic.xml";
	public static final String MOCK_XML_INTSYS_ADAPTIVE_PASSWORD_BASIC = "test/ssk/ssk109/SSK109_SOAP_Attr_NoAdaptivePasswordBasic.xml";

	protected String errorMessage = null;
	protected String errorDetails = null;

	@Override
 	protected void setupIntegrationSystem() throws Exception {
		String intSysResponseResourcePath;
		
		switch (getName()) {
			case "testNoGeneralService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_GENERAL_SERVICE;
				break;
	
			case "testNoPrimaryLogService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRIMARY_SERVICE;
				break;
	
			case "testNoSecondaryLogService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SECONDARY_SERVICE;
				break;
	
			case "testNoLogAggService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_SERVICE;
				break;
	
			case "testNoFunctionalService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_FUNCTIONAL_SERVICE;
				break;
	
			case "testNoQueueService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_SERVICE;
				break;
	
			case "testWorkdayExtend" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_COMPLETE_EXTEND;
				break;
	
			case "testWorkdayREST" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_COMPLETE_REST;
				break;
	
			case "testConflictQueue" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SERVICE_CONFLICT_QUEUES;
				break;
	
			case "testConflictREST" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SERVICE_CONFLICT_EXTEND_REST;
				break;
	
			case "testNoServicesREST" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SERVICE_NO_REST;
				break;
	
			case "testNoPrismService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRISM_SERVICE;
				break;
	
			case "testNoAdaptiveService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_SERVICE;
				break;
	
			case "testNoGeneralFlexlog" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_GENERAL_FLEXLOG;
				break;
	
			case "testNoGeneralRetention" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_GENERAL_RETENTION;
				break;
	
			case "testNoPrimaryLogFilename" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRIMARY_FILENAME;
				break;
	
			case "testNoPrimaryLogFormat" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRIMARY_FORMAT;
				break;
	
			case "testNoPrimaryLogMaxSize" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRIMARY_MAX_SIZE;
				break;
	
			case "testNoPrimaryLogRetention" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRIMARY_RETENTION;
				break;
	
			case "testNoSecondaryEventStatus" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SECONDARY_EVENT_STATUS;
				break;
	
			case "testNoSecondaryLogFilename" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SECONDARY_FILENAME;
				break;
	
			case "testNoSecondaryLogFormat" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SECONDARY_FORMAT;
				break;
	
			case "testNoSecondaryLogMaxSize" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SECONDARY_MAX_SIZE;
				break;
	
			case "testNoSecondaryLogRetention" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_SECONDARY_RETENTION;
				break;
	
			case "testNoLogAggFilename" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_FILENAME;
				break;
	
			case "testNoLogAggNoLogsWarning" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_NO_LOGS_WARNING;
				break;
	
			case "testNoLogAggPrimaryTab" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_PRIMARY_TAB;
				break;
	
			case "testNoLogAggPrimaryTags" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_PRIMARY_TAGS;
				break;
	
			case "testNoLogAggSecondaryTab" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_SECONDARY_TAB;
				break;
	
			case "testNoLogAggSecondaryTags" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_SECONDARY_TAGS;
				break;
	
			case "testNoLogAggSystem" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LOGAGG_SYSTEM;
				break;
	
			case "testNoFunctionalDeliveryTag" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_FUNCTIONAL_DELIVERY_TAG;
				break;
	
			case "testNoFunctionalOutputFilename" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_FUNCTIONAL_OUTPUT_FILENAME;
				break;
	
			case "testNoFunctionalRetrievalTag" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_FUNCTIONAL_RETRIEVAL_TAG;
				break;
	
			case "testNoFunctionalRetrievalType" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_FUNCTIONAL_RETRIEVAL_TYPE;
				break;
	
			case "testNoQueueBasicEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_BASIC_ENDPOINT;
				break;
	
			case "testNoQueueBasicName" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_BASIC_NAME;
				break;
	
			case "testNoQueueBasicPassword" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_BASIC_PASSWORD;
				break;
	
			case "testNoQueueBasicUsername" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_BASIC_USERNAME;
				break;

			case "testNoQueueOAuthApiEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_OAUTH_ENDPOINT;
				break;
	
			case "testNoQueueOAuthTokenEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_OAUTH_TOKEN_ENDPOINT;
				break;
	
			case "testNoQueueOAuthClientID" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_OAUTH_CLIENT_ID;
				break;
	
			case "testNoQueueOAuthClientSecret" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_OAUTH_CLIENT_SECRET;
				break;
	
			case "testNoQueueOAuthRefreshToken" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_OAUTH_REFRESH_TOKEN;
				break;
	
			case "testNoQueueOAuthTenant" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_QUEUE_OAUTH_TENANT;
				break;
	
			case "testNoWorkdayExtendSandbox" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_SANDBOX;
				break;
				
			case "testNoWorkdayExtendClientID" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_CLIENT_ID;
				break;
	
			case "testNoWorkdayExtendClientSecret" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_CLIENT_SECRET;
				break;
	
			case "testNoWorkdayExtendGatewayEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_API_ENDPOINT;
				break;
	
			case "testNoWorkdayExtendRefreshToken" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_REFRESH_TOKEN;
				break;
	
			case "testNoWorkdayExtendTenantAlias" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_TENANT_ALIAS;
				break;
	
			case "testNoWorkdayExtendTokenEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_TOKEN_ENDPOINT;
				break;
				
			case "testWorkdayExtendSandboxValidationError":
				intSysResponseResourcePath = MOCK_XML_INTSYS_EXTEND_SANDBOX_VALIDATION;
				break;
	
			case "testNoWorkdayRESTApiEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_REST_API_ENDPOINT;
				break;
	
			case "testNoWorkdayRESTClientID" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_REST_CLIENT_ID;
				break;
	
			case "testNoWorkdayRESTClientSecret" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_REST_CLIENT_SECRET;
				break;
	
			case "testNoWorkdayRESTRefreshToken" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_REST_REFRESH_TOKEN;
				break;
	
			case "testNoWorkdayRESTTokenEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_REST_TOKEN_ENDPOINT;
				break;
	
			case "testNoPrismApiEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRISM_API_ENDPOINT;
				break;
	
			case "testNoPrismClientID" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRISM_CLIENT_ID;
				break;
	
			case "testNoPrismClientSecret" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRISM_CLIENT_SECRET;
				break;
	
			case "testNoPrismRefreshToken" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRISM_REFRESH_TOKEN;
				break;
	
			case "testNoPrismTokenEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_PRISM_TOKEN_ENDPOINT;
				break;
				
			case "testNoAdaptiveUserSync" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_USER_SYNC;
				break;
	
			case "testNoAdaptiveApiEndpoint" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_API_ENDPOINT;
				break;
	
			case "testNoAdaptiveInstanceCode" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_INSTANCE_CODE;
				break;
	
			case "testNoAdaptiveClientIDOAuth" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_CLIENT_ID_OAUTH;
				break;
	
			case "testNoAdaptiveClientSecretOAuth" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_CLIENT_SECRET_OAUTH;
				break;
	
			case "testNoAdaptiveRefreshTokenOAuth" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_REFRESH_TOKEN_OAUTH;
				break;
	
			case "testNoAdaptiveTokenEndpointOAuth" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_TOKEN_ENDPOINT_OAUTH;
				break;
	
			case "testNoAdaptivePlanningEndpointOAuth" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_PLANNING_ENDPOINT_OAUTH;
				break;
	
			case "testNoAdaptiveUsernameOAuth" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_USERNAME_OAUTH;
				break;

			case "testNoAdaptivePasswordOAuth" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_PASSWORD_OAUTH;
				break;
				
			case "testNoAdaptiveClientIDBasic" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_CLIENT_ID_BASIC;
				break;
	
			case "testNoAdaptiveClientSecretBasic" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_CLIENT_SECRET_BASIC;
				break;
	
			case "testNoAdaptiveRefreshTokenBasic" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_REFRESH_TOKEN_BASIC;
				break;
	
			case "testNoAdaptiveTokenEndpointBasic" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_TOKEN_ENDPOINT_BASIC;
				break;
	
			case "testNoAdaptivePlanningEndpointBasic" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_PLANNING_ENDPOINT_BASIC;
				break;
	
			case "testNoAdaptiveUsernameBasic" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_USERNAME_BASIC;
				break;

			case "testNoAdaptivePasswordBasic" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_ADAPTIVE_PASSWORD_BASIC;
				break;
				
			case "testListenerService" :
				intSysResponseResourcePath = MOCK_XML_INTSYS_LISTENER_SERVICE;
				break;
	
			default :
				intSysResponseResourcePath = MOCK_XML_INTSYS_COMPLETE_REST;
				break;
		}
		
		setIntegrationSystem(intSysResponseResourcePath);
	}

	@Override
	protected void setupIntegrationLaunchEvent() throws Exception {
		String launchEventResourcePath;
		
		switch (getName()) {
			case "testNoDebug" :
				launchEventResourcePath = MOCK_XML_LP_DEBUG;
				break;
				
			case "testNoValidation" :
				launchEventResourcePath = MOCK_XML_LP_VALIDATION;
				break;
				
			case "testNoDebugWID" :
				launchEventResourcePath = MOCK_XML_LP_DEBUG_WID;
				break;
				
			case "testNoLogChainWID" :
				launchEventResourcePath = MOCK_XML_LP_LOG_CHAIN_WID;
				break;
				
			case "testListenerService" :
				launchEventResourcePath = MOCK_XML_LP_LISTENER;
				break;
				
			default :
				launchEventResourcePath = MOCK_XML_LP_COMPLETE;
				break;
		}
		
		setIntegrationLaunchEvent(launchEventResourcePath);
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="Initialize_109")
	public void testNoGeneralService() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrimaryLogService() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to complete configuration of the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] Integration Service.";
		errorDetails = "The ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] Integration Service is required but appears to have been removed.  Please restore this service, as well as the attributes it contained, on the Workday-In component.  The service is a core part of the SSK Framework and required for correct behavior.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoSecondaryLogService() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggService() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoFunctionalService() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueService() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testWorkdayExtend() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testWorkdayREST() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testConflictQueue() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to complete configuration of the SSK Integration Services.";
		errorDetails = "Both of the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] and ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] services are defined.  Workday Message Queue API functions in SSK only use one of these services - the other should be deleted from the Workday-In.  If you are not using Workday Message Queue API services at all, please delete both services.  If the Messasge Queue will be authenticated using Basic Auth, then keep the [" + MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC + "] service.  Otherwise, if using OAuth, then keep the [" + MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH + "] service.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testConflictREST() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to complete configuration of the SSK Integration Services.";
		errorDetails = "Both of the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] and ["+ MediationConstants.SERVICE_WORKDAY_REST +"] services are defined.  Workday REST functions in SSK only use one of these services - the other should be deleted from the Workday-In.  If you are not using Workday REST services at all, please delete both services.  If this integration is a part of a Workday Extend App, then keep the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service.  Otherwise, if not using Workday Extend, then keep the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoServicesREST() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrismService() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveService() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoGeneralFlexlog() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoGeneralRetention() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrimaryLogFilename() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FILENAME +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_FILENAME +"] Integration Attribute on the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FILENAME +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrimaryLogFormat() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FORMAT +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_FORMAT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FORMAT +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrimaryLogMaxSize() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_MAX_SIZE +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_MAX_SIZE +"] Integration Attribute on the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_MAX_SIZE +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrimaryLogRetention() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_RETENTION +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_RETENTION +"] Integration Attribute on the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_PRIMARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRIMARY_LOG_RETENTION +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoSecondaryEventStatus() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoSecondaryLogFilename() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FILENAME +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_FILENAME +"] Integration Attribute on the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FILENAME +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoSecondaryLogFormat() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FORMAT +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_FORMAT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FORMAT +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoSecondaryLogMaxSize() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_MAX_SIZE +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_MAX_SIZE +"] Integration Attribute on the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_MAX_SIZE +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoSecondaryLogRetention() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_RETENTION +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_LOG_RETENTION +"] Integration Attribute on the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_SECONDARY_LOG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_SECONDARY_LOG_RETENTION +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggFilename() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggNoLogsWarning() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggPrimaryTab() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggPrimaryTags() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggSecondaryTab() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggSecondaryTags() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogAggSystem() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_LOGAGG_SYSTEM +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_AGGREGATION_SYSTEM +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_LOGAGG +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_LOGAGG +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_LOGAGG_SYSTEM +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoFunctionalDeliveryTag() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoFunctionalOutputFilename() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoFunctionalRetrievalTag() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoFunctionalRetrievalType() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueBasicEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_QUEUE_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueBasicName() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_NAME +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_QUEUE_NAME +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_NAME +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueBasicPassword() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_PASSWORD +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_QUEUE_PASSWORD +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_PASSWORD +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueBasicUsername() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_USERNAME +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_QUEUE_USERNAME +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_USERNAME +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueOAuthApiEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_QUEUE_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueOAuthClientID() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_CLIENT_ID +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_CLIENT_ID +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueOAuthClientSecret() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_CLIENT_SECRET +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_CLIENT_SECRET +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueOAuthRefreshToken() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_REFRESH_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_REFRESH_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueOAuthTokenEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoQueueOAuthTenant() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayExtendSandbox() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_IS_SANDBOX +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_SANDBOX +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_IS_SANDBOX +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayExtendClientID() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_ID +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_ID +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayExtendClientSecret() throws Exception {
		expectHandledException();

      	errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_SECRET +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_SECRET +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayExtendGatewayEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_GATEWAY_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayExtendRefreshToken() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayExtendTenantAlias() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_TENANT_ALIAS +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_TENANT_ALIAS +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_TENANT_ALIAS +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayExtendTokenEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_TOKEN +"] context property.";
	}
	
	@UnitTest(startComponent="Initialize_109")
	public void testWorkdayExtendSandboxValidationError() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_TENANT_ALIAS+"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_TENANT_ALIAS+"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_EXTEND +"] service failed validation.  Reason: [The "+ MediationConstants.ATTRIBUTE_EXTEND_REST_TENANT_ALIAS +" value must be suffixed with \"-sb\" to differentiate Sandbox from Production tenant aliases when the "+ MediationConstants.ATTRIBUTE_EXTEND_REST_SANDBOX +" Integration Attribute is set to true for the environment.]";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayRESTApiEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_API_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayRESTClientID() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_ID +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_ID +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayRESTClientSecret() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_SECRET +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_CLIENT_SECRET +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayRESTRefreshToken() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_REFRESH_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_REFRESH_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoWorkdayRESTTokenEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_REST +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_REST_ENDPOINT_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrismApiEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRISM_ENDPOINT_API +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_API_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRISM_ENDPOINT_API +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrismClientID() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRISM_CLIENT_ID +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRISM_CLIENT_ID +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrismClientSecret() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRISM_CLIENT_SECRET +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRISM_CLIENT_SECRET +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrismRefreshToken() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRISM_REFRESH_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRISM_REFRESH_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoPrismTokenEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_PRISM_ENDPOINT_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_WORKDAY_PRISM +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_PRISM_ENDPOINT_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveUserSync() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_USER_SYNC +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_USER_SYNC +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_USER_SYNC +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveApiEndpoint() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_ENDPOINT_API +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_API_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_ENDPOINT_API +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveInstanceCode() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_INSTANCE_CODE +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_INSTANCE_CODE +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_INSTANCE_CODE +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveClientIDOAuth() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_ID +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_ID +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveClientSecretOAuth() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_SECRET +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_SECRET +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveRefreshTokenOAuth() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_REFRESH_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_REFRESH_TOKEN +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_REFRESH_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveTokenEndpointOAuth() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_ENDPOINT_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_CLIENT_TOKEN_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_ENDPOINT_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptivePlanningEndpointOAuth() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_ADAPTIVE_ENDPOINT_TOKEN +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_ADAPTIVE_TOKEN_ENDPOINT +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_ADAPTIVE_ENDPOINT_TOKEN +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveUsernameOAuth() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptivePasswordOAuth() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveClientIDBasic() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveClientSecretBasic() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveRefreshTokenBasic() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveTokenEndpointBasic() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptivePlanningEndpointBasic() throws Exception {}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptiveUsernameBasic() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_USERNAME +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_USERNAME +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_USERNAME +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoAdaptivePasswordBasic() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_PASSWORD +"] context property.";
		errorDetails = "The ["+ MediationConstants.ATTRIBUTE_ADAPTIVE_PASSWORD +"] Integration Attribute on the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the ["+ MediationConstants.SERVICE_ADAPTIVE +"] service is in use to initialize the ["+ MediationConstants.PROPERTY_SSK_ADAPTIVE_PASSWORD +"] context property.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoDebug() throws Exception {
		expectHandledException();

		errorMessage = "Custom step id=InitializeCoreSSK, ref=SSK109InitializeCore - Error while invoking bean, reason: Unable to configure the ["+ MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE +"] context property.";
		errorDetails = "The ["+ MediationConstants.LAUNCH_PARAMETER_DEBUG_MODE +"] Launch Parameter is required but appears to have been removed.  Please restore this launch parameter on the Workday-In.  The launch parameter is a core part of the SSK Framework and required to initialize the ["+ MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE +"] context property for correct behavior.";
	}

	@UnitTest(startComponent="Initialize_109")
	public void testNoValidation() throws Exception { }

	@UnitTest(startComponent="Initialize_109")
	public void testNoDebugWID() throws Exception { }

	@UnitTest(startComponent="Initialize_109")
	public void testNoLogChainWID() throws Exception { }

	@UnitTest(startComponent="Initialize_109")
	public void testListenerService() throws Exception {
		ctx.setProperty(MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE, false);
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
		if (testsExpectingHandledExceptions.contains(getName())) {
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, "count of calls to PIM_InitializationFailed_109"), 1, mockTracker.getCallCount("PIM_InitializationFailed_109"));
			
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, "error message"), errorMessage, ctx.getException().getMessage());
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, "error details"), errorDetails, ctx.getErrorMessage());
		} else {
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, "count of calls to PIM_InitializationFailed_109"), 0, mockTracker.getCallCount("PIM_InitializationFailed_109"));

			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_GLOBAL_SSK_VERSION), ctx.getProperty(PROP_GLOBAL_SSK_VERSION));
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SSK_VERSION), VALUE_SSK_VERSION, (String)ctx.getProperty(PROP_GLOBAL_SSK_VERSION));

			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_GLOBAL_STRING_DEDUPE), ctx.getProperty(PROP_GLOBAL_STRING_DEDUPE));
			assertEquals(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_STRING_DEDUPE), StringDeduplicator.class, ctx.getProperty(PROP_GLOBAL_STRING_DEDUPE).getClass());

			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_GLOBAL_STATIC_ANALYSIS_EXEMPTIONS), ctx.getProperty(PROP_GLOBAL_STATIC_ANALYSIS_EXEMPTIONS));
			assertEquals(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_STATIC_ANALYSIS_EXEMPTIONS), ArrayList.class, ctx.getProperty(PROP_GLOBAL_STATIC_ANALYSIS_EXEMPTIONS).getClass());

			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_GLOBAL_DEBUG_TARGET_TYPE), ctx.getProperty(PROP_GLOBAL_DEBUG_TARGET_TYPE));
			assertEquals(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_DEBUG_TARGET_TYPE), HashSet.class, ctx.getProperty(PROP_GLOBAL_DEBUG_TARGET_TYPE).getClass());

			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_GLOBAL_DEBUG_TARGET_NAME), ctx.getProperty(PROP_GLOBAL_DEBUG_TARGET_NAME));
			assertEquals(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_DEBUG_TARGET_NAME), HashSet.class, ctx.getProperty(PROP_GLOBAL_DEBUG_TARGET_NAME).getClass());

			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_GLOBAL_DEBUG_ARCHIVE_FILENAME), ctx.getProperty(PROP_GLOBAL_DEBUG_ARCHIVE_FILENAME));
			assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_DEBUG_ARCHIVE_FILENAME), StringUtils.startsWith((String)ctx.getProperty(PROP_GLOBAL_DEBUG_ARCHIVE_FILENAME), VALUE_PARAMETER_DEBUG_ARCHIVE_FILENAME));
			
			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_FILENAME), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_FILENAME) instanceof String);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_FILENAME), VALUE_PRIMARYLOG_FILE, (String)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_FILENAME));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_EXPIRES), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_EXPIRES) instanceof String);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_EXPIRES), VALUE_LOG_EXPIRATION, (String)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_EXPIRES));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_FILE_FORMAT), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_FILE_FORMAT) instanceof String);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_FILE_FORMAT), "testPrimaryLogAggregationTag".equalsIgnoreCase(getName()) ? VALUE_LOGFILE_FORMAT_CSV : VALUE_LOGFILE_FORMAT_HTML, (String)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_FILE_FORMAT));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_MAX_COUNT_PER_FILE), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_MAX_COUNT_PER_FILE) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_MAX_COUNT_PER_FILE), VALUE_LOG_MAX_ENTRIES, (Integer)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_MAX_COUNT_PER_FILE));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_COUNT_BY_FILE), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_BY_FILE) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_COUNT_BY_FILE), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_BY_FILE));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_COUNT_DEBUG), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_DEBUG) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_COUNT_DEBUG), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_DEBUG));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_COUNT_INFO), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_INFO) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_COUNT_INFO), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_INFO));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_COUNT_WARN), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_WARN) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_COUNT_WARN), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_WARN));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_COUNT_ERROR), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_ERROR) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_COUNT_ERROR), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_ERROR));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_COUNT_CRITICAL), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_CRITICAL) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_COUNT_CRITICAL), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_CRITICAL));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_COUNT_TOTAL), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_TOTAL) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_COUNT_TOTAL), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_COUNT_TOTAL));

			assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_FILES_STORED), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_FILES_STORED) instanceof Integer);
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_FILES_STORED), 0, (int)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_FILES_STORED));

			if ("testWorkdayExtend".equalsIgnoreCase(getName()) ||
					"testWorkdayREST".equalsIgnoreCase(getName()) ||
					"testNoValidation".equalsIgnoreCase(getName()) ||
					"testNoDebugWID".equalsIgnoreCase(getName()) ||
					"testNoLogChainWID".equalsIgnoreCase(getName()) ||
					StringUtils.startsWith(getName(), "testNoGeneralService") ||
					StringUtils.startsWith(getName(), "testNoFunctionalService")) {
				
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_IS_ENABLED), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_IS_ENABLED) instanceof Boolean);
				assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_IS_ENABLED), (Boolean)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_IS_ENABLED));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_FILENAME), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_FILENAME) instanceof String);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_FILENAME), VALUE_SECONDARYLOG_FILE, (String)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_FILENAME));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_EXPIRES), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_EXPIRES) instanceof String);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_EXPIRES), VALUE_LOG_EXPIRATION, (String)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_EXPIRES));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_FILE_FORMAT), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_FILE_FORMAT) instanceof String);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_FILE_FORMAT), VALUE_LOGFILE_FORMAT_CSV, (String)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_FILE_FORMAT));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_MAX_COUNT_PER_FILE), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_MAX_COUNT_PER_FILE) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_MAX_COUNT_PER_FILE), VALUE_LOG_MAX_ENTRIES, (Integer)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_MAX_COUNT_PER_FILE));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_COUNT_BY_FILE), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_BY_FILE) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_COUNT_BY_FILE), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_BY_FILE));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_COUNT_DEBUG), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_DEBUG) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_COUNT_DEBUG), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_DEBUG));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_COUNT_INFO), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_INFO) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_COUNT_INFO), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_INFO));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_COUNT_WARN), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_WARN) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_COUNT_WARN), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_WARN));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_COUNT_ERROR), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_ERROR) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_COUNT_ERROR), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_ERROR));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_COUNT_CRITICAL), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_CRITICAL) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_COUNT_CRITICAL), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_CRITICAL));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_COUNT_TOTAL), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_TOTAL) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_COUNT_TOTAL), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_COUNT_TOTAL));
	
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_FILES_STORED), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_FILES_STORED) instanceof Integer);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_FILES_STORED), 0, (int)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_FILES_STORED));
			} else if ("testListenerService".equalsIgnoreCase(getName())) {
				assertFalse(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE), (boolean)ctx.getProperty(MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE));
			}
			
			if ("testPrimaryLogAggregationTag".equalsIgnoreCase(getName())) {
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TAG), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TAG) instanceof List<?>);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TAG), VALUE_AGGREGATION_TAG_REFID, ((List<?>)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TAG)).get(0));

				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TABNAME), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TABNAME) instanceof String);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TABNAME), VALUE_PRIMARYLOG_TABNAME, (String)ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TABNAME));
			} else if ("testSecondaryLogAggregationTag".equalsIgnoreCase(getName())) {
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TAG), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TAG) instanceof List<?>);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TAG), VALUE_AGGREGATION_TAG_REFID, ((List<?>)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TAG)).get(0));
			
				assertTrue(String.format(MESSAGE_UNEXPECTED_TYPE, PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TABNAME), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TABNAME) instanceof String);
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TABNAME), VALUE_SECONDARYLOG_TABNAME, (String)ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TABNAME));
			} else {
				assertNull(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TAG), ctx.getProperty(PROP_GLOBAL_PRIMARYLOG_AGGREGATION_TAG));
				assertNull(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TAG), ctx.getProperty(PROP_GLOBAL_SECONDARYLOG_AGGREGATION_TAG));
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
	@AtComponent(id="Call_IEP_10")
	public Action mockAdvanceToNext() throws Exception {
		return new StandardAction(Action.Type.terminate);
	}
}
