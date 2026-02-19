package com.workday.custom.int343b.ssk131;

import java.util.Set;
import java.util.Stack;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.int343b.LocalOutHelper;
import com.workday.custom.int343b.MediationConstants;

public class LoopItemBean {

	private Stack<String> nestedLoopKeys;
	
	public static void registerLoopDetectWorkaround(MediationContext mc, String keyParameter) {
		LoopItemBean singleton = getSingleton(mc);
		String key = keyParameter + "SSK131";

		mc.removeProperty("INT343b_Update_PO_Fields_from_PR_Boomerang.local-in.ProcessLoopItem");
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
