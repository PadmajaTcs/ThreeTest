package com.workday.custom.int239;

public class MediationConstants {
	
	public static final String ASSEMBLY_VERSION = "2024.11";
	public static final String API_VERSION = "v42.1";
	public static final String SSK_VERSION = "Studio StarterKit 2024r1.02";

	// Names of Workday Studio built-in properties
	public static final String STUDIO_PROPERTY_TOKEN_USERNAME = "wss.usernametoken.username";
	public static final String STUDIO_PROPERTY_TOKEN_PASSWORD = "wss.usernametoken.password";
	public static final String STUDIO_PROPERTY_TENANT_ID = "cc.customer.id";
	public static final String STUDIO_PROPERTY_UNIT_TEST = "atf.aunit.test";
	public static final String STUDIO_PROPERTY_HTTP_RESPONSE_CODE = "http.response.code";

	// Names of SSK-provided Integration Services
	public static final String SERVICE_GENERAL = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - General";
	public static final String SERVICE_FUNCTIONAL = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Functional";
	public static final String SERVICE_MESSAGE_QUEUE_BASIC = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Message Queue Basic Auth";
	public static final String SERVICE_MESSAGE_QUEUE_OAUTH = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Message Queue OAuth";
	public static final String SERVICE_PRIMARY_LOG = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Primary Logging";
	public static final String SERVICE_SECONDARY_LOG = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Secondary Logging";
	public static final String SERVICE_WORKDAY_EXTEND = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Workday Extend";
	public static final String SERVICE_WORKDAY_REST = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Workday REST";
	public static final String SERVICE_WORKDAY_PRISM = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - PRISM";
	public static final String SERVICE_ADAPTIVE = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Adaptive";
	public static final String SERVICE_AMAZON = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Amazon Web Services";
	public static final String SERVICE_WORKDAY_LOGAGG = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - Log Aggregation";
	public static final String SERVICE_API_JWT = "INT239 UNDP Payment Studio Integration with all Layouts - Attribute and Map Service - JSON Web Token";
	public static final String SERVICE_LISTENER = "INT239 UNDP Payment Studio Integration with all Layouts - Listener Service";

	// Names of context properties defining overridden names for SSK-provided Integration Services
	public static final String PROPERTY_SSK_SERVICE_GENERAL = "sskServiceNameGeneral";
	public static final String PROPERTY_SSK_SERVICE_FUNCTIONAL = "sskServiceNameFunctional";
	public static final String PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_BASIC = "sskServiceNameMessageQueueBasic";
	public static final String PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_OAUTH = "sskServiceNameMessageQueueOauth";
	public static final String PROPERTY_SSK_SERVICE_PRIMARY_LOG = "sskServiceNameLogPrimary";
	public static final String PROPERTY_SSK_SERVICE_SECONDARY_LOG = "sskServiceNameLogSecondary";
	public static final String PROPERTY_SSK_SERVICE_WORKDAY_EXTEND = "sskServiceNameExtend";
	public static final String PROPERTY_SSK_SERVICE_WORKDAY_REST = "sskServiceNameRest";
	public static final String PROPERTY_SSK_SERVICE_WORKDAY_PRISM = "sskServiceNamePrism";
	public static final String PROPERTY_SSK_SERVICE_ADAPTIVE = "sskServiceNameAdaptive";
	public static final String PROPERTY_SSK_SERVICE_AMAZON = "sskServiceNameAmazon";
	public static final String PROPERTY_SSK_SERVICE_WORKDAY_LOGAGG = "sskServiceNameLogAgg";
	public static final String PROPERTY_SSK_SERVICE_API_JWT = "sskServiceNameJsonWebToken";
	public static final String PROPERTY_SSK_SERVICE_LISTENER = "sskServiceNameListener";
	
	// Names of SSK-provided Integration Attributes - General
	public static final String ATTRIBUTE_DOCUMENT_RETENTION = "Document Retention in Days";
	public static final String ATTRIBUTE_ENABLE_FLEXLOG = "Enable FlexLog Service";
	public static final String ATTRIBUTE_VALIDATION_MODE_LISTENER_SERVICE = "Run in Validation Mode (Listener Service Only)";
	public static final String ATTRIBUTE_DEBUG_MODE_LISTENER_SERVICE = "Run with Debug Logging (Listener Service Only)";

	// Names of SSK-provided Integration Attributes - Functional
	public static final String ATTRIBUTE_DOCUMENT_RETRIEVAL_TAG = "Retrieval Document Tag(s)";
	public static final String ATTRIBUTE_DOCUMENT_RETRIEVAL_TAG_TYPE = "Retrieval Document Tag Match Strategy";
	public static final String ATTRIBUTE_DOCUMENT_OUTPUT_FILENAME = "Output File Name (Include File Extension)";
	public static final String ATTRIBUTE_DOCUMENT_OUTPUT_SEQGEN = "Output File Name (Sequence Generator)";
	public static final String ATTRIBUTE_DOCUMENT_DELIVERY_TAG = "Delivery Document Tag(s)";
	public static final String ATTRIBUTE_DOCUMENT_DELIVERY_RECIPIENTS = "Delivery Recipient(s)";

	// Names of SSK-provided Integration Attributes - Cloud Logs
	public static final String ATTRIBUTE_LOG_FILENAME = "Log File Name (Exclude File Extension)";
	public static final String ATTRIBUTE_LOG_RETENTION = "Log Retention in Days";
	public static final String ATTRIBUTE_LOG_MAX_SIZE = "Max Entries per Log File";
	public static final String ATTRIBUTE_LOG_FORMAT = "Cloud Log Output File Type";
	public static final String ATTRIBUTE_LOG_NO_STATUS = "Log Does Not Affect Integration Event Status";

	// Names of SSK-provided Integration Attributes - Cloud Logs
	public static final String ATTRIBUTE_AGGREGATION_SYSTEM = 	"Log Aggregation System";
	public static final String ATTRIBUTE_AGGREGATION_PRIMARY_TAG = "Primary Log - Tag for Log Aggregator (overrides Cloud Log Output File Type)";
	public static final String ATTRIBUTE_AGGREGATION_PRIMARY_TAB = "Primary Log - Tab Name for Log Aggregator";
	public static final String ATTRIBUTE_AGGREGATION_SECONDARY_TAG = "Secondary Log - Tag for Log Aggregator (overrides Cloud Log Output File Type)";
	public static final String ATTRIBUTE_AGGREGATION_SECONDARY_TAB = "Secondary Log - Tab Name for Log Aggregator";
	public static final String ATTRIBUTE_AGGREGATION_WARN_NO_LOGS = "No Logs To Aggregate From Event Is Warning";

	// Names of SSK-provided Integration Attributes - Message Queue
	public static final String ATTRIBUTE_QUEUE_ENDPOINT = "Message Queue Endpoint";
	public static final String ATTRIBUTE_QUEUE_USERNAME = "Message Queue Endpoint Login Username";
	public static final String ATTRIBUTE_QUEUE_PASSWORD = "Message Queue Endpoint Login Password";
	public static final String ATTRIBUTE_QUEUE_NAME = "Message Queue Name";
	public static final String ATTRIBUTE_QUEUE_TENANT = "Tenant Override";

	// Names of SSK-provided Integration Attributes - Workday Extend and Workday REST
	public static final String ATTRIBUTE_EXTEND_REST_SANDBOX = "Is Sandbox Environment?";	//Extend only
	public static final String ATTRIBUTE_EXTEND_REST_CLIENT_ID = "API Client ID";
	public static final String ATTRIBUTE_EXTEND_REST_CLIENT_SECRET = "API Client Secret";
	public static final String ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN = "Refresh Token";
	public static final String ATTRIBUTE_EXTEND_REST_TENANT_ALIAS = "Tenant Alias";	//Extend only
	public static final String ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT = "Token Endpoint";
	public static final String ATTRIBUTE_EXTEND_REST_GATEWAY_ENDPOINT = "Gateway Endpoint";	//Extend only
	public static final String ATTRIBUTE_EXTEND_REST_API_ENDPOINT = "API Endpoint";	//REST only
	public static final String ATTRIBUTE_ADAPTIVE_REFRESH_TOKEN = "API Client Refresh Token";
	public static final String ATTRIBUTE_ADAPTIVE_CLIENT_TOKEN_ENDPOINT = "API Client Token Endpoint";
	public static final String ATTRIBUTE_ADAPTIVE_ADAPTIVE_TOKEN_ENDPOINT = "Adaptive Token Endpoint";
	public static final String ATTRIBUTE_ADAPTIVE_INSTANCE_CODE = "Adaptive Instance Code";
	public static final String ATTRIBUTE_ADAPTIVE_API_ENDPOINT = "Adaptive API Endpoint";
	public static final String ATTRIBUTE_ADAPTIVE_USER_SYNC = "User Sync is Enabled";
	public static final String ATTRIBUTE_ADAPTIVE_USERNAME = "Username";
	public static final String ATTRIBUTE_ADAPTIVE_PASSWORD = "Password";

	public static final String VALUE_REST_PROVIDER_EXTEND = "extend";
	public static final String VALUE_REST_PROVIDER_TENANT = "tenant";
	
	// Names of SSK-provided Integration Attributes - Amazon
	public static final String ATTRIBUTE_AMAZON_REGION = "AWS Region";
	public static final String ATTRIBUTE_AMAZON_ACCESS_KEY = "Access Key";
	public static final String ATTRIBUTE_AMAZON_SECRET_KEY = "Secret Key";
	public static final String ATTRIBUTE_AMAZON_S3_BUCKET = "S3 Bucket";

	// Names of SSK-provided Integration Attributes - External API JWT
	public static final String ATTRIBUTE_JWT_ENDPOINT = "Token Endpoint";
	public static final String ATTRIBUTE_JWT_KEY_FILE = "Keystore File Alias";
	public static final String ATTRIBUTE_JWT_KEY_FORMAT = "Keystore Format is PKCS12";
	public static final String ATTRIBUTE_JWT_KEY_PASSWORD = "Keystore Password";
	public static final String ATTRIBUTE_JWT_KEY_ALIAS = "Keystore Key Alias";
	public static final String ATTRIBUTE_JWT_KEY_ALIAS_PASSWORD = "Keystore Key Alias Password";
	public static final String ATTRIBUTE_JWT_PKCS8_ALIAS = "PKCS8 Private Key Alias";
	public static final String ATTRIBUTE_JWT_TIMEZONE = "Timezone for Claims (as a valid Java ZoneId)";
	public static final String ATTRIBUTE_JWT_EXPIRES = "Expires After (in seconds)";
	
	public static final String ATTRIBUTE_MAP_JWT_CLAIMS = "Claims Payload";
	public static final String ATTRIBUTE_MAP_JWT_FILE_ALIASES = "Key and Keystore Alias Files";

	// Names of SSK-provided Launch Parameters
	public static final String LAUNCH_PARAMETER_VALIDATION_MODE = "Run in Validation Mode";
	public static final String LAUNCH_PARAMETER_DEBUG_MODE = "Run with Debug Logging";
	public static final String LAUNCH_PARAMETER_SOURCE_EVENT_WID = "Source Integration Event WID (Build and Debug Only)";
	public static final String LAUNCH_PARAMETER_LOG_AGGREGATION_CHAIN_WID = "Log Aggregation Chain Event";

	// SSK Properties that have meta-level influence on framework behavior
	public static final String PROPERTY_SSK_VERSION = "sskVersion";
	public static final String PROPERTY_SSK_DEDUPLICATOR = "sskStringDeduplicator";
	public static final String PROPERTY_SSK_DEBUG_TARGET_TYPE_VALIDATION = "sskDebugTargetTypeValidation";
	public static final String PROPERTY_SSK_DEBUG_TARGET_NAME_VALIDATION = "sskDebugTargetNameValidation";
	public static final String PROPERTY_SSK_STATIC_ANALYSIS_EXEMPTIONS = "sskStaticCodeAnalysisExemptionList";
	public static final String PROPERTY_SSK_DEBUG_LIST = "sskDebugPropertyList";
	public static final String PROPERTY_SSK_DEBUG_ARCHIVE = "sskDebugArchiveFilename";
	public static final String PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_MESSAGES = "sskXsltLibMessage";
	public static final String PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_FLEX_EXT = "sskXsltLibFlexLogExtensions";
	public static final String PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_FLEX_MSG = "sskXsltLibFlexLogMessages";
	public static final String PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_REPORTDIFF = "sskXsltLibReportDiff";
	public static final String PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_EXTENDJSON = "sskXsltLibExtendJson";
	public static final String PROPERTY_SSK_FLEX_LOG = "sskFlexLog";
	public static final String PROPERTY_SSK_FLEX_LOG_META_BEAN = "sskFlexLogMetaBean";

	public static final String VARIABLE_FLEXLOG_TEMP_CONFIG = "sskFlexLogConfiguration147";
	public static final String VARIABLE_FLEXLOG_TEMP_SCHEMA = "sskFlexLogSchema147";

	// SSK Properties populated from Launch Parameters
	public static final String PROPERTY_SSK_IS_DEBUG_MODE = "sskIsDebugMode";
	public static final String PROPERTY_SSK_IS_VALIDATION_MODE = "sskIsValidationMode";
	public static final String PROPERTY_SSK_DEBUG_EVENT_WID = "sskDebugWID";
	public static final String PROPERTY_SSK_LOG_CHAIN_WID = "sskLogChainWID";
	public static final String PROPERTY_SSK_EVENT_WID = "sskEventWID";

	// SSK Properties populated from Integration Attributes
	//General
	public static final String PROPERTY_SSK_DOCUMENT_RETENTION_PERIOD = "sskDocumentRetentionPeriod";	
	//Functional
	public static final String PROPERTY_SSK_RETRIEVAL_DOCUMENT_TAG = "sskRetrievalDocTag";
	public static final String PROPERTY_SSK_RETRIEVAL_DOCUMENT_TAG_TYPE = "sskRetrievalDocTagType";
	public static final String PROPERTY_SSK_OUTPUT_FILENAME = "sskOutputFilename";
	public static final String PROPERTY_SSK_OUTPUT_SEQGEN = "sskOutputSeqGen";
	public static final String PROPERTY_SSK_DELIVERY_DOCUMENT_TAG = "sskDeliveryDocTag";
	public static final String PROPERTY_SSK_DELIVERY_RECIPIENTS = "sskDeliveryRecipients";
	//Message Queue - All
	public static final String PROPERTY_SSK_QUEUE_ENDPOINT = "sskQueueEndpoint";
	public static final String PROPERTY_SSK_QUEUE_NAME = "sskQueueName";
	public static final String PROPERTY_SSK_QUEUE_TENANT = "sskQueueTenant";
	//Message Queue - Basic
	public static final String PROPERTY_SSK_QUEUE_USERNAME = "sskQueueUsername";
	public static final String PROPERTY_SSK_QUEUE_PASSWORD = "sskQueuePassword";
	//Message Queue - OAuth
	public static final String PROPERTY_SSK_QUEUE_REFRESH_TOKEN = "sskQueueRefreshToken";
	public static final String PROPERTY_SSK_QUEUE_ENDPOINT_TOKEN = "sskQueueTokenEndpoint";
	public static final String PROPERTY_SSK_QUEUE_CLIENT_ID = "sskQueueClientId";
	public static final String PROPERTY_SSK_QUEUE_CLIENT_SECRET = "sskQueueClientSecret";
	//Extend / Workday REST
	public static final String PROPERTY_SSK_REST_PROVIDER = "sskRestProvider";
	public static final String PROPERTY_SSK_REST_CLIENT_ID = "sskRestClientId";
	public static final String PROPERTY_SSK_REST_IS_SANDBOX = "sskRestIsSandbox";
	public static final String PROPERTY_SSK_REST_CLIENT_SECRET = "sskRestClientSecret";
	public static final String PROPERTY_SSK_REST_REFRESH_TOKEN = "sskRestRefreshToken";
	public static final String PROPERTY_SSK_REST_TENANT_ALIAS = "sskRestTenantAlias";
	public static final String PROPERTY_SSK_REST_ENDPOINT_TOKEN = "sskRestTokenEndpoint";
	public static final String PROPERTY_SSK_REST_ENDPOINT_API = "sskRestBaseApiEndpoint";
	//PRISM
	public static final String PROPERTY_SSK_PRISM_CLIENT_ID = "sskPrismClientId";
	public static final String PROPERTY_SSK_PRISM_CLIENT_SECRET = "sskPrismClientSecret";
	public static final String PROPERTY_SSK_PRISM_REFRESH_TOKEN = "sskPrismRefreshToken";
	public static final String PROPERTY_SSK_PRISM_ENDPOINT_TOKEN = "sskPrismTokenEndpoint";
	public static final String PROPERTY_SSK_PRISM_ENDPOINT_API = "sskPrismBaseApiEndpoint";
	//Adaptive
	public static final String PROPERTY_SSK_ADAPTIVE_CLIENT_ID = "sskAdaptiveClientId";
	public static final String PROPERTY_SSK_ADAPTIVE_CLIENT_SECRET = "sskAdaptiveClientSecret";
	public static final String PROPERTY_SSK_ADAPTIVE_REFRESH_TOKEN = "sskAdaptiveRefreshToken";
	public static final String PROPERTY_SSK_ADAPTIVE_INSTANCE_CODE = "sskAdaptiveInstanceCode";
	public static final String PROPERTY_SSK_ADAPTIVE_CLIENT_ENDPOINT_TOKEN = "sskAdaptiveClientTokenEndpoint";
	public static final String PROPERTY_SSK_ADAPTIVE_ADAPTIVE_ENDPOINT_TOKEN = "sskAdaptiveAdaptiveTokenEndpoint";
	public static final String PROPERTY_SSK_ADAPTIVE_ENDPOINT_API = "sskAdaptiveApiEndpoint";
	public static final String PROPERTY_SSK_ADAPTIVE_USER_SYNC = "sskAdaptiveIsUserSync";
	public static final String PROPERTY_SSK_ADAPTIVE_USERNAME = "sskAdaptiveUsername";
	public static final String PROPERTY_SSK_ADAPTIVE_PASSWORD = "sskAdaptivePassword";
	//Amazon
	public static final String PROPERTY_SSK_AMAZON_REGION = "sskAmazonRegion";
	public static final String PROPERTY_SSK_AMAZON_ACCESS_KEY = "sskAmazonAccessKey";
	public static final String PROPERTY_SSK_AMAZON_SECRET_KEY = "sskAmazonSecretKey";
	public static final String PROPERTY_SSK_AMAZON_S3_BUCKET = "sskS3Bucket";
	//JSON Web Token
	public static final String PROPERTY_SSK_JWT_TOKEN_ENDPOINT = "sskJwtTokenEndpoint";
	public static final String PROPERTY_SSK_JWT_KEY_FILE = "sskJwtKeyFileAlias";
	public static final String PROPERTY_SSK_JWT_TEMP_FORMAT = "sskJwtKeyTempFormat";
	public static final String PROPERTY_SSK_JWT_KEY_FORMAT = "sskJwtKeyFormat";
	public static final String PROPERTY_SSK_JWT_KEY_PASSWORD = "sskJwtKeyPassword";
	public static final String PROPERTY_SSK_JWT_KEY_ALIAS = "sskJwtKeyAlias";
	public static final String PROPERTY_SSK_JWT_KEY_ALIAS_PASSWORD = "sskJwtKeyAliasPassword";
	public static final String PROPERTY_SSK_JWT_PKCS8_ALIAS = "sskJwtPkcs8Alias";
	public static final String PROPERTY_SSK_JWT_TIMEZONE = "sskJwtTimezone";
	public static final String PROPERTY_SSK_JWT_EXPIRES = "sskJwtExpires";
	public static final String PROPERTY_SSK_JWT_API_ENDPOINT = "sskJwtBaseApiEndpoint";
	
	public static final String PROPERTY_SSK_JWT_CLAIMS = "sskJwtClaimsMap";
	public static final String PROPERTY_SSK_JWT_FILE_ALIASES = "sskJwtFileAliasMap";
	
	// SSK Properties used globally, but not derived from Attributes or Launch Parameters
	public static final String PROPERTY_GLOBAL_API_VERSION = "globalApiVersion";

	// SSK Properties related to general logging (primary, secondary, flex)
	public static final String PROP_PARAMETER_IN_LOG_TARGET = "inLogTarget";
	public static final String PROP_PARAMETER_IN_LOG_TARGET_ERROR = "inLogTargetForError";
	public static final String PROP_PARAMETER_IN_LOG_TARGET_DATA = "inLogTargetForDataMessages";
	public static final String PROP_PARAMETER_IN_LOG_TARGET_LIST = "inLogTargetForCollection";
	public static final String PROP_PARAMETER_IN_IS_ETV = "inIsUseETV";
	public static final String PROP_PARAMETER_IN_IS_XTT = "inIsUseXTT";
	public static final String VALUE_LOG_TARGET_PRIMARY = "primary";
	public static final String VALUE_LOG_TARGET_SECONDARY = "secondary";
	public static final String VALUE_LOG_TARGET_FLEXLOG = "flexlog";

	// SSK Properties related to Primary Log
	public static final String PROPERTY_SSK_PRIMARY_LOG_FILENAME = "sskPrimaryLogFilename";
	public static final String PROPERTY_SSK_PRIMARY_LOG_RETENTION = "sskPrimaryLogExpires";
	public static final String PROPERTY_SSK_PRIMARY_LOG_MAX_SIZE = "sskPrimaryLogMaxCountPerFile";
	public static final String PROPERTY_SSK_PRIMARY_LOG_FORMAT = "sskPrimaryLogFileFormat";
	public static final String PROPERTY_SSK_PRIMARY_LOG_AGGREGATION_TAG = "sskPrimaryLogAggregationTag";
	public static final String PROPERTY_SSK_PRIMARY_LOG_AGGREGATION_TAB_NAME = "sskPrimaryLogAggregationTabName";
	public static final String PROPERTY_SSK_PRIMARY_LOG_COUNT_BY_FILE = "sskPrimaryLogCountByLogFile";
	public static final String PROPERTY_SSK_PRIMARY_LOG_COUNT_DEBUG = "sskPrimaryLogCountDebug";
	public static final String PROPERTY_SSK_PRIMARY_LOG_COUNT_INFO = "sskPrimaryLogCountInfo";
	public static final String PROPERTY_SSK_PRIMARY_LOG_COUNT_WARN = "sskPrimaryLogCountWarn";
	public static final String PROPERTY_SSK_PRIMARY_LOG_COUNT_ERROR = "sskPrimaryLogCountError";
	public static final String PROPERTY_SSK_PRIMARY_LOG_COUNT_CRITICAL = "sskPrimaryLogCountCritical";
	public static final String PROPERTY_SSK_PRIMARY_LOG_COUNT_TOTAL = "sskPrimaryLogCountTotal";
	public static final String PROPERTY_SSK_PRIMARY_LOG_FILES_STORED = "sskPrimaryLogFilesStored";

	// SSK Properties related to Log Aggregation
	public static final String PROPERTY_SSK_LOGAGG_SYSTEM = "sskLogAggregationSystem";
	public static final String PROPERTY_SSK_LOGAGG_WARN_NO_LOGS = "sskLogAggregationWarnNoLogs";
	public static final String PROPERTY_SSK_LOGAGG_FILENAME = "sskLogAggregationFilename";
	public static final String PROPERTY_SSK_LOGAGG_RECIPIENTS = "sskLogAggregationRecipients";

	// SSK Variables related to Primary Log
	public static final String VARIABLE_SSK_CLOUD_LOG_PRIMARY = "cloud-log-primary";

	// SSK Properties related to Secondary Log
	public static final String PROPERTY_SSK_SECONDARY_LOG_IS_ENABLED = "sskIsSecondaryLogEnabled";
	
	public static final String PROPERTY_SSK_SECONDARY_LOG_FILENAME = "sskSecondaryLogFilename";
	public static final String PROPERTY_SSK_SECONDARY_LOG_RETENTION = "sskSecondaryLogExpires";
	public static final String PROPERTY_SSK_SECONDARY_LOG_MAX_SIZE = "sskSecondaryLogMaxCountPerFile";
	public static final String PROPERTY_SSK_SECONDARY_LOG_FORMAT = "sskSecondaryLogFileFormat";
	public static final String PROPERTY_SSK_SECONDARY_LOG_NO_STATUS = "sskSecondaryLogNoStatus";
	public static final String PROPERTY_SSK_SECONDARY_LOG_AGGREGATION_TAG = "sskSecondaryLogAggregationTag";
	public static final String PROPERTY_SSK_SECONDARY_LOG_AGGREGATION_TAB_NAME = "sskSecondaryLogAggregationTabName";
	public static final String PROPERTY_SSK_SECONDARY_LOG_COUNT_BY_FILE = "sskSecondaryLogCountByLogFile";
	public static final String PROPERTY_SSK_SECONDARY_LOG_COUNT_DEBUG = "sskSecondaryLogCountDebug";
	public static final String PROPERTY_SSK_SECONDARY_LOG_COUNT_INFO = "sskSecondaryLogCountInfo";
	public static final String PROPERTY_SSK_SECONDARY_LOG_COUNT_WARN = "sskSecondaryLogCountWarn";
	public static final String PROPERTY_SSK_SECONDARY_LOG_COUNT_ERROR = "sskSecondaryLogCountError";
	public static final String PROPERTY_SSK_SECONDARY_LOG_COUNT_CRITICAL = "sskSecondaryLogCountCritical";
	public static final String PROPERTY_SSK_SECONDARY_LOG_COUNT_TOTAL = "sskSecondaryLogCountTotal";
	public static final String PROPERTY_SSK_SECONDARY_LOG_FILES_STORED = "sskSecondaryLogFilesStored";
	
	// SSK Variables related to Secondary Log
	public static final String VARIABLE_SSK_CLOUD_LOG_SECONDARY = "cloud-log-secondary";

	// Cloud Log format enumeration values
	public static final String PROPERTY_SSK_CLOUD_LOG_FORMAT_HTML = "HTML";
	public static final String PROPERTY_SSK_CLOUD_LOG_FORMAT_CSV = "CSV";
	public static final String PROPERTY_SSK_CLOUD_LOG_FORMAT_XLSX = "XLSX";
	
	// SSK Input Parameters related to General Cloud Logging
	public static final String PARAMETER_IN_SSK_CLOUD_LOG_LEVEL = "inLogLevel";
	public static final String PARAMETER_IN_SSK_CLOUD_LOG_FINALIZE = "inLogFinalize";

	// Document Retrieval Tag Match Strategy enumeration values
	public static final String PROPERTY_SSK_RETRIEVAL_MATCH_ANY = "Any";
	public static final String PROPERTY_SSK_RETRIEVAL_MATCH_ALL = "All";

	// SSK Variables related to Debug
	public static final String PROP_PARAMETER_IN_TARGET_TYPE = "inTargetType";
	public static final String PROP_PARAMETER_IN_TARGET_NAME = "inTargetName";
	public static final String PROPERTY_SSK_DEBUG_MESSAGE_FRAGMENT = "sskFileBackedManagedDataDebugFragment";
	public static final int DEBUG_FRAGMENT_SIZE_KB = 5;

	// SSK Common Input Parameters used by multiple components in custom java
	public static final String PROP_PARAMETER_IN_ABORT_ON_ERROR = "inIsAbortOnError";
	public static final String PROP_PARAMETER_IN_DEBUG_MODE = "inDebugMode";
	
	// SSK102 Input Parameters used in custom Java
	public static final String PROP_PARAMETER_IN_PROMPT_MAP = "inPropertyNameReportPromptMap";
	public static final String PROP_PARAMETER_IN_USE_JAVA_URL_ENCODER = "inIsUseJavaUrlEncoder";
	
	public static final String PROPERTY_102_URL = "localRestUrl";
	
	// SSK112 XSLT Function Libraries
	public static final String VALUE_XSLT_LIB_MESSAGE = "xslt/ssk112/SSK112_FunctionLib_Messages.xsl";
	
	// SSK130 Internal Component Context Properties
	public static final String PROP_PARAMETER_IN_FLOWCONTROL_UNIQUE_ID = "inUniqueKey";
	public static final String PROP_PARAMETER_IN_FLOWCONTROL_PROCESS_ENDPOINT = "inProcessEndpoint";
	public static final String PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_START = "inStartingProgressPercent";
	public static final String PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_END = "inTargetEndingProgressPercent";
	public static final String PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_INCREMENT_THRESHOLD = "inUpdateProgressAfterPercentIncrease";
	
	public static final String PROPERTY_SSK130_BEAN = "sskSplitAndProcessItemBean130";
	public static final String PROP_LOCAL_FLOWCONTROL_ITEM_TOTAL = "localItemTotal130";
	public static final String PROP_LOCAL_FLOWCONTROL_ITEM_COUNTER = "localItemCounter130";
	public static final String PROP_LOCAL_FLOWCONTROL_UPDATE_COUNTER = "localUpdateCounter130";
	public static final String PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR = "localPercentAccumulator130";
	public static final String PROP_LOCAL_FLOWCONTROL_PERCENT_PER_ITEM = "localPercentPerItem130";
	public static final String PROP_LOCAL_FLOWCONTROL_NEXT_UPDATE_THRESHOLD = "localNextUpdateThreshold130";
	public static final String PROP_LOCAL_LOOPDETECT_WORKAROUND = "localProcessFlagLoopControl130";

	// SSK131 Internal Component Context Properties
	public static final String PROPERTY_SSK131_BEAN = "sskProcessLoopItemBean131";

	// SSK147 XSLT Function Libraries
	public static final String VALUE_XSLT_LIB_FLEXLOG_EXTENSIONS = "xslt/ssk147/SSK147_FunctionLib_Extensions.xsl";
	public static final String VALUE_XSLT_LIB_FLEXLOG_MESSAGES = "xslt/ssk147/SSK147_FunctionLib_Messages.xsl";
	
	// SSK149 XSLT Function Libraries
	public static final String VALUE_XSLT_LIB_REPORTDIFF = "xslt/ssk149/SSK149_FunctionLib_ReportDiff.xsl";
	
	// SSK161 XSLT Function Libraries
	public static final String VALUE_XSLT_LIB_EXTENDJSON = "xslt/ssk161/SSK161_FunctionLib_ExtendJson.xsl";
	
}
