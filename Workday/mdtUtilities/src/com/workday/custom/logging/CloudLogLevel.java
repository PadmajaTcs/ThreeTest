package com.workday.custom.logging;

import java.util.HashMap;
import java.util.Map;

public enum CloudLogLevel {
	debug, info, warn, error, fatal;
	
	static Map<CloudLogLevel,String> PimSeverityMapping;
	/**
	 * 
	 * @param level The log level to be parsed.  Leading whitespaces and case differences are ignored.
	 * @return
	 * @throws IllegalArgumentException if the suppied level name does not match a CloudLogLevel value
	 */
	
	public static CloudLogLevel parse(String level) {
		return valueOf( level.trim().toLowerCase() );
	}
	
	public String getPimLevel() {
		return PimSeverityMapping.get(this);
	}
	
	static {
		PimSeverityMapping = new HashMap<CloudLogLevel,String>();
		PimSeverityMapping.put(debug,"INFO");
		PimSeverityMapping.put(info, "INFO");
		PimSeverityMapping.put(warn, "WARNING");
		PimSeverityMapping.put(error, "ERROR");
		PimSeverityMapping.put(fatal,"CRITICAL");
	}
}
