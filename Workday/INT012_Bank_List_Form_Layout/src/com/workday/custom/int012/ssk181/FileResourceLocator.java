package com.workday.custom.int012.ssk181;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.int012.SSKUtils;

public class FileResourceLocator implements IFileResourceLocator {

	@Override
	public String getContextualURL(MediationContext mc, String relativeFilepath) throws Exception {
		return SSKUtils.getContextualURL(mc, relativeFilepath);
	}

}
