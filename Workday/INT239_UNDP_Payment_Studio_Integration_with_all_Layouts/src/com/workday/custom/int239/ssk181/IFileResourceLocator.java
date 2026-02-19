package com.workday.custom.int239.ssk181;

import com.capeclear.mediation.MediationContext;

public interface IFileResourceLocator {

	public String getContextualURL(MediationContext mc, String relativeFilepath) throws Exception;

}
