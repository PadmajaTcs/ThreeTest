package com.workday.custom.int340.ssk131;

import java.util.Set;
import java.util.Stack;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.int340.MediationConstants;
import com.workday.custom.int340.ssk109.LocalOutHelper;

public class LoopItemBean {

	private Stack<String> nestedLoopKeys;
	
	public static void registerLoopDetectWorkaround(MediationContext mc, String keyParameter) {
		LoopItemBean singleton = getSingleton(mc);
		String key = keyParameter + "SSK131";

		mc.removeProperty("INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu.local-in.ProcessLoopItem");
		mc.setProperty(key, LocalOutHelper.SnapshotLoopDetection(mc));
		singleton.nestedLoopKeys.push(key);
	}
	
	@SuppressWarnings("unchecked")
	public static void deregisterLoopDetectWorkaround(MediationContext mc) {
		LoopItemBean singleton = getSingleton(mc);
		String key = singleton.nestedLoopKeys.pop();
		
		LocalOutHelper.ClearLoopDetectionFlags(mc, (Set<String>)mc.getProperty(key));
		mc.removeProperty(key);
	}
	
	private static LoopItemBean getSingleton(MediationContext mc) {
		Object o = mc.getProperty(MediationConstants.PROPERTY_SSK131_BEAN);
		
		LoopItemBean singleton = null;
		if (o == null) {
			singleton = new LoopItemBean();
			mc.setProperty(MediationConstants.PROPERTY_SSK131_BEAN, singleton);
		} else {
			singleton = (LoopItemBean)o;
		}
		
		return singleton;
	}
	
	private LoopItemBean() {
		this.nestedLoopKeys = new Stack<String>();
	}
}
