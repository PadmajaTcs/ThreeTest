package com.workday.custom.intIcscAllowances.ssk181;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.intIcscAllowances.SSKUtils;

public class FileResourceLocator implements IFileResourceLocator {

	@Override
	public String getContextualURL(MediationContext mc, String relativeFilepath) throws Exception {
		return SSKUtils.getContextualURL(mc, relativeFilepath);
	}

}
