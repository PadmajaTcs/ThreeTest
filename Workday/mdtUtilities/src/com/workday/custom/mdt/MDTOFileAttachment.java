package com.workday.custom.mdt;

import static com.workday.custom.mdt.Constants.ATTR_ATT_EVENT_WID;
import static com.workday.custom.mdt.Constants.ATTR_ATT_OWNER;
import static com.workday.custom.mdt.Constants.ATTR_ATT_OWNER_TYPE;
import static com.workday.custom.mdt.Constants.ATTR_ATT_RETENTION;
import static com.workday.custom.mdt.Constants.ATTR_ATT_SEVERITY;
import static com.workday.custom.mdt.Constants.ATTR_ATT_TARGETS;
import static com.workday.custom.mdt.Constants.ATTR_ATT_TARGETS_TYPE;
import static com.workday.custom.mdt.Constants.ATTR_DELIVERABLE;
import static com.workday.custom.mdt.Constants.ATTR_DESCRIPTION;
import static com.workday.custom.mdt.Constants.ATTR_DETAIL;
import static com.workday.custom.mdt.Constants.ATTR_FILENAME;
import static com.workday.custom.mdt.Constants.ATTR_LABELS;
import static com.workday.custom.mdt.Constants.ATTR_RETRIEVED;
import static com.workday.custom.mdt.Constants.ATTR_SEC_REFS;
import static com.workday.custom.mdt.Constants.ATTR_SEC_REF_TYPE;
import static com.workday.custom.mdt.Constants.MDTO_NAMESPACE;

import javax.xml.stream.XMLStreamReader;

public class MDTOFileAttachment implements FileAttachment {
	Boolean	deliverable;
	String	description;
	String	detail;
	String	eventWID;
	String	filename;
	String	labels;
	String	retentionPeriod;
	Boolean	retrieved;
	String	targetReferences;
	String	targetType;
	String	securedInstanceReferences;
	String	securedInstanceReferenceType;
	String	severity;
	String	ownerReference;
	String	ownerReferenceType;

	MDTOFileAttachment() {
		targetType = securedInstanceReferenceType = ownerReferenceType = "WID";
	}
	
	void parseAttributes(XMLStreamReader reader) throws XmlProcessingException {
		String deliverable_str = reader.getAttributeValue( MDTO_NAMESPACE, ATTR_DELIVERABLE );
		if ( deliverable_str != null ) {
			deliverable				= XmlHelper.getAttributeAsBoolean(reader, MDTO_NAMESPACE, ATTR_DELIVERABLE) ? Boolean.TRUE : Boolean.FALSE;
		}
		
		description					= getAttributeIfPresent(reader, ATTR_DESCRIPTION, description);
		detail						= getAttributeIfPresent(reader, ATTR_DETAIL, detail);
		eventWID						= getAttributeIfPresent(reader, ATTR_ATT_EVENT_WID, eventWID);
		filename						= getAttributeIfPresent(reader, ATTR_FILENAME, filename);
		labels						= getAttributeIfPresent(reader, ATTR_LABELS, labels);
		retentionPeriod				= getAttributeIfPresent(reader, ATTR_ATT_RETENTION, retentionPeriod);
		
		String retrieved_str = reader.getAttributeValue( MDTO_NAMESPACE, ATTR_RETRIEVED );
		if ( retrieved_str != null ) {
			retrieved				= XmlHelper.getAttributeAsBoolean(reader, MDTO_NAMESPACE, ATTR_RETRIEVED) ? Boolean.TRUE : Boolean.FALSE;
		}	
		
		severity						= getAttributeIfPresent(reader, ATTR_ATT_SEVERITY, severity);
		securedInstanceReferences	= getAttributeIfPresent(reader, ATTR_SEC_REFS, securedInstanceReferences);
		securedInstanceReferenceType	= getAttributeIfPresent(reader, ATTR_SEC_REF_TYPE, securedInstanceReferenceType);
		targetReferences				= getAttributeIfPresent(reader, ATTR_ATT_TARGETS, targetReferences);
		targetType					= getAttributeIfPresent(reader, ATTR_ATT_TARGETS_TYPE, targetType);
		ownerReference				= getAttributeIfPresent(reader, ATTR_ATT_OWNER, ownerReference);
		ownerReferenceType			= getAttributeIfPresent(reader, ATTR_ATT_OWNER_TYPE, ownerReferenceType);
	}
	
	static String getAttributeIfPresent(XMLStreamReader reader, String name, String current_value) {
		String value = reader.getAttributeValue(MDTO_NAMESPACE, name);
		return ( value != null ) ? value : current_value;
	}
	
	void merge(MDTOFileAttachment other) {
		if ( other.filename != null ) {
			this.filename = other.filename;
		}
		if ( other.description != null ) {
			this.description = other.description;
		}
		if ( other.eventWID != null ) {
			this.eventWID = other.eventWID;
		}
		if ( other.deliverable != null ) {
			this.deliverable = other.deliverable;
		}
		if ( other.labels != null ) {
			this.labels = other.labels;
		}
		if ( other.retentionPeriod != null ) {
			this.retentionPeriod = other.retentionPeriod;
		}
		if ( other.retrieved != null ) {
			this.retrieved = other.retrieved;
		}
		if ( other.targetReferences != null ) {
			this.targetReferences = other.targetReferences;
		}
		if ( other.targetType != null ) {
			this.targetType = other.targetType;
		}
		if ( other.securedInstanceReferences != null ) {
			this.securedInstanceReferences = other.securedInstanceReferences;
		}
		if ( other.securedInstanceReferenceType != null ) {
			this.securedInstanceReferenceType = other.securedInstanceReferenceType;
		}
		if ( other.severity != null ) {
			this.severity = other.severity;
		}
	}
	
	public void setFilename(String filename) {
		this.filename = filename;
	}

	@Override
	public String getEventWID() {
		return eventWID;
	}

	@Override
	public String getFilename() {
		return filename;
	}

	@Override
	public String getLabels() {
		return labels;
	}

	@Override
	public String getRetentionPeriod() {
		return retentionPeriod;
	}

	@Override
	public String getSecuredInstanceReferences() {
		return securedInstanceReferences;
	}

	@Override
	public String getSecuredInstanceReferenceType() {
		return securedInstanceReferenceType;
	}
	
	@Override
	public String getAssignedSeverity() {
		return severity;
	}

	@Override
	public String getSeverity() {
		return (severity != null ) ? severity : "INFO" ;
	}

	@Override
	public String getDescription() {
		return description;
	}
	
	@Override
	public String getMessageDetail() {
		return detail;
	}

	@Override
	public String getTargets() {
		return targetReferences;
	}

	@Override
	public String getTargetType() {
		return targetType;
	}

	public String getOwnerReference() {
		return ownerReference;
	}

	public void setOwnerReference(String ownerReference) {
		this.ownerReference = ownerReference;
	}

	public String getOwnerReferenceType() {
		return ownerReferenceType;
	}

	public void setOwnerReferenceType(String ownerReferenceType) {
		this.ownerReferenceType = ownerReferenceType;
	}

	@Override
	public boolean isDeliverable() {
		return deliverable != null ? deliverable: false;
	}

	@Override
	public boolean isRetrieved() {
		return retrieved != null ? retrieved: false;
	}

}
