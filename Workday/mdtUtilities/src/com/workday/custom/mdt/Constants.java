package com.workday.custom.mdt;

import javax.xml.namespace.QName;

public final class Constants {
	static final String	MDTO_NAMESPACE		= "urn:com.workday/multiDocumentTransform/Output";
	//
	// Attaachment attributes on any component generating an attached file
	//

	static final String ATTR_ATT_EVENT_WID	= "attachmentEventWID";
	static final String	ATTR_ATT_SEVERITY	= "attachmentSeverity";
	static final String	ATTR_DELIVERABLE		= "deliverable";
	static final String	ATTR_DESCRIPTION		= "description";
	static final String	ATTR_DETAIL			= "messageDetail";
	static final String	ATTR_FILENAME		= "filename";
	static final String	ATTR_LABELS			= "labels";
	static final String ATTR_ATT_RETENTION	= "retentionPeriod";
	static final String	ATTR_RETRIEVED		= "retrieved";
	static final String	ATTR_SEC_REFS		= "securedInstanceReferences";
	static final String	ATTR_SEC_REF_TYPE	= "securedInstanceReferenceType";
	static final String ATTR_ATT_TARGETS		= "targets";
	static final String ATTR_ATT_TARGETS_TYPE= "targetsType";
	static final String ATTR_ATT_OWNER		= "owner";
	static final String ATTR_ATT_OWNER_TYPE	= "ownerType";
	
	//
	// Attributes controlling data generation for File elements
	//
	
	static final String	ATTR_HREF			= "href";
	static final String	ATTR_CONTENT_TYPE	= "contentType";
	static final String	ATTR_APPLY_ETV		= "applyETV";
	static final String	ATTR_APPLY_XTT		= "applyXTT";
	static final String ATTR_ADD_BOM			= "addBOM";
	static final String	ATTR_DISCARD			= "discard";
	static final String	ATTR_PLAIN_TEXT		= "plainText";
	

	//
	// Names of context properties holding the values of, or derived from, the NDTO File attributes
	//
	
	static final String	MDTO_PROP_PREFIX		= "mdto_";
	public static final String	MDTO_PROP_ATT_DETAILS = MDTO_PROP_PREFIX + "attachmentDetails";
	
	public static final String	MDTO_HREF			= MDTO_PROP_PREFIX + ATTR_HREF;
	public static final String	MDTO_CONTENT_TYPE	= MDTO_PROP_PREFIX + ATTR_CONTENT_TYPE;
	public static final String	MDTO_APPLY_ETV		= MDTO_PROP_PREFIX + ATTR_APPLY_ETV;
	public static final String	MDTO_APPLY_XTT		= MDTO_PROP_PREFIX + ATTR_APPLY_XTT;
	public static final String	MDTO_ADD_BOM			= MDTO_PROP_PREFIX + ATTR_ADD_BOM;
	public static final String	MDTO_DISCARD			= MDTO_PROP_PREFIX + ATTR_DISCARD;
	
	/**
	 * Property which can be used to determine if an output message with content has been generated
	 */
	static final String	MDTO_HAS_OUTPUT		= "mdto_hasOutput";
	
	static final String	HDR_FILENAME			= "mdt_filename";
	static final String	HDR_ENCODING			= "mdt_encoding";
	static final String	HDR_LABELS			= "mdt_labels";
	static final QName	ELT_FILE = new QName(MDTO_NAMESPACE, "File" );
	/**
	 * The root element of the NDT output document
	 */
	static final QName	ELT_FILES = new QName(MDTO_NAMESPACE, "Files");
	static final QName	ELT_CLOUD_LOG		= new QName(MDTO_NAMESPACE, "CloudLog");
	static final QName	ELT_INTEGRATION_MESSAGE	= new QName(MDTO_NAMESPACE, "IntegrationMessage");
	public static final String	PROP_CLOUD_LOG		= "mdt_cloudLog";
	
	private Constants() {}
}
