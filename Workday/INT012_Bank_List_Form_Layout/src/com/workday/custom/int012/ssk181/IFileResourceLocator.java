package com.workday.custom.int012.ssk181;

import com.capeclear.mediation.MediationContext;

public interface IFileResourceLocator {

	public String getContextualURL(MediationContext mc, String relativeFilepath) throws Exception;

}
