package com.workday.custom.intIcscAllowances.ssk109;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Map.Entry;
import java.util.Set;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang3.StringUtils;
import org.w3c.dom.Document;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.impl.mediators.MVELUtilHelper;
import com.capeclear.mediation.impl.mediators.utils.XPath;
import com.workday.custom.intIcscAllowances.ContextUtils;
import com.workday.custom.intIcscAllowances.MediationConstants;
import com.workday.custom.intIcscAllowances.SSKUtils;
import com.workday.custom.intIcscAllowances.ssk144.StringDeduplicator;
import com.workday.esb.intsys.ParsedIntegrationSystems;
import com.workday.esb.intsys.ParsedIntegrationSystems.IntegrationMap;
import com.workday.esb.intsys.TypedValue;
import com.workday.integration.launch.LaunchParametersHelper;


/**
 * Custom mediation
 *
 * @author john.smail
 */
public class CoreInitializationBean {

	//Logging at a Java level to the server.log file
	private Logger log = LogControl.getLogger(getClass());
	//Cross-initialization tracking for properties to add to default debug configuration
	private Set<String> initializedAttributesAndParameters = new HashSet<String>();
	//Cross-initialization tracking for configuration conditional dependencies
	private ConfigurationState configState = new ConfigurationState();
	
	private String sskServiceGeneral = MediationConstants.SERVICE_GENERAL;
	private String sskServiceFunctional = MediationConstants.SERVICE_FUNCTIONAL;
	private String sskServiceMessageQueueBasic = MediationConstants.SERVICE_MESSAGE_QUEUE_BASIC;
	private String sskServiceMessageQueueOauth = MediationConstants.SERVICE_MESSAGE_QUEUE_OAUTH;
	private String sskServicePrimaryLog = MediationConstants.SERVICE_PRIMARY_LOG;
	private String sskServiceSecondaryLog = MediationConstants.SERVICE_SECONDARY_LOG;
	private String sskServiceWorkdayExtend = MediationConstants.SERVICE_WORKDAY_EXTEND;
	private String sskServiceWorkdayRest = MediationConstants.SERVICE_WORKDAY_REST;
	private String sskServiceWorkdayPrism = MediationConstants.SERVICE_WORKDAY_PRISM;
	private String sskServiceAdaptive = MediationConstants.SERVICE_ADAPTIVE;
	private String sskServiceAmazon = MediationConstants.SERVICE_AMAZON;
	private String sskServiceWorkdayLogAgg = MediationConstants.SERVICE_WORKDAY_LOGAGG;
	private String sskServiceApiJwt = MediationConstants.SERVICE_API_JWT;
	private String sskServiceListener = MediationConstants.SERVICE_LISTENER;
	
	private String messageRequiredLaunchParameter = "The [%1$s] Launch Parameter is required but appears to have been removed.  Please restore this launch parameter on the Workday-In.  The launch parameter is a core part of the SSK Framework and required to initialize the [%2$s] context property for correct behavior.";
	private String messageOptionalLaunchParameterDefaulted = "The [%1$s] Launch Parameter appears to have been removed from the Workday-In.  The SSK Framework context property [%2$s] will be initialized to a default value of [%3$s].";
	private String messageOptionalLaunchParameterSkipped = "The [%1$s] Launch Parameter appears to have been removed from the Workday-In.  The SSK Framework context property [%2$s] will not be initialized.";
	private String messageRequiredService = "The [%1$s] Integration Service is required but appears to have been removed.  Please restore this service, as well as the attributes it contained, on the Workday-In component.  The service is a core part of the SSK Framework and required for correct behavior.";
	private String messageOptionalService = "The [%1$s] Integration Service appears to have been removed from the Workday-In.  The SSK Framework will skip initialization of the associated properties on that service.  SSK Components dependent on properties related to this service may use Component-specific default values when the global properties are not defined.";
	private String messageRequiredAttribute = "The [%2$s] Integration Attribute on the [%1$s] service is required but appears to have been removed.  Please restore this attribute to its service on the Workday-In component.  The attribute is a core part of the SSK Framework and required for correct behavior when the [%1$s] service is in use to initialize the [%3$s] context property.";
	private String messageOptionalAttributeDefaulted = "The [%2$s] Integration Attribute on the [%1$s] service appears to have been removed.  The SSK Framework context property [%3$s] will be initialized to a default value of [%4$s].";
	private String messageOptionalAttributeSkipped = "The [%2$s] Integration Attribute on the [%1$s] service appears to have been removed.  The SSK Framework context property [%3$s] will not be initialized.  SSK Components dependent on properties related to this service may set Component-specific values via input parameters when the global properties are not defined.";
	private String messageServiceAttributeValidationError = "The [%1$s] Integration Service is in use; however, it's Integration Attributes have not been properly configured.  Validation problem: [%2$s].";
	
	private String messagePropertyInitializeError = "Unable to configure the [%1$s] context property.";

	private String messagePropertyValidationError = "The [%1$s] Integration Attribute on the [%2$s] service failed validation.  Reason: [%3$s]";

    /**
     * This method is called by the Assembly framework.
     * 
     * The functional purpose of this method to the SSK Framework is to initialize the following:
     * <ul>
     * <li>Integration Attribute Services</li>
     * <li>Launch Parameters</li>
     * <li>Helper Objects expected and used by SSK</li>
     * </ul>
     * Some Services, Attributes and/or Launch Parameters are required by SSK, while others are not.  If a required Service, Attribute or Launch Parameter is removed, then a <code>RuntimeException</code> will be thrown and the integration will not advance.  
     * If the Service, Attribute or Launch Parameter is not required, initialization will be handled on a case-by-case basis.  The property based on that Attribute or Launch Parameter may be initialized to a default value, or it may not be created at all.
     * 
     * If Launch Parameters or Attributes on existing SSK services are added to the Workday-In, those values will have be configured separately.  This class is SSK Framework specific and handles only that which is predefined by SSK.
     *
     * Use the <code>MediationContext</code> to access objects in the context,
     * such as the message, properties and variables e.g.
     * <ul>
     * <li><code>MediationMessage msg = arg0.getMessage();</code></li>
     * <li><code>String myPropValue = (String)arg0.getProperty("myprop");</code></li>
     * <li><code>Source myVar = arg0.getVariables().getVariable("myvar");</code></li>
     * </ul>    
     */
    public void process(MediationContext mc) throws Throwable {    	
    	MVELUtilHelper util = new MVELUtilHelper(mc);
    	LaunchParametersHelper lp = new LaunchParametersHelper(mc);
    	ParsedIntegrationSystems intsys = (ParsedIntegrationSystems)mc.getProperty(ParsedIntegrationSystems.INTEGRATION_SYSTEM_PROPERTY);
    	
   		configureVersion(mc, util);
   		
   		configureIntegrationServices(mc, intsys);
   		configureLaunchParameters(mc, lp);
   		
   		if (configState.isFlexLog) {
   			configureFlexLogUsage(mc, util);
   		}
   		
   		configureXsltLibraryPaths(mc);
  		configureGeneralSettings(mc);

  		// configureDebug should always be the last call in process so that any additionally configured parameters or attributes can be included in default debugging configuration.
  		configureDebug(mc, util);
  		cleanUp(mc);
    }
    
    private void cleanUp(MediationContext mc) {
    	// remove parameter and context properties related to SSK service initialization
    	// this implies these values set through SSK152 will no longer be available to the Main and descendant sub-assemblies
    	mc.removeProperty("inServiceNameGeneral");
    	mc.removeProperty("inServiceNameFunctional");
    	mc.removeProperty("inServiceNameMessageQueueBasic");
    	mc.removeProperty("inServiceNameMessageQueueOauth");
    	mc.removeProperty("inServiceNameLogPrimary");
    	mc.removeProperty("inServiceNameLogSecondary");
    	mc.removeProperty("inServiceNameExtend");
    	mc.removeProperty("inServiceNameRest");
    	mc.removeProperty("inServiceNamePrism");
    	mc.removeProperty("inServiceNameAdaptive");
    	mc.removeProperty("inServiceNameAmazon");
    	mc.removeProperty("inServiceNameLogAggregator");
    	mc.removeProperty("inServiceNameListener");
    	mc.removeProperty("inApiVersion");

    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_GENERAL);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_FUNCTIONAL);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_BASIC);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_OAUTH);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_PRIMARY_LOG);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_SECONDARY_LOG);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_EXTEND);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_REST);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_PRISM);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_ADAPTIVE);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_AMAZON);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_LOGAGG);
    	mc.removeProperty(MediationConstants.PROPERTY_SSK_SERVICE_LISTENER);
	}

	private void configureVersion(MediationContext mc, MVELUtilHelper util) throws Throwable {
    	String wsApplicationFile = "ws-application.xml";
    	String temporaryVariableName = "sskWsApplication";
    	String xpathToSskVersion = "/*:CapeConnect/ws-application/initParams/property[name=\"cc.originator.type\"]/value";

    	try {
        	util.readFileToVar(temporaryVariableName, wsApplicationFile, "text/xml");
        	
        	Document varAsDocument = SSKUtils.getVariableAsXmlDocument(mc, temporaryVariableName);
        	String valueFromFile = new XPath(xpathToSskVersion, MediationConstants.ASSEMBLY_VERSION, mc).stringValueOf(varAsDocument);
        	
        	mc.setProperty(MediationConstants.PROPERTY_SSK_VERSION, valueFromFile);
        	mc.getVariables().remove(temporaryVariableName);
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				"Unable to set the ["+ MediationConstants.PROPERTY_SSK_VERSION +"] property.  Confirm the " + wsApplicationFile + " is present under the ws/WSAR-INF folder.", 
    				xcpn); 
    	}
    }
    
    private void configureFlexLogUsage(MediationContext mc, MVELUtilHelper util) throws Throwable {
    	try {
    		SSKUtils.configureFlexLog(mc, util);
    	} catch (Exception xcpn) {
        	SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				"FlexLog Initialization Error", 
    				xcpn); 
		}
    }
    
    private void configureXsltLibraryPaths(MediationContext mc) throws Throwable {
    	mc.setProperty(MediationConstants.PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_MESSAGES, SSKUtils.getContextualURL(mc, MediationConstants.VALUE_XSLT_LIB_MESSAGE));
    	mc.setProperty(MediationConstants.PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_REPORTDIFF, SSKUtils.getContextualURL(mc, MediationConstants.VALUE_XSLT_LIB_REPORTDIFF));
    	
    	if (configState.isExtendService) {
    		mc.setProperty(MediationConstants.PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_EXTENDJSON, SSKUtils.getContextualURL(mc, MediationConstants.VALUE_XSLT_LIB_EXTENDJSON));
    	}
    	if (configState.isFlexLog) {
        	mc.setProperty(MediationConstants.PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_FLEX_EXT, SSKUtils.getContextualURL(mc, MediationConstants.VALUE_XSLT_LIB_FLEXLOG_EXTENSIONS));
        	mc.setProperty(MediationConstants.PROPERTY_SSK_XSLT_FUNCTION_LIBRARY_FLEX_MSG, SSKUtils.getContextualURL(mc, MediationConstants.VALUE_XSLT_LIB_FLEXLOG_MESSAGES));
    	}
    }
    
    private void configureLaunchParameters(MediationContext mc, LaunchParametersHelper lp) throws Throwable {
    	// This value insulates the scenario where the code is running under AUnit test and the Launch Parameters have not been initialized.
    	// A default state is assumed per LP.
    	boolean isSet = lp.isSet();
    	configureLaunchParameterIntegrationEventWID(mc, lp, isSet);
    	
    	if (!configState.isListenerService) {
    		configureLaunchParameterBooleanType(mc, lp, MediationConstants.LAUNCH_PARAMETER_DEBUG_MODE, MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE, isSet, true, true, false, null);
    		configureLaunchParameterBooleanType(mc, lp, MediationConstants.LAUNCH_PARAMETER_VALIDATION_MODE, MediationConstants.PROPERTY_SSK_IS_VALIDATION_MODE, isSet, false, true, false, null);
    		configureLaunchParameterInstanceType(mc, lp, MediationConstants.LAUNCH_PARAMETER_SOURCE_EVENT_WID, MediationConstants.PROPERTY_SSK_DEBUG_EVENT_WID, "WID", isSet, false, true, null, null);
    		configureLaunchParameterInstanceType(mc, lp, MediationConstants.LAUNCH_PARAMETER_LOG_AGGREGATION_CHAIN_WID, MediationConstants.PROPERTY_SSK_LOG_CHAIN_WID, "WID", isSet, false, true, null, null);
    	}
    }
    
    private void configureIntegrationServices(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
   		configureIntegrationServiceNames(mc);
   		
   		configState.isLogAggService = intsys.isServiceEnabled(sskServiceWorkdayLogAgg);
   		configState.isPrimaryLogService = intsys.isServiceEnabled(sskServicePrimaryLog);
   		configState.isSecondaryLogService = intsys.isServiceEnabled(sskServiceSecondaryLog);
   		configState.isGeneralService = intsys.isServiceEnabled(sskServiceGeneral);
   		configState.isFunctionalService = intsys.isServiceEnabled(sskServiceFunctional);
   		configState.isMessageQueueServiceBasic = intsys.isServiceEnabled(sskServiceMessageQueueBasic);
   		configState.isMessageQueueServiceOauth = intsys.isServiceEnabled(sskServiceMessageQueueOauth);
   		configState.isPrismService = intsys.isServiceEnabled(sskServiceWorkdayPrism);
   		configState.isAdaptiveService = intsys.isServiceEnabled(sskServiceAdaptive);
   		configState.isAmazonService = intsys.isServiceEnabled(sskServiceAmazon);
   		configState.isExtendService = intsys.isServiceEnabled(sskServiceWorkdayExtend);
   		configState.isRestService = intsys.isServiceEnabled(sskServiceWorkdayRest);
   		configState.isApiJwtService = intsys.isServiceEnabled(sskServiceApiJwt);
   		configState.isListenerService = intsys.isServiceEnabled(sskServiceListener);

   		// Log Aggregation Service
    	if (configState.isLogAggService) {
    		configureLogAggregationIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceWorkdayLogAgg));
    	}

    	// Primary Logging Service
    	if (configState.isPrimaryLogService) {
    		configurePrimaryLogIntegrationService(mc, intsys);
    	} else {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				"Unable to complete configuration of the ["+ sskServicePrimaryLog +"] Integration Service.", 
    				new IllegalStateException(String.format(messageRequiredService, sskServicePrimaryLog))); 
    	}

    	// Secondary Logging Service
		mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_IS_ENABLED, configState.isSecondaryLogService);
    	if (configState.isSecondaryLogService) {
    		configureSecondaryLogIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceSecondaryLog));
    	}
    	
    	// General Service
    	if (configState.isGeneralService) {
    		configureGeneralIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceGeneral));
    	}
    	
    	// Functional Service
    	if (configState.isFunctionalService) {
    		configureFunctionalIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceFunctional));
    	}
    	
    	if (configState.isMessageQueueServiceBasic && configState.isMessageQueueServiceOauth) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				"Unable to complete configuration of the SSK Integration Services.", 
    				new IllegalStateException("Both of the [" + sskServiceMessageQueueBasic + "] and [" + sskServiceMessageQueueOauth + "] services are defined.  Workday Message Queue API functions in SSK only use one of these services - the other should be deleted from the Workday-In.  If you are not using Workday Message Queue API services at all, please delete both services.  If the Messasge Queue will be authenticated using Basic Auth, then keep the [" + sskServiceMessageQueueBasic + "] service.  Otherwise, if using OAuth, then keep the [" + sskServiceMessageQueueOauth + "] service.")); 
    	} else {
        	// Message Queue Service - Basic Auth
    		if (configState.isMessageQueueServiceBasic) {
    			configureMessageQueueIntegrationServiceBasicAuth(mc, intsys);
        	} else if (!configState.isMessageQueueServiceOauth) {
        		log.info(String.format(messageOptionalService, sskServiceMessageQueueBasic));
    		}
    		
        	// Message Queue Service - OAuth
    		if (configState.isMessageQueueServiceOauth) {
        		configureMessageQueueIntegrationServiceOAuth(mc, intsys);
        	} else if (!configState.isMessageQueueServiceBasic) {
        		log.info(String.format(messageOptionalService, sskServiceMessageQueueOauth));
    		}
    	}
    	
    	// PRISM Service
    	if (configState.isPrismService) {
    		configurePrismIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceWorkdayPrism));
    	}
    	
    	// Adaptive Service
    	if (configState.isAdaptiveService) {
    		configureAdaptiveIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceAdaptive));
    	}
    	
    	// Amazon Service
    	if (configState.isAmazonService) {
    		configureAmazonIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceAmazon));
    	}
    	
    	// API JWT Service
    	if (configState.isApiJwtService) {
    		configureJsonWebTokenIntegrationService(mc, intsys);
    	} else {
    		log.info(String.format(messageOptionalService, sskServiceApiJwt));
    	}
    	
    	// Workday Extend + Workday REST
    	if (configState.isExtendService && configState.isRestService) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				"Unable to complete configuration of the SSK Integration Services.", 
    				new IllegalStateException("Both of the [" + sskServiceWorkdayExtend + "] and [" + sskServiceWorkdayRest + "] services are defined.  Workday REST functions in SSK only use one of these services - the other should be deleted from the Workday-In.  If you are not using Workday REST services at all, please delete both services.  If this integration is a part of a Workday Extend App, then keep the [" + sskServiceWorkdayExtend + "] service.  Otherwise, if not using Workday Extend, then keep the [" + sskServiceWorkdayRest + "] service.")); 
    	} else {
	    	if (configState.isExtendService) {
	    		configureWorkdayExtendIntegrationService(mc, intsys);
	        	mc.setProperty(MediationConstants.PROPERTY_SSK_REST_PROVIDER, MediationConstants.VALUE_REST_PROVIDER_EXTEND);
	    	} else if (configState.isRestService) {
	    		log.info("The '" + sskServiceWorkdayExtend + "' service has been removed from the Workday-In.  The SSK Framework will use the '" + sskServiceWorkdayRest + "' service for configuration.");
	    	} else {
	    		log.info(String.format(messageOptionalService, sskServiceWorkdayExtend));
	    	}

	    	if (configState.isRestService) {
	    		configureWorkdayRestIntegrationService(mc, intsys);
	        	mc.setProperty(MediationConstants.PROPERTY_SSK_REST_PROVIDER, MediationConstants.VALUE_REST_PROVIDER_TENANT);
	    	} else if (configState.isExtendService) {
	    		log.info("The '" + sskServiceWorkdayRest + "' service has been removed from the Workday-In.  The SSK Framework will use the '" + sskServiceWorkdayExtend + "' service for configuration.");
	    	} else {
	    		log.info(String.format(messageOptionalService, sskServiceWorkdayRest));
	    	}
    	}
    }
    
    private void configureIntegrationServiceNames(MediationContext mc) throws Throwable {
    	Object overrideProperty = null;
    	String overrideName = null;
    	
    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_GENERAL)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_GENERAL);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceGeneral = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceGeneral;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_FUNCTIONAL)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_FUNCTIONAL);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceFunctional = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceFunctional;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_BASIC)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_BASIC);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceMessageQueueBasic = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceMessageQueueBasic;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_OAUTH)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_MESSAGE_QUEUE_OAUTH);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceMessageQueueOauth = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceMessageQueueOauth;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_PRIMARY_LOG)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_PRIMARY_LOG);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServicePrimaryLog = StringUtils.isNotBlank(overrideName) ? overrideName : sskServicePrimaryLog;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_SECONDARY_LOG)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_SECONDARY_LOG);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceSecondaryLog = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceSecondaryLog;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_EXTEND)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_EXTEND);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceWorkdayExtend = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceWorkdayExtend;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_REST)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_REST);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceWorkdayRest = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceWorkdayRest;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_PRISM)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_PRISM);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceWorkdayPrism = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceWorkdayPrism;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_ADAPTIVE)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_ADAPTIVE);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceAdaptive = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceAdaptive;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_AMAZON)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_AMAZON);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceAmazon = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceAmazon;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_LOGAGG)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_WORKDAY_LOGAGG);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceWorkdayLogAgg = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceWorkdayLogAgg;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_API_JWT)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_API_JWT);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceApiJwt = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceApiJwt;
    		}
    	}

    	if (mc.containsProperty(MediationConstants.PROPERTY_SSK_SERVICE_LISTENER)) {
    		overrideProperty = mc.getProperty(MediationConstants.PROPERTY_SSK_SERVICE_LISTENER);
    		if (overrideProperty != null) {
    			overrideName = (String)overrideProperty;
    			sskServiceListener = StringUtils.isNotBlank(overrideName) ? overrideName : sskServiceListener;
    		}
    	}
    }
    
    private void configureLogAggregationIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	CallbackHandler primaryHandler = new CallbackHandler() {
			@SuppressWarnings("unchecked")
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				if (value != null) {
					List<String> valueAsList = (List<String>)value;
					if (valueAsList.size() > 1) {
						throw new IllegalArgumentException("The " + MediationConstants.ATTRIBUTE_AGGREGATION_SYSTEM + " integration attribute type allows for multi-instance assignment of Document Tags.  However, the related SSK feature expects a single Document Tag that uniquely identifies the log's files.  Please update the attribute to use a single, unique Document Tag for the log.");
					}
				}
			}
		};
    	CallbackHandler secondaryHandler = new CallbackHandler() {
			@SuppressWarnings("unchecked")
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				if (value != null) {
					List<String> valueAsList = (List<String>)value;
					if (valueAsList.size() > 1) {
						throw new IllegalArgumentException("The " + MediationConstants.ATTRIBUTE_AGGREGATION_SYSTEM + " integration attribute type allows for multi-instance assignment of Document Tags.  However, the related SSK feature expects a single Document Tag that uniquely identifies the log's files.  Please update the attribute to use a single, unique Document Tag for the log.");
					}
				}
			}
		};
    	configureIntegrationAttributeInstanceType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_AGGREGATION_SYSTEM, MediationConstants.PROPERTY_SSK_LOGAGG_SYSTEM, "Integration_System_ID", true, true, null, null);
    	configState.isPrimaryAggregation = configureIntegrationAttributeInstanceListType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_AGGREGATION_PRIMARY_TAG, MediationConstants.PROPERTY_SSK_PRIMARY_LOG_AGGREGATION_TAG, "Document_Tag_Name", false, true, primaryHandler);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_AGGREGATION_PRIMARY_TAB, MediationConstants.PROPERTY_SSK_PRIMARY_LOG_AGGREGATION_TAB_NAME, false, true, configState.isPrimaryAggregation ? StringUtils.substringBefore(intsys.getName(), "_") : null, null);
    	configState.isSecondaryAggregation = configureIntegrationAttributeInstanceListType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_AGGREGATION_SECONDARY_TAG, MediationConstants.PROPERTY_SSK_SECONDARY_LOG_AGGREGATION_TAG, "Document_Tag_Name", false, true, secondaryHandler);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_AGGREGATION_SECONDARY_TAB, MediationConstants.PROPERTY_SSK_SECONDARY_LOG_AGGREGATION_TAB_NAME, false, true, configState.isSecondaryAggregation ? StringUtils.substringBefore(intsys.getName(), "_") : null, null);
    	configureIntegrationAttributeBooleanType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_AGGREGATION_WARN_NO_LOGS, MediationConstants.PROPERTY_SSK_LOGAGG_WARN_NO_LOGS, false, true, false, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_LOG_FILENAME, MediationConstants.PROPERTY_SSK_LOGAGG_FILENAME, false, true, null, null);
    	configureIntegrationAttributeInstanceListType(mc, intsys, sskServiceWorkdayLogAgg, MediationConstants.ATTRIBUTE_DOCUMENT_DELIVERY_RECIPIENTS, MediationConstants.PROPERTY_SSK_LOGAGG_RECIPIENTS, "WID", false, true, null);
    }
    
    private void configurePrimaryLogIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeStringType(mc, intsys, sskServicePrimaryLog, MediationConstants.ATTRIBUTE_LOG_FILENAME, MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FILENAME, true, true, "Log", null);
    	configureIntegrationAttributeDayDurationType(mc, intsys, sskServicePrimaryLog, MediationConstants.ATTRIBUTE_LOG_RETENTION, MediationConstants.PROPERTY_SSK_PRIMARY_LOG_RETENTION, true, true, 30, null);
    	configureIntegrationAttributeIntegerType(mc, intsys, sskServicePrimaryLog, MediationConstants.ATTRIBUTE_LOG_MAX_SIZE, MediationConstants.PROPERTY_SSK_PRIMARY_LOG_MAX_SIZE, true, true, 0, null);
    	if (configState.isPrimaryAggregation) {
    		mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FORMAT, MediationConstants.PROPERTY_SSK_CLOUD_LOG_FORMAT_CSV);
    	} else {
        	configureIntegrationAttributeStringType(mc, intsys, sskServicePrimaryLog, MediationConstants.ATTRIBUTE_LOG_FORMAT, MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FORMAT, true, true, MediationConstants.PROPERTY_SSK_CLOUD_LOG_FORMAT_HTML, null);
    	}
    	
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_COUNT_BY_FILE, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_COUNT_DEBUG, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_COUNT_ERROR, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_COUNT_CRITICAL, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_COUNT_INFO, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_COUNT_TOTAL, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_COUNT_WARN, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_PRIMARY_LOG_FILES_STORED, 0);
    }
    
    private void configureSecondaryLogIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceSecondaryLog, MediationConstants.ATTRIBUTE_LOG_FILENAME, MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FILENAME, true, true, "SecondaryLog", null);
    	configureIntegrationAttributeDayDurationType(mc, intsys, sskServiceSecondaryLog, MediationConstants.ATTRIBUTE_LOG_RETENTION, MediationConstants.PROPERTY_SSK_SECONDARY_LOG_RETENTION, true, true, 30, null);
    	configureIntegrationAttributeIntegerType(mc, intsys, sskServiceSecondaryLog, MediationConstants.ATTRIBUTE_LOG_MAX_SIZE, MediationConstants.PROPERTY_SSK_SECONDARY_LOG_MAX_SIZE, true, true, 0, null);
    	configureIntegrationAttributeBooleanType(mc, intsys, sskServiceSecondaryLog, MediationConstants.ATTRIBUTE_LOG_NO_STATUS, MediationConstants.PROPERTY_SSK_SECONDARY_LOG_NO_STATUS, false, true, false, null);
    	if (configState.isSecondaryAggregation) {
    		mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FORMAT, MediationConstants.PROPERTY_SSK_CLOUD_LOG_FORMAT_CSV);
    	} else {
        	configureIntegrationAttributeStringType(mc, intsys, sskServiceSecondaryLog, MediationConstants.ATTRIBUTE_LOG_FORMAT, MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FORMAT, true, true, MediationConstants.PROPERTY_SSK_CLOUD_LOG_FORMAT_HTML, null);
    	}
    	
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_COUNT_BY_FILE, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_COUNT_DEBUG, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_COUNT_ERROR, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_COUNT_CRITICAL, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_COUNT_INFO, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_COUNT_TOTAL, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_COUNT_WARN, 0);
    	mc.setProperty(MediationConstants.PROPERTY_SSK_SECONDARY_LOG_FILES_STORED, 0);
    }
    
    private void configureGeneralIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureGeneralIsFlexLog(mc, intsys);
    	
    	configureIntegrationAttributeDayDurationType(mc, intsys, sskServiceGeneral, MediationConstants.ATTRIBUTE_DOCUMENT_RETENTION, MediationConstants.PROPERTY_SSK_DOCUMENT_RETENTION_PERIOD, false, true, 30, null);
    	
    	if (configState.isListenerService) {
    		configureIntegrationAttributeBooleanType(mc, intsys, sskServiceGeneral, MediationConstants.ATTRIBUTE_DEBUG_MODE_LISTENER_SERVICE, MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE, true, true, false, null);
    		configureIntegrationAttributeBooleanType(mc, intsys, sskServiceGeneral, MediationConstants.ATTRIBUTE_VALIDATION_MODE_LISTENER_SERVICE, MediationConstants.PROPERTY_SSK_IS_VALIDATION_MODE, true, true, false, null);
    	}
    }
    
    private void configureFunctionalIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceFunctional, MediationConstants.ATTRIBUTE_DOCUMENT_RETRIEVAL_TAG_TYPE, MediationConstants.PROPERTY_SSK_RETRIEVAL_DOCUMENT_TAG_TYPE, false, true, MediationConstants.PROPERTY_SSK_RETRIEVAL_MATCH_ALL, null);
    	configureIntegrationAttributeInstanceListType(mc, intsys, sskServiceFunctional, MediationConstants.ATTRIBUTE_DOCUMENT_RETRIEVAL_TAG, MediationConstants.PROPERTY_SSK_RETRIEVAL_DOCUMENT_TAG, "WID", false, true, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceFunctional, MediationConstants.ATTRIBUTE_DOCUMENT_OUTPUT_FILENAME, MediationConstants.PROPERTY_SSK_OUTPUT_FILENAME, false, true, "INT_Results.txt", null);
    	configureIntegrationAttributeInstanceListType(mc, intsys, sskServiceFunctional, MediationConstants.ATTRIBUTE_DOCUMENT_DELIVERY_TAG, MediationConstants.PROPERTY_SSK_DELIVERY_DOCUMENT_TAG, "Document_Tag_Name", false, true, null);
    	configureIntegrationAttributeInstanceType(mc, intsys, sskServiceFunctional, MediationConstants.ATTRIBUTE_DOCUMENT_OUTPUT_SEQGEN, MediationConstants.PROPERTY_SSK_OUTPUT_SEQGEN, "Sequence_Generator_ID", false, true, null, null);
    	configureIntegrationAttributeInstanceListType(mc, intsys, sskServiceFunctional, MediationConstants.ATTRIBUTE_DOCUMENT_DELIVERY_RECIPIENTS, MediationConstants.PROPERTY_SSK_DELIVERY_RECIPIENTS, "WID", false, true, null);
    }
    
    private void configureMessageQueueIntegrationServiceBasicAuth(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	CallbackHandler handler = new CallbackHandler() {
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				mc.setProperty(MediationConstants.PROPERTY_SSK_QUEUE_TENANT, value);
				initializedAttributesAndParameters.add(MediationConstants.PROPERTY_SSK_QUEUE_TENANT);
			}
		};
		
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueBasic, MediationConstants.ATTRIBUTE_QUEUE_ENDPOINT, MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueBasic, MediationConstants.ATTRIBUTE_QUEUE_NAME, MediationConstants.PROPERTY_SSK_QUEUE_NAME, true, true, null, null);

    	configureIntegrationAttributeTenantedUsernameType(mc, intsys, sskServiceMessageQueueBasic, MediationConstants.ATTRIBUTE_QUEUE_USERNAME, MediationConstants.PROPERTY_SSK_QUEUE_USERNAME, true, true, null, handler);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueBasic, MediationConstants.ATTRIBUTE_QUEUE_PASSWORD, MediationConstants.PROPERTY_SSK_QUEUE_PASSWORD, true, false, null, null);
    }
    
    private void configureMessageQueueIntegrationServiceOAuth(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueOauth, MediationConstants.ATTRIBUTE_QUEUE_ENDPOINT, MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueOauth, MediationConstants.ATTRIBUTE_QUEUE_NAME, MediationConstants.PROPERTY_SSK_QUEUE_NAME, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueOauth, MediationConstants.ATTRIBUTE_QUEUE_TENANT, MediationConstants.PROPERTY_SSK_QUEUE_TENANT, false, true, getTenantName(mc), null);

    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueOauth, MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT, MediationConstants.PROPERTY_SSK_QUEUE_ENDPOINT_TOKEN, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueOauth, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID, MediationConstants.PROPERTY_SSK_QUEUE_CLIENT_ID, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueOauth, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET, MediationConstants.PROPERTY_SSK_QUEUE_CLIENT_SECRET, true, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceMessageQueueOauth, MediationConstants.ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN, MediationConstants.PROPERTY_SSK_QUEUE_REFRESH_TOKEN, true, false, null, null);
    }
    
    private void configureWorkdayExtendIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	CallbackHandler handlerSandbox = new CallbackHandler() {
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				configState.isExtendSandbox = (value == null) ? false : (Boolean)value;
			}
		};
    	
    	CallbackHandler handlerTenant = new CallbackHandler() {
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				if (configState.isExtendSandbox && !value.toString().toLowerCase().endsWith("-sb")) {
	        		throw new IllegalStateException(String.format(messagePropertyValidationError, MediationConstants.ATTRIBUTE_EXTEND_REST_TENANT_ALIAS, sskServiceWorkdayExtend, "The "+ MediationConstants.ATTRIBUTE_EXTEND_REST_TENANT_ALIAS +" value must be suffixed with \"-sb\" to differentiate Sandbox from Production tenant aliases when the "+ MediationConstants.ATTRIBUTE_EXTEND_REST_SANDBOX +" Integration Attribute is set to true for the environment."));
				}
				mc.removeProperty(MediationConstants.PROPERTY_SSK_REST_IS_SANDBOX);
			}
		};
    	
		configureIntegrationAttributeBooleanType(mc, intsys, sskServiceWorkdayExtend, MediationConstants.ATTRIBUTE_EXTEND_REST_SANDBOX, MediationConstants.PROPERTY_SSK_REST_IS_SANDBOX, true, false, false, handlerSandbox);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayExtend, MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT, MediationConstants.PROPERTY_SSK_REST_ENDPOINT_TOKEN, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayExtend, MediationConstants.ATTRIBUTE_EXTEND_REST_GATEWAY_ENDPOINT, MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayExtend, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID, MediationConstants.PROPERTY_SSK_REST_CLIENT_ID, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayExtend, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET, MediationConstants.PROPERTY_SSK_REST_CLIENT_SECRET, true, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayExtend, MediationConstants.ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN, MediationConstants.PROPERTY_SSK_REST_REFRESH_TOKEN, false, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayExtend, MediationConstants.ATTRIBUTE_EXTEND_REST_TENANT_ALIAS, MediationConstants.PROPERTY_SSK_REST_TENANT_ALIAS, true, true, (String)mc.getProperty(MediationConstants.STUDIO_PROPERTY_TENANT_ID), handlerTenant);
    }
    
    private void configureWorkdayRestIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeTenantContextualizedStringType(mc, intsys, sskServiceWorkdayRest, MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT, MediationConstants.PROPERTY_SSK_REST_ENDPOINT_TOKEN, true, true, null, null);
    	configureIntegrationAttributeTenantContextualizedStringType(mc, intsys, sskServiceWorkdayRest, MediationConstants.ATTRIBUTE_EXTEND_REST_API_ENDPOINT, MediationConstants.PROPERTY_SSK_REST_ENDPOINT_API, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayRest, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID, MediationConstants.PROPERTY_SSK_REST_CLIENT_ID, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayRest, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET, MediationConstants.PROPERTY_SSK_REST_CLIENT_SECRET, true, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayRest, MediationConstants.ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN, MediationConstants.PROPERTY_SSK_REST_REFRESH_TOKEN, true, false, null, null);
    }
    
    private void configurePrismIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeTenantContextualizedStringType(mc, intsys, sskServiceWorkdayPrism, MediationConstants.ATTRIBUTE_EXTEND_REST_TOKEN_ENDPOINT, MediationConstants.PROPERTY_SSK_PRISM_ENDPOINT_TOKEN, true, true, null, null);
    	configureIntegrationAttributeTenantContextualizedStringType(mc, intsys, sskServiceWorkdayPrism, MediationConstants.ATTRIBUTE_EXTEND_REST_API_ENDPOINT, MediationConstants.PROPERTY_SSK_PRISM_ENDPOINT_API, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayPrism, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID, MediationConstants.PROPERTY_SSK_PRISM_CLIENT_ID, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayPrism, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET, MediationConstants.PROPERTY_SSK_PRISM_CLIENT_SECRET, true, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceWorkdayPrism, MediationConstants.ATTRIBUTE_EXTEND_REST_REFRESH_TOKEN, MediationConstants.PROPERTY_SSK_PRISM_REFRESH_TOKEN, true, false, null, null);
    }
    
    private void configureAdaptiveIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	CallbackHandler handler = new CallbackHandler() {
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				configState.isAdaptiveUserSync = (value == null) ? false : (Boolean)value;
			}
		};
		
		configureIntegrationAttributeBooleanType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_USER_SYNC, MediationConstants.PROPERTY_SSK_ADAPTIVE_USER_SYNC, true, true, false, handler);
		configureIntegrationAttributeStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_INSTANCE_CODE, MediationConstants.PROPERTY_SSK_ADAPTIVE_INSTANCE_CODE, true, true, null, null);
		configureIntegrationAttributeStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_API_ENDPOINT, MediationConstants.PROPERTY_SSK_ADAPTIVE_ENDPOINT_API, true, true, null, null);
    	
    	if (configState.isAdaptiveUserSync) {
        	configureIntegrationAttributeTenantContextualizedStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_CLIENT_TOKEN_ENDPOINT, MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_ENDPOINT_TOKEN, true, true, null, null);
        	configureIntegrationAttributeTenantContextualizedStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_ADAPTIVE_TOKEN_ENDPOINT, MediationConstants.PROPERTY_SSK_ADAPTIVE_ADAPTIVE_ENDPOINT_TOKEN, true, true, null, null);
        	configureIntegrationAttributeStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_ID, MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_ID, true, true, null, null);
        	configureIntegrationAttributeStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_EXTEND_REST_CLIENT_SECRET, MediationConstants.PROPERTY_SSK_ADAPTIVE_CLIENT_SECRET, true, false, null, null);
        	configureIntegrationAttributeStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_REFRESH_TOKEN, MediationConstants.PROPERTY_SSK_ADAPTIVE_REFRESH_TOKEN, true, false, null, null);
    	} else {
    		configureIntegrationAttributeStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_USERNAME, MediationConstants.PROPERTY_SSK_ADAPTIVE_USERNAME, true, true, null, null);
    		configureIntegrationAttributeStringType(mc, intsys, sskServiceAdaptive, MediationConstants.ATTRIBUTE_ADAPTIVE_PASSWORD, MediationConstants.PROPERTY_SSK_ADAPTIVE_PASSWORD, true, false, null, null);
    	}
    }
    
    private void configureAmazonIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceAmazon, MediationConstants.ATTRIBUTE_AMAZON_REGION, MediationConstants.PROPERTY_SSK_AMAZON_REGION, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceAmazon, MediationConstants.ATTRIBUTE_AMAZON_ACCESS_KEY, MediationConstants.PROPERTY_SSK_AMAZON_ACCESS_KEY, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceAmazon, MediationConstants.ATTRIBUTE_AMAZON_SECRET_KEY, MediationConstants.PROPERTY_SSK_AMAZON_SECRET_KEY, true, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceAmazon, MediationConstants.ATTRIBUTE_AMAZON_S3_BUCKET, MediationConstants.PROPERTY_SSK_AMAZON_S3_BUCKET, false, true, null, null);
    }
    
    private void configureJsonWebTokenIntegrationService(MediationContext mc, ParsedIntegrationSystems intsys) throws Throwable {
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_EXTEND_REST_API_ENDPOINT, MediationConstants.PROPERTY_SSK_JWT_API_ENDPOINT, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_ENDPOINT, MediationConstants.PROPERTY_SSK_JWT_TOKEN_ENDPOINT, true, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_KEY_FILE, MediationConstants.PROPERTY_SSK_JWT_KEY_FILE, false, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_KEY_PASSWORD, MediationConstants.PROPERTY_SSK_JWT_KEY_PASSWORD, false, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_KEY_ALIAS, MediationConstants.PROPERTY_SSK_JWT_KEY_ALIAS, false, true, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_KEY_ALIAS_PASSWORD, MediationConstants.PROPERTY_SSK_JWT_KEY_ALIAS_PASSWORD, false, false, null, null);
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_PKCS8_ALIAS, MediationConstants.PROPERTY_SSK_JWT_PKCS8_ALIAS, false, true, null, new CallbackHandler() {
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				boolean isJKS = isJavaKeystore(mc);
				boolean isPKCS8 = isPkcs8File(value);
				
				if (isJKS && isPKCS8) {
					throw new IllegalArgumentException(String.format(messageServiceAttributeValidationError, "Incompatible Attributes are set.  Either all three of the "+ MediationConstants.PROPERTY_SSK_JWT_KEY_FILE +", "+ MediationConstants.PROPERTY_SSK_JWT_KEY_PASSWORD +", "+ MediationConstants.PROPERTY_SSK_JWT_KEY_ALIAS +", attributes are set indicating use of a Java Keystore file, or the "+ MediationConstants.PROPERTY_SSK_JWT_PKCS8_ALIAS +" attribute is set to use an embedded RSA key file, but not both."));
				} else if (!(isJKS || isPKCS8)) {
					throw new IllegalArgumentException(String.format(messageServiceAttributeValidationError, "Attributes are not fully configured.  When using a Java Keystore file, then all three of the "+ MediationConstants.PROPERTY_SSK_JWT_KEY_FILE +", "+ MediationConstants.PROPERTY_SSK_JWT_KEY_PASSWORD +", "+ MediationConstants.PROPERTY_SSK_JWT_KEY_ALIAS +", attributes must be set.  Alternatively, if using an embedded RSA key file, then the "+ MediationConstants.PROPERTY_SSK_JWT_PKCS8_ALIAS +" attribute must be set."));
				}
			}
			private boolean isJavaKeystore(MediationContext mc) throws Exception {
				Object jks = mc.getProperty(MediationConstants.PROPERTY_SSK_JWT_KEY_FILE);
				Object pass = mc.getProperty(MediationConstants.PROPERTY_SSK_JWT_KEY_PASSWORD);
				Object alias = mc.getProperty(MediationConstants.PROPERTY_SSK_JWT_KEY_ALIAS);
				return (jks != null) && (pass != null) && (alias != null);
			}
			private boolean isPkcs8File(Object value) throws Exception {
				return value != null;
			}
		});
    	configureIntegrationAttributeBooleanType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_KEY_FORMAT, MediationConstants.PROPERTY_SSK_JWT_TEMP_FORMAT, false, true, false, new CallbackHandler() {
			@Override
			public void doAction(MediationContext mc, Object value) throws Exception {
				mc.removeProperty(MediationConstants.PROPERTY_SSK_JWT_TEMP_FORMAT);
				boolean isPKCS12 = Boolean.valueOf(String.valueOf(value)).booleanValue();
				if (isPKCS12) {
					mc.setProperty(MediationConstants.PROPERTY_SSK_JWT_KEY_FORMAT, "PKCS12");
				} else {
					mc.setProperty(MediationConstants.PROPERTY_SSK_JWT_KEY_FORMAT, "JKS");
				}
			}
		});
    	configureIntegrationAttributeStringType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_TIMEZONE, MediationConstants.PROPERTY_SSK_JWT_TIMEZONE, false, true, "America/Los_Angeles", null);
    	configureIntegrationAttributeIntegerType(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_JWT_EXPIRES, MediationConstants.PROPERTY_SSK_JWT_EXPIRES, false, true, 3600, null);
    	
    	configureIntegrationMap(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_MAP_JWT_CLAIMS, MediationConstants.PROPERTY_SSK_JWT_CLAIMS, true, true, null, null, null);
    	configureIntegrationMap(mc, intsys, sskServiceApiJwt, MediationConstants.ATTRIBUTE_MAP_JWT_FILE_ALIASES, MediationConstants.PROPERTY_SSK_JWT_FILE_ALIASES, true, true, null, null, null);
    }
    
    // Customized initialization methods that deviate from pattern-ized versions below
    private String configureLaunchParameterIntegrationEventWID(MediationContext mc, LaunchParametersHelper lp, boolean isSet) throws Throwable {
    	String returnValue = null;
    	try {
    		if (isSet) {
    			returnValue = lp.getIntegrationEventWID();
		    	mc.setProperty(MediationConstants.PROPERTY_SSK_EVENT_WID, returnValue);
	    		initializedAttributesAndParameters.add(MediationConstants.PROPERTY_SSK_EVENT_WID);
    		} else if (!mc.containsProperty(MediationConstants.PROPERTY_SSK_EVENT_WID)) {
	    		mc.setProperty(MediationConstants.PROPERTY_SSK_EVENT_WID, returnValue);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				"Unable to configure the '"+ MediationConstants.PROPERTY_SSK_EVENT_WID +"' property.", 
    				xcpn); 
    	}
    	return returnValue;
    }

    private void configureGeneralIsFlexLog(MediationContext mc, ParsedIntegrationSystems intsys) {
		if (intsys.integrationAttributeExists(sskServiceGeneral, MediationConstants.ATTRIBUTE_ENABLE_FLEXLOG)) {
			configState.isFlexLog = intsys.getAttributeAsBoolean(sskServiceGeneral, MediationConstants.ATTRIBUTE_ENABLE_FLEXLOG, true);
    	}
    }

    // Pattern-ized Launch Parameter initialization methods
    private boolean configureLaunchParameterBooleanType(MediationContext mc, LaunchParametersHelper lp, String source, String target, boolean isSet, boolean isRequired, boolean isDebugTracked, boolean defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	Boolean value = null;
    	
    	try {
    		if (isSet) {
	        	if (lp.exists(source)) {
	        		value = ContextUtils.parseXmlBoolean(lp.getSimpleData(source));
	            	mc.setProperty(target, value);
	            	isValueSet = true;
	        	} else if (isRequired) {
	        		throw new IllegalStateException(String.format(messageRequiredLaunchParameter, source, target));
	        	}
    		} else if (!mc.containsProperty(target)) {
    			value = Boolean.valueOf(defaultValue);
	    		mc.setProperty(target, value);
            	isValueSet = true;
        		log.info(String.format(messageOptionalLaunchParameterDefaulted, source, target, String.valueOf(value)));
    		}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }
    
    //viable method, but removed from SSK implementation because not needed except for specific solutions
//    private boolean configureLaunchParameterStringType(MediationContext mc, LaunchParametersHelper lp, String source, String target, boolean isSet, boolean isRequired, boolean isDebugTracked, String defaultValue, CallbackHandler callback) throws Throwable {
//    	boolean isValueSet = false;
//    	String value = null;
//    	
//    	try {
//    		if (isSet) {
//	        	if (lp.exists(source)) {
//	        		value = lp.getSimpleData(source);
//	            	mc.setProperty(target, value);
//	            	isValueSet = true;
//	        	} else if (isRequired) {
//	        		throw new IllegalStateException(String.format(messageRequiredLaunchParameter, source, target));
//	        	}
//    		} else if (!mc.containsProperty(target)) {
//    			value = defaultValue;
//	    		mc.setProperty(target, value);
//            	isValueSet = true;
//        		log.info(String.format(messageOptionalLaunchParameterDefaulted, source, target, value));
//    		}
//
//    		if (isDebugTracked) {
//	        	initializedAttributesAndParameters.add(target);
//        	}
//    		
//    		if (callback != null && isValueSet) {
//    			callback.doAction(mc, value);
//    		}
//    	} catch (Throwable xcpn) {
//    		SSKUtils.logErrorAndThrowRuntimeException(
//    				log, 
//    				String.format(messagePropertyInitializeError, target), 
//    				xcpn); 
//    	}
//    	return isValueSet;
//    }
    
    private boolean configureLaunchParameterInstanceType(MediationContext mc, LaunchParametersHelper lp, String source, String target, String referenceType, boolean isSet, boolean isRequired, boolean isDebugTracked, String defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	String value = null;

    	try {
    		if (isSet) {
	        	if (lp.exists(source)) {
	        		value = lp.getReferenceData(source, referenceType);
	    			if (com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
	    				if (defaultValue != null) {
	    	        		value = defaultValue;
	    		    		mc.setProperty(target, value);
	    	            	isValueSet = true;
	    	        		log.info(String.format(messageOptionalLaunchParameterDefaulted, source, target, value));
	    	        	} else {
	    	        		log.info(String.format(messageOptionalLaunchParameterSkipped, source, target));
	    	        	}
	    			} else {
		            	mc.setProperty(target, value);
		            	isValueSet = true;
	    			}
	        	} else if (isRequired) {
	        		throw new IllegalStateException(String.format(messageRequiredLaunchParameter, source, target));
	        	} else {
	        		log.info(String.format(messageOptionalLaunchParameterSkipped, source, target));
	        	}
    		} else if (!mc.containsProperty(target)) {
        		value = defaultValue;
	    		mc.setProperty(target, value);
            	isValueSet = true;
        		log.info(String.format(messageOptionalLaunchParameterDefaulted, source, target, value));
    		}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    // Pattern-ized Integration Attribute initialization methods
    private boolean configureIntegrationAttributeBooleanType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequired, boolean isDebugTracked, boolean defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	Boolean value = null;

    	try {
    		if (intsys.integrationAttributeExists(service, source)) {
        		value = intsys.getAttributeAsBoolean(service, source, false);
        		if (value == null) {
            		value = Boolean.valueOf(defaultValue);
            		log.info(String.format(messageOptionalAttributeDefaulted, service, source, target, String.valueOf(value)));
        		}
	        	mc.setProperty(target, value);
            	isValueSet = true;
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
	    	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    private boolean configureIntegrationAttributeStringType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequired, boolean isDebugTracked, String defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	String value = null;

    	try {
    		if (intsys.integrationAttributeExists(service, source)) {
    			value = intsys.getAttribute(service, source);
    			if (com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
    				if (defaultValue != null) {
    	        		value = defaultValue;
    	        		log.info(String.format(messageOptionalAttributeDefaulted, service, source, target, value));
    	        	} else {
    	        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
    				}
    			}
    			if (!com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
		        	mc.setProperty(target, value);
	            	isValueSet = true;
    			}
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
        	} else {
        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
	    	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    private boolean configureIntegrationAttributeTenantContextualizedStringType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequired, boolean isDebugTracked, String defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	String value = null;

    	try {
    		if (intsys.integrationAttributeExists(service, source)) {
    			value = contextualizeTenant(mc, intsys, service, source);
    			if (com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
    				if (defaultValue != null) {
    	        		value = defaultValue;
    	        		log.info(String.format(messageOptionalAttributeDefaulted, service, source, target, value));
    	        	} else {
    	        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
    				}
    			}
    			if (!com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
		        	mc.setProperty(target, value);
	            	isValueSet = true;
    			}
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
        	} else {
        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
	    	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }
    
    private boolean configureIntegrationAttributeInstanceType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, String referenceType, boolean isRequired, boolean isDebugTracked, String defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	String value = null;

    	try {
        	if (intsys.integrationAttributeExists(service, source)) {
            	value = intsys.getAttributeReferenceData(service, source, referenceType);
    			if (com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
    				if (defaultValue != null) {
    	        		value = defaultValue;
    	        		log.info(String.format(messageOptionalAttributeDefaulted, service, source, target, value));
    	        	} else {
    	        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
    				}
    			}
    			if (!com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
		        	mc.setProperty(target, value);
	            	isValueSet = true;
    			}
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
        	} else {
        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
        	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    private boolean configureIntegrationAttributeInstanceListType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, String referenceType, boolean isRequired, boolean isDebugTracked, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	List<String> value = null;

    	try {
        	if (intsys.integrationAttributeExists(service, source)) {
        		value = intsys.getAttributeReferenceDataList(service, source, referenceType);
        		isValueSet = CollectionUtils.isNotEmpty(value);
        				
            	mc.setProperty(target, isValueSet ? value : null);
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
        	} else {
        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
        	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    private boolean configureIntegrationAttributeDayDurationType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequired, boolean isDebugTracked, int defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	String value = null;

    	try {
    		if (intsys.integrationAttributeExists(service, source)) {
    			value = intsys.getAttribute(service, source);
    			if (com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
        			value = "P" + String.valueOf(defaultValue) + "D";
            		log.info(String.format(messageOptionalAttributeDefaulted, service, source, target, value));
    			} else {
    				value = "P" + value + "D";
    			}
	        	mc.setProperty(target, value);
            	isValueSet = true;
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
	    	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    private boolean configureIntegrationAttributeIntegerType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequired, boolean isDebugTracked, int defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	Integer value = null;

    	try {
    		if (intsys.integrationAttributeExists(service, source)) {
    			String s = intsys.getAttribute(service, source);
    			value = (s == null ? Integer.valueOf(defaultValue) : Integer.valueOf(s));
	        	mc.setProperty(target, value);
            	isValueSet = true;
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
        	} else {
        		value = Integer.valueOf(defaultValue);
	    		mc.setProperty(target, value);
            	isValueSet = true;
        		log.info(String.format(messageOptionalAttributeDefaulted, service, source, target, String.valueOf(value)));
	    	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, value);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    private boolean configureIntegrationAttributeTenantedUsernameType(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequired, boolean isDebugTracked, String defaultValue, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;
    	String value = null;
    	String tenant = null;

    	try {
    		if (intsys.integrationAttributeExists(service, source)) {
    			value = intsys.getAttribute(service, source);
    			if (com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
    				if (defaultValue != null) {
    	        		value = defaultValue;
    	        		log.info(String.format(messageOptionalAttributeDefaulted, service, source, target, value));
    	        	} else {
    	        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
    				}
    			}
    			if (!com.workday.custom.intIcscAllowances.StringUtils.isEmpty(value)) {
        			if (StringUtils.contains(value, "@")) {
            			tenant = StringUtils.substringAfter(value, "@");
        			} else {
            			tenant = getTenantName(mc);
            			value = value + "@" + tenant;
        			}
        			mc.setProperty(target, value);
                	isValueSet = true;
    			}
        	} else if (isRequired) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
        	} else {
        		log.info(String.format(messageOptionalAttributeSkipped, service, source, target));
	    	}

    		if (isDebugTracked) {
	        	initializedAttributesAndParameters.add(target);
        	}
    		
    		if (callback != null && isValueSet) {
    			callback.doAction(mc, tenant);
    		}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }

    private String getTenantName(MediationContext mc) throws Exception {
    	return (String)mc.getProperty(MediationConstants.STUDIO_PROPERTY_TENANT_ID);
    }

    private boolean configureIntegrationMap(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequiredNoDefault, boolean isDebugTracked, MapInitializationHandler initializationOverrideHandler, MapAssignmentHandler assignmentOverrideHandler, CallbackHandler callback) throws Throwable {
    	boolean isValueSet = false;

    	try {
	    	if (intsys.integrationMapExists(source)) {
	    		IntegrationMap intsysMap = intsys.getIntegrationMaps().get(source);
	    		
	    		if (isRequiredNoDefault && intsysMap.getDefaultValue() != null) {
	        		SSKUtils.logErrorAndThrowRuntimeException(
	        				log, 
	        				"Unsupported Default Map Value found.", 
	        				new IllegalStateException("The '" + source + "' on the '" + service + "' service is configured with a Default Value.  A default value on this map is not supported - all mappings must be configured explicitly.")); 
	    		}
	    		
	    		Map<String, Object> sskMap = null;

	    		if (!intsysMap.isEmpty() || intsysMap.getDefaultValue() != null) {
		    		if (initializationOverrideHandler == null) {
			    		Set<Entry<String, TypedValue>> entries = intsysMap.entrySet();
		    			sskMap = new HashMap<String, Object>();
			    		
			    		for (Entry<String, TypedValue> entry : entries) {
			    			sskMap.put(entry.getKey(), entry.getValue().getTextValue());
			    		}
		    		} else {
		    			sskMap = initializationOverrideHandler.doAction(mc, intsysMap);
		    		}
	
		    		if (assignmentOverrideHandler == null) {
			        	mc.setProperty(target, 
			        			!sskMap.isEmpty() ? 
			        					sskMap : 
			        						null);
		    		} else {
		    			assignmentOverrideHandler.doAction(mc, sskMap);
		    		}
		        	isValueSet = true;
		    		
		    		if (isDebugTracked) {
		    			initializedAttributesAndParameters.add(target);
		        	}
	    		}
	    		
	    		if (callback != null) {
	    			callback.doAction(mc, sskMap);
	    		}
        	} else if (isRequiredNoDefault) {
        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
	    	}
    	} catch (Throwable xcpn) {
    		SSKUtils.logErrorAndThrowRuntimeException(
    				log, 
    				String.format(messagePropertyInitializeError, target), 
    				xcpn); 
    	}
    	return isValueSet;
    }
    
    
//    private boolean configureIntegrationMapOfBooleans(MediationContext mc, ParsedIntegrationSystems intsys, String service, String source, String target, boolean isRequiredNoDefault, boolean isDebugTracked, CallbackHandler callback) throws Throwable {
//    	boolean isValueSet = false;
//
//    	try {
//	    	if (intsys.integrationMapExists(source)) {
//	    		IntegrationMap intsysMap = intsys.getIntegrationMaps().get(source);
//	    		Set<Entry<String, TypedValue>> entries = intsysMap.entrySet();
//	    		
//	    		if (isRequiredNoDefault && intsysMap.getDefaultValue() != null) {
//	        		SSKUtils.logErrorAndThrowRuntimeException(
//	        				log, 
//	        				"Unsupported Default Map Value found.", 
//	        				new IllegalStateException("The '" + source + "' on the '" + service + "' service is configured with a Default Value.  A default value on this map is not supported - all mappings must be configured explicitly.")); 
//	    		}
//	    		
//	    		Map<String, Boolean> sskMap = new HashMap<String, Boolean>();
//	    		
//	    		for (Entry<String, TypedValue> entry : entries) {
//	    			sskMap.put(entry.getKey(), ContextUtils.parseXmlBoolean(entry.getValue().getTextValue(), false));
//	    		}
//	    		
//	        	mc.setProperty(target, 
//	        			!sskMap.isEmpty() ? 
//	        					sskMap : 
//	        						null);
//	        	isValueSet = true;
//	
//	    		if (isDebugTracked) {
//	    			initializedAttributesAndParameters.add(target);
//	        	}
//	    		
//	    		if (callback != null) {
//	    			callback.doAction(mc, sskMap);
//	    		}
//        	} else if (isRequiredNoDefault) {
//        		throw new IllegalStateException(String.format(messageRequiredAttribute, service, source, target));
//	    	}
//    	} catch (Throwable xcpn) {
//    		SSKUtils.logErrorAndThrowRuntimeException(
//    				log, 
//    				String.format(messagePropertyInitializeError, target), 
//    				xcpn); 
//    	}
//    	return isValueSet;
//    }

    private String contextualizeTenant(MediationContext mc, ParsedIntegrationSystems intsys, String serviceName, String attributeName) throws Throwable {
		String value = intsys.getAttribute(serviceName, attributeName);
    	return StringUtils.contains(value, "<tenant>") ? 
    			value.replace("<tenant>", (String)mc.getProperty(MediationConstants.STUDIO_PROPERTY_TENANT_ID)) : 
    				value;
    }
    
    private void configureGeneralSettings(MediationContext mc) throws Throwable {
    	mc.setProperty(MediationConstants.PROPERTY_SSK_STATIC_ANALYSIS_EXEMPTIONS, new ArrayList<String>());
    }
    
    private void configureDebug(MediationContext mc, MVELUtilHelper util) throws Throwable {
  		configureDebugTypes(mc);
   		configureDebugNames(mc);
   		configureDefaultDebugProperties(mc);
    	
    	mc.setProperty(MediationConstants.PROPERTY_SSK_DEDUPLICATOR, new StringDeduplicator());
    	mc.setProperty(MediationConstants.PROPERTY_SSK_DEBUG_ARCHIVE, "DebugFiles-INT_ICSC_Allowances-" + StringUtils.replaceAll(util.currentDateTimeAsString(), ":", "") + ".zip");
    }

    private void configureDebugTypes(MediationContext mc) throws Throwable {
    	Set<String> debugTypes = new HashSet<String>();
    	debugTypes.add("message");
    	debugTypes.add("property");
    	debugTypes.add("properties");
    	debugTypes.add("variable");
    	debugTypes.add("map");
    	debugTypes.add("list");
    	debugTypes.add("set");
    	debugTypes.add("finalize");
    	
    	mc.setProperty(MediationConstants.PROPERTY_SSK_DEBUG_TARGET_TYPE_VALIDATION, debugTypes);
    }
    
    private void configureDebugNames(MediationContext mc) throws Throwable {
    	Set<String> debugNames = new HashSet<String>();
    	debugNames.add("message");
    	debugNames.add("property");
    	debugNames.add("properties");
    	debugNames.add("variable");
    	debugNames.add("map");
    	debugNames.add("list");
    	debugNames.add("set");
    	
    	mc.setProperty(MediationConstants.PROPERTY_SSK_DEBUG_TARGET_NAME_VALIDATION, debugNames);
    }
    
    private void configureDefaultDebugProperties(MediationContext mc) throws Throwable {
    	List<String> propertyNames = new ArrayList<String>();
    	propertyNames.add(MediationConstants.PROPERTY_SSK_VERSION);
    	propertyNames.add(MediationConstants.PROPERTY_GLOBAL_API_VERSION);
    	
    	for (Iterator<String> iterator = initializedAttributesAndParameters.iterator(); iterator.hasNext();) {
    		propertyNames.add(iterator.next());			
		}
    	
    	mc.setProperty(MediationConstants.PROPERTY_SSK_DEBUG_LIST, propertyNames);
    }
    
    private class ConfigurationState {
    	boolean isListenerService;
    	boolean isGeneralService;
    	boolean isPrimaryLogService;
    	boolean isSecondaryLogService;
    	boolean isFunctionalService;
    	boolean isMessageQueueServiceBasic;
    	boolean isMessageQueueServiceOauth;
    	boolean isExtendService;
    	boolean isRestService;
    	boolean isPrismService;
    	boolean isAdaptiveService;
    	boolean isAmazonService;
    	boolean isApiJwtService;
    	boolean isLogAggService;

    	boolean isFlexLog;
    	boolean isPrimaryAggregation;
    	boolean isSecondaryAggregation;
    	boolean isAdaptiveUserSync;
    	boolean isExtendSandbox;
    	
    	public ConfigurationState() {
        	isListenerService = false;
        	isGeneralService = false;
        	isPrimaryLogService = false;
        	isSecondaryLogService = false;
        	isFunctionalService = false;
        	isMessageQueueServiceBasic = false;
        	isMessageQueueServiceOauth = false;
        	isExtendService = false;
        	isRestService = false;
        	isPrismService = false;
        	isAdaptiveService = false;
        	isAmazonService = false;
        	isLogAggService = false;
        	isApiJwtService = false;

        	isFlexLog = false;
        	isPrimaryAggregation = false;
        	isSecondaryAggregation = false;
        	isAdaptiveUserSync = false;
        	isExtendSandbox = false;
		}
    }
    
    private interface MapInitializationHandler {
    	Map<String, Object> doAction(MediationContext mc, IntegrationMap intsysMap) throws Exception;
    }
    
    private interface MapAssignmentHandler {
    	void doAction(MediationContext mc, Map<String, Object> intermediateMap) throws Exception;
    }
    
    private interface CallbackHandler {
    	void doAction(MediationContext mc, Object value) throws Exception;
    }
}
