package com.workday.custom.mdt;

/**
 * This interface provides a means for obtaining properties which will be provided when attaching a document to an integration event
 * 
 * @author doug.lee
 */
public interface FileAttachment {

	/**
	 * @return The WID of the integration event to which the document is to be attached.  A null or empty value should
	 * be interpreted as meaning that the document should be attached to the current integration event
	 */
	
	public String	getEventWID();
	
	/**
	 * @return The name of the file
	 */
	
	public String	getFilename();
	
	/**
	 * 
	 * @return A comma separated list of document labels with which the document is to be tagged when attaching it to the integration event
	 */
	
	public String	getLabels();

	/**
	 * 
	 * @return An ISO-8601 duration specifying how long the document should stored until it becomes a candidate for purging
	 */
	
	public String	getRetentionPeriod();
	
	/**
	 * 
	 * @return A comma separated list of reference IDs against which the document will be secured if, and only if, the integration
	 * system for the event to which the document is being attached supports contextual attachment security.  For example, PECI and CCTPP (PICOF).
	 */
	
	public String	getSecuredInstanceReferences();
	
	/**
	 * 
	 * @return The reference type to be used when
	 */
	
	public String	getSecuredInstanceReferenceType();
	
	/**
	 * Get the severity to be used when attaching the document to the integration event.  The value returned by this
	 * function could be a default value.  The getAssignedSeverity function should be used if the caller needs to
	 * be able to determine whether a severity was assigned or not.
	 * 
	 * @return The severity to be used when attaching documents to the integration event.
	 */
	
	public String	getSeverity();
	
	/**
	 * 
	 * @return The assigned severity.  null if no severity has been explicitly assigned.
	 */
	
	public String	getAssignedSeverity();
	
	/**
	 * 
	 * @return The description (summary text) to be used when attaching the document to the integration event
	 */
	
	public String	getDescription();
	
	/**
	 * @return The detail text to be used when attaching the document to the integration event
	 */
	
	public String	getMessageDetail();
	
	/**
	 * 
	 * @return A comma separated list of reference IDs to specify as targets for the attached document
	 */
	
	public String	getTargets();
	
	/**
	 * 
	 * @return The reference type to be used for the references returned by the getTargets() method
	 */
	public String	getTargetType();
	
	/**
	 * Get the reference ID for the account to own be set to own the attached document
	 * @return
	 */
	public String	getOwnerReference();
	
	/**
	 * Get the reference ID type for the owner account reference
	 * @return
	 */
	
	public String	getOwnerReferenceType();
	

	/**
	 * 
	 * @return Specifies is the attached document should be marked as Deliverable
	 */
	
	public boolean	isDeliverable();
	/**
	 * 
	 * @returnSpecieis if the attached document should be marked as Retrieved.
	 */
	
	public boolean	isRetrieved();
	
}
