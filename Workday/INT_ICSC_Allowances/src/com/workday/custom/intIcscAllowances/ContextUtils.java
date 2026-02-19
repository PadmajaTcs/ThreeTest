package com.workday.custom.intIcscAllowances;

import java.util.Date;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.intIcscAllowances.ssk147.FlexLogBean;

public class ContextUtils {

	private ContextUtils() { }

	public static boolean isValidLogTarget(MediationContext mc) throws Exception {
		Object o = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET);
		
		if (o == null) {
			return false;
		} else {
			String logTarget = (String)o;
			
			return isValidCloudLogTarget(logTarget) || isValidFlexLogTarget(mc, logTarget);
		}
	}

	public static boolean isValidLogTargetError(MediationContext mc) throws Exception {
		Object o = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET_ERROR);
		
		if (o == null) {
			return false;
		} else {
			String logTarget = (String)o;
			
			return isValidCloudLogTarget(logTarget) || isValidFlexLogTarget(mc, logTarget);
		}
	}

	public static boolean isValidLogTargetDataMessages(MediationContext mc) {
		Object o = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET_DATA);
		
		if (o == null) {
			return false;
		} else {
			String logTarget = (String)o;

			return isValidCloudLogTarget(logTarget) || FlexLogBean.isValidFlexLog(mc, logTarget);
		}
	}

	public static boolean isValidCloudLogTarget(MediationContext mc) {
		Object o = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET);
		
		if (o == null) {
			return false;
		} else {
			return isValidCloudLogTarget((String)o);
		}
	}

	public static boolean isValidCloudLogTarget(String logTarget) {
		return MediationConstants.VALUE_LOG_TARGET_PRIMARY.equalsIgnoreCase(logTarget) || MediationConstants.VALUE_LOG_TARGET_SECONDARY.equalsIgnoreCase(logTarget);
	}

	public static boolean isValidFlexLogTarget(MediationContext mc) throws Exception {
		Object o = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET);
		
		if (o == null) {
			return false;
		} else {
			return isValidFlexLogTarget(mc, (String)o);
		}
	}

	public static boolean isValidFlexLogTarget(MediationContext mc, String logTarget) throws Exception {
		return MediationConstants.VALUE_LOG_TARGET_FLEXLOG.equalsIgnoreCase(logTarget) || FlexLogBean.isValidFlexLog(mc, logTarget);
	}

	public static boolean isDataMessagesCloudLogTarget(MediationContext mc) {
		Object o = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET_DATA);
		
		if (o == null) {
			return false;
		} else {
			return isValidCloudLogTarget((String)o);
		}
	}

	public static boolean isFlexLogTarget(String logTarget) {
			return !isValidCloudLogTarget(logTarget);
	}

	public static boolean isDataMessagesFlexLogTarget(MediationContext mc) {
		Object o = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET_DATA);
		
		if (o == null) {
			return false;
		} else {
			return isFlexLogTarget((String)o);
		}
	}

	public static boolean isValidTargetDataMessagesForXsltEtvXtt(MediationContext mc) throws Exception {
		Object oEtv = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_IS_ETV);
		Object oXtt = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_IS_XTT);
		boolean isEtv = (oEtv == null) ? false : ((Boolean)oEtv);
		boolean isXtt = (oXtt == null) ? false : ((Boolean)oXtt);
		
		if (isEtv || isXtt) {
			return isValidLogTargetDataMessages(mc);
		} else {
			Object oXslt = mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET_DATA);
			String target = (oXslt == null) ? "" : oXslt.toString();

			return isValidCloudLogTarget(target) || isValidFlexLogTarget(mc, target);
		}
		
	}
	
	public static Date getEventDeferralMoment(int allowedExecutionMinutes) {
		return DateUtils.addSecondsToDate(DateUtils.now(), (allowedExecutionMinutes * 60));
	}
	
	public static boolean isAllowedEventRuntimeExpired(Date deferralThreshold) {
		return DateUtils.isDateOnOrAfter(deferralThreshold, DateUtils.now());
	}
	
	public static boolean parseXmlBoolean(String value) {
		boolean returnValue = false;
		
		switch (value.toLowerCase()) {
			case "true":
				returnValue = true;
				break;
				
			case "yes":
				returnValue = true;
				break;
				
			case "1":
				returnValue = true;
				break;
				
			default:
				break;
		}
		
		return returnValue;
	}

}
