package com.workday.custom.aunit.intIcscAllowances.utilities.ssk181;

import org.apache.commons.lang3.StringUtils;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.intIcscAllowances.ssk181.IFileResourceLocator;

public class AunitFileResourceLocator implements IFileResourceLocator {

	@Override
	public String getContextualURL(MediationContext mc, String relativeFilepath) throws Exception {
		return StringUtils.substringBeforeLast(mc.getBaseURL().toExternalForm(), "WSAR-INF").concat(relativeFilepath);
	}

}
