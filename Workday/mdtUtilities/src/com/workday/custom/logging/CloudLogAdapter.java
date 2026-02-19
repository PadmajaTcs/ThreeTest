package com.workday.custom.logging;

/**
 * An interface by which an object can provide message information for cloud-log
 * @author Doug Lee
 */

public interface CloudLogAdapter {

	/**
	 * Returns the log level for the message.
	 * @return
	 */
	
	default public CloudLogLevel	getLevel() {
		return CloudLogLevel.info;
	}
	
	/**
	 * The message text.  This will always be non-null and should be non-empty
	 * @return
	 */
	
	public String	getMessage();
	
	/**
	 * @return The details text for the message.  An empty string indicates that no details text is available
	 */
	
	default public String	getDetails() {
		return "";
	}
	
	/**
	 * 
	 * @return The reference ID for this message.  An empty string indicates that no reference ID is available
	 */
	
	default public String	getReferenceId() {
		return "";
	}
}
