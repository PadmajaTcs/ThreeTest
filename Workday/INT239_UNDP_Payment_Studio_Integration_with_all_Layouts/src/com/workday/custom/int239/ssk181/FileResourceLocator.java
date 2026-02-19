package com.workday.custom.int239.ssk181;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.int239.SSKUtils;

public class FileResourceLocator implements IFileResourceLocator {

	@Override
	public String getContextualURL(MediationContext mc, String relativeFilepath) throws Exception {
		return SSKUtils.getContextualURL(mc, relativeFilepath);
	}

}
