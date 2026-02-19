package com.workday.custom.int239.ssk130;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.Map;
import java.util.Stack;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.int239.MediationConstants;

public class FlowControlBean {
	private Map<String, Map<String, Object>> invocationProperties;
	private Stack<String> invocationUniqueIds;
	private final BigDecimal INCREMENT_BY_1 = new BigDecimal(1);
	
	private static FlowControlBean getSingleton(MediationContext mc) {
		Object o = mc.getProperty(MediationConstants.PROPERTY_SSK130_BEAN);
		
		FlowControlBean singleton = null;
		if (o == null) {
			singleton = new FlowControlBean();
			mc.setProperty(MediationConstants.PROPERTY_SSK130_BEAN, singleton);
		} else {
			singleton = (FlowControlBean)o;
		}
		
		return singleton;
	}
	
	private FlowControlBean() {
		invocationProperties = new HashMap<String, Map<String, Object>>();
		invocationUniqueIds = new Stack<String>();
	}
	
	public static void initializeLoop(MediationContext mc) {
		String uniqueId = (String)mc.getProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_UNIQUE_ID);
		FlowControlBean bean = getSingleton(mc);
		
		bean.invocationUniqueIds.push(uniqueId);
		
		Map<String, Object> localInvocationMap = new HashMap<String, Object>();
		localInvocationMap.put(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_START, new BigDecimal(String.valueOf(mc.getProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_START))).setScale(1, RoundingMode.HALF_UP));
		localInvocationMap.put(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_END, new BigDecimal(String.valueOf(mc.getProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_END))).setScale(1, RoundingMode.HALF_UP));
		localInvocationMap.put(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_INCREMENT_THRESHOLD, new BigDecimal(String.valueOf(mc.getProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_INCREMENT_THRESHOLD))).setScale(1, RoundingMode.HALF_UP));
		localInvocationMap.put(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROCESS_ENDPOINT, String.valueOf(mc.getProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROCESS_ENDPOINT)));
		localInvocationMap.put(MediationConstants.PROP_PARAMETER_IN_ABORT_ON_ERROR, Boolean.valueOf(String.valueOf(mc.getProperty(MediationConstants.PROP_PARAMETER_IN_ABORT_ON_ERROR))));
		localInvocationMap.put(MediationConstants.PROP_PARAMETER_IN_DEBUG_MODE, Boolean.valueOf(String.valueOf(mc.getProperty(MediationConstants.PROP_PARAMETER_IN_DEBUG_MODE))));
		localInvocationMap.put(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET, String.valueOf(mc.getProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET)));
		
		bean.invocationProperties.put(uniqueId, localInvocationMap);

		mc.removeProperty("INT239_UNDP_Payment_Studio_Integration_with_all_Layouts.local-in.SplitAndProcessItems");
	}
	
	public static void deregisterLoop(MediationContext mc) {
		FlowControlBean bean = getSingleton(mc);
		String uniqueId = bean.invocationUniqueIds.pop();		
		bean.invocationProperties.remove(uniqueId);
		
		if (0 == bean.invocationUniqueIds.size()) {
			// This is the scenario where the top/first level of splitting has ended.
			// There is no possibility of further nested reentrant calls and SSK130 work is done.
			// Do the cleanup.
			bean.invocationProperties = null;
			bean.invocationUniqueIds = null;
			bean = null;
			mc.removeProperty(MediationConstants.PROPERTY_SSK130_BEAN);
		} else {
			// We're in a nested reentrant scenario and bubbling back up to the prior depth.
			// Restore parameter context properties appropriate to that depth level.
			String parentDepthUniqueKey = bean.invocationUniqueIds.peek();
			Map<String, Object> localInvocationMap = bean.invocationProperties.get(parentDepthUniqueKey);

			mc.setProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_START, localInvocationMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_START));
			mc.setProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_END, localInvocationMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_END));
			mc.setProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_INCREMENT_THRESHOLD, localInvocationMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_INCREMENT_THRESHOLD));
			mc.setProperty(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROCESS_ENDPOINT, localInvocationMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROCESS_ENDPOINT));
			mc.setProperty(MediationConstants.PROP_PARAMETER_IN_ABORT_ON_ERROR, localInvocationMap.get(MediationConstants.PROP_PARAMETER_IN_ABORT_ON_ERROR));
			mc.setProperty(MediationConstants.PROP_PARAMETER_IN_DEBUG_MODE, localInvocationMap.get(MediationConstants.PROP_PARAMETER_IN_DEBUG_MODE));
			mc.setProperty(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET, localInvocationMap.get(MediationConstants.PROP_PARAMETER_IN_LOG_TARGET));
		}
	}
	
	public static boolean isUniqueKeyRegistered(MediationContext mc, String key) {
		FlowControlBean bean = getSingleton(mc);
		return bean.invocationUniqueIds.isEmpty() ? false : bean.getMap().containsKey(key);
	}
	
	private Map<String, Object> getMap() {
		return invocationProperties.get(invocationUniqueIds.peek());
	}
	
	public static void configureLoop(MediationContext mc, String totalRecords) {
		Map<String, Object> localMap = getSingleton(mc).getMap();
		
		BigDecimal total = new BigDecimal(totalRecords).setScale(1, RoundingMode.HALF_UP);
		
		if (total.compareTo(new BigDecimal(0)) > 0) {
			BigDecimal start = (BigDecimal)localMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_START);
			BigDecimal end = (BigDecimal)localMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_END);

			localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_ITEM_TOTAL, total);
			localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_ITEM_COUNTER, new BigDecimal(0));
			localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_UPDATE_COUNTER, new BigDecimal(1));

			localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR, start);
			localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_PER_ITEM, end.subtract(start).divide(total, 1, RoundingMode.HALF_UP));
		}
	}
	
	public static void recalculateProgressUpdateThreshold(MediationContext mc, String uniqueKey) {
		recalculateProgressUpdateThreshold(getSingleton(mc).invocationProperties.get(uniqueKey));
	}
	
	public static void updateNewLoopValues(MediationContext mc) {
		FlowControlBean bean = getSingleton(mc);
		Map<String, Object> localMap = bean.getMap();

		incrementItemCounter(bean, localMap);
		recalculateProgressUpdateThreshold(localMap);
	}
	
	private static void recalculateProgressUpdateThreshold(Map<String, Object> localMap) {
		BigDecimal start = (BigDecimal)localMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_START);
		BigDecimal updateCounter = (BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_UPDATE_COUNTER);
		BigDecimal incrementThreshold = (BigDecimal)localMap.get(MediationConstants.PROP_PARAMETER_IN_FLOWCONTROL_PROGRESS_INCREMENT_THRESHOLD);
		
		BigDecimal nextThreshold = incrementThreshold.multiply(updateCounter).add(start).setScale(1, RoundingMode.HALF_UP);
		
		localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_NEXT_UPDATE_THRESHOLD, nextThreshold);
	}

	private static void incrementItemCounter(FlowControlBean bean, Map<String, Object> localMap) {
		localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_ITEM_COUNTER, ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_ITEM_COUNTER)).add(bean.INCREMENT_BY_1));
	}
	
	public static void incrementPercentAccumulator(MediationContext mc) {
		Map<String, Object> localMap = getSingleton(mc).getMap();
		BigDecimal percentPerItem = (BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_PER_ITEM);

		localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR, ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR)).add(percentPerItem));
	}
	
	public static void incrementUpdateCounter(MediationContext mc) {
		FlowControlBean bean = getSingleton(mc);
		Map<String, Object> localMap = bean.getMap();

		localMap.put(MediationConstants.PROP_LOCAL_FLOWCONTROL_UPDATE_COUNTER, ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_UPDATE_COUNTER)).add(bean.INCREMENT_BY_1));
	}
	
	public static String getCurrentItemNumber(MediationContext mc) {
		Map<String, Object> localMap = getSingleton(mc).getMap();

		return ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_ITEM_COUNTER)).toPlainString();
	}
	
	public static String getCurrentProgressPercent(MediationContext mc) {
		Map<String, Object> localMap = getSingleton(mc).getMap();
		return ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR)).toPlainString();
	}
	
	public static String getNextProgressPercent(MediationContext mc) {
		Map<String, Object> localMap = getSingleton(mc).getMap();
		return ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR)).add((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_NEXT_UPDATE_THRESHOLD)).toPlainString();
	}
	
	public static int getNestedLoopStartingProgressPercent(MediationContext mc) {
		Map<String, Object> localMap = getSingleton(mc).getMap();
		return ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR)).setScale(1, RoundingMode.DOWN).intValue();
	}
	
	public static int getNestedLoopEndingProgressPercent(MediationContext mc) {
		Map<String, Object> localMap = getSingleton(mc).getMap();
		int start = ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR)).setScale(1, RoundingMode.DOWN).intValue();
		int perItem = ((BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_PER_ITEM)).setScale(1, RoundingMode.DOWN).intValue();
		return start + perItem;
	}
	
	public static boolean isUpdateProgress(MediationContext mc) {
		Map<String, Object> localMap = getSingleton(mc).getMap();

		BigDecimal nextThreshold = (BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_NEXT_UPDATE_THRESHOLD);
		BigDecimal accumulator = (BigDecimal)localMap.get(MediationConstants.PROP_LOCAL_FLOWCONTROL_PERCENT_ACCUMULATOR);

		return (accumulator.compareTo(nextThreshold) >= 0);
	}
	
	public static String getValue(MediationContext mc, String uniqueKey, String propertyKey) {
		return getValue(getSingleton(mc).invocationProperties.get(uniqueKey), propertyKey);
	}
	
	public static String getValue(MediationContext mc, String propertyKey) {
		return getValue(getSingleton(mc).getMap(), propertyKey);
	}

	private static String getValue(Map<String, Object> localMap, String propertyKey) {
		Object value = localMap.get(propertyKey);
		if (value instanceof BigDecimal) {
			return ((BigDecimal)value).toPlainString();
		} else if (value == null) {
			return null;
		} else {
			return String.valueOf(value);
		}
	}

	private int getNestedReentrantDepth() {
		return (invocationUniqueIds == null) ? 0 : invocationUniqueIds.size();
	}
	
	public static boolean isNestedReentrantDepthLevel1(MediationContext mc) {
		FlowControlBean bean = getSingleton(mc);
		return 1 == bean.getNestedReentrantDepth();
	}
	
	public static boolean isNestedReentrantDepthLevel2(MediationContext mc) {
		FlowControlBean bean = getSingleton(mc);
		return 2 == bean.getNestedReentrantDepth();
	}
	
	public static boolean isNestedReentrantDepthLevel3(MediationContext mc) {
		FlowControlBean bean = getSingleton(mc);
		return 3 == bean.getNestedReentrantDepth();
	}
	
	public static boolean isNestedReentrantDepthLevel4(MediationContext mc) {
		FlowControlBean bean = getSingleton(mc);
		return 4 == bean.getNestedReentrantDepth();
	}
}
