package com.workday.custom.ssk;

import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.mediation.MediationContext;
import com.workday.custom.ssk.ssk147.FlexLogBean;

public class Example8Bean {

    @ComponentMethod
	public void process(MediationContext mc) throws Throwable {
		Object o1 = mc.getProperty("p1");
		Object o2 = mc.getProperty("p2");
		Object o3 = mc.getProperty("p3");
		Object o4 = mc.getProperty("p4");
		Object o5 = mc.getProperty("p5");
		Object o6 = mc.getProperty("p6");
		Object o7 = mc.getProperty("p7");
		Object o8 = mc.getProperty("p8");
		Object o9 = mc.getProperty("p9");

		String s1 = (o1 == null) ? "" : String.valueOf(o1);
		String s2 = (o2 == null) ? "" : String.valueOf(o2);
		String s3 = (o3 == null) ? "" : String.valueOf(o3);
		String s4 = (o4 == null) ? "" : String.valueOf(o4);
		String s5 = (o5 == null) ? "" : String.valueOf(o5);
		String s6 = (o6 == null) ? "" : String.valueOf(o6);
		String s7 = (o7 == null) ? "" : String.valueOf(o7);
		String s8 = (o8 == null) ? "" : String.valueOf(o8);
		String s9 = (o9 == null) ? "" : String.valueOf(o9);

		FlexLogBean flog = FlexLogBean.getFlexLogBean(mc);
		flog.writeLogEntry("logByParameter", "info", s1, s2, s3, s4, s5, s6, s7, s8, s9);
    }
}
