package com.workday.custom.intIcscAllowances.ssk147;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import javax.xml.namespace.QName;
import javax.xml.stream.XMLEventReader;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.Attribute;
import javax.xml.stream.events.StartElement;
import javax.xml.stream.events.XMLEvent;

import org.apache.commons.lang.StringUtils;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;

/**
 * 
 * 
 * 
 * Example Input XML:
 * <code>
 * <FlexLog>
 * 	<Field>
 * 		<Parameter/>
 * 		<Header/>
 * 	</Field>
 * 	<Field>
 * 		<Parameter/>
 * 		<Header/>
 * 		<Required/>
 * 	</Field>
 * 	<Field>
 * 		<Parameter/>
 * 		<Header/>
 * 	</Field>
 * 	<Field>
 * 		<Parameter/>
 * 		<Header/>
 * 		<Required/>
 * 	</Field>
 * 	<Field>
 * 		<Parameter/>
 * 		<Header/>
 * 	</Field>
 * </FlexLog>
 * </code>
 * @author john.smail
 *
 */
public class FlexLogConfigurationReader {
	private Logger log = LogControl.getLogger(getClass());
	
	private final QName ELEMENT_FLEXLOGS = new QName("urn:com.workday.custom.ssk.common", "FlexLogs", "ssk"); 
	private final QName ELEMENT_FLEXLOG = new QName("urn:com.workday.custom.ssk.common", "FlexLog", "ssk"); 
	private final QName ELEMENT_FIELD = new QName("urn:com.workday.custom.ssk.common", "Field", "ssk"); 
	private final QName ELEMENT_PARAMETER = new QName("urn:com.workday.custom.ssk.common", "Parameter", "ssk"); 
	private final QName ELEMENT_HEADER = new QName("urn:com.workday.custom.ssk.common", "Header", "ssk"); 

	private final QName ATTRIBUTE_LOG_NAME = new QName("urn:com.workday.custom.ssk.common", "logName", "ssk"); 
	private final QName ATTRIBUTE_FILENAME = new QName("urn:com.workday.custom.ssk.common", "filename", "ssk"); 
	private final QName ATTRIBUTE_MAX_ENTRIES = new QName("urn:com.workday.custom.ssk.common", "maxEntriesPerFile", "ssk"); 
	private final QName ATTRIBUTE_RETENTION = new QName("urn:com.workday.custom.ssk.common", "retention", "ssk"); 
	private final QName ATTRIBUTE_SEPARATOR = new QName("urn:com.workday.custom.ssk.common", "separator", "ssk"); 
	private final QName ATTRIBUTE_DELIVERABLE = new QName("urn:com.workday.custom.ssk.common", "deliverable", "ssk"); 
	private final QName ATTRIBUTE_OUTPUT_HEADER = new QName("urn:com.workday.custom.ssk.common", "outputHeader", "ssk"); 
	private final QName ATTRIBUTE_OUTPUT_EMPTY = new QName("urn:com.workday.custom.ssk.common", "outputIfEmpty", "ssk"); 
	private final QName ATTRIBUTE_NO_EVENT_STATUS = new QName("urn:com.workday.custom.ssk.common", "noEventStatus", "ssk"); 
	private final QName ATTRIBUTE_DOCUMENT_TAG = new QName("urn:com.workday.custom.ssk.common", "aggregationDocumentTag", "ssk"); 
	private final QName ATTRIBUTE_WORKSHEET = new QName("urn:com.workday.custom.ssk.common", "aggregationWorksheet", "ssk"); 

	private final QName ATTRIBUTE_CLOUD_LOG_ALIAS = new QName("urn:com.workday.custom.ssk.common", "cloudLogAlias", "ssk"); 
	private final QName ATTRIBUTE_ETV_XTT_ALIAS = new QName("urn:com.workday.custom.ssk.common", "etvXttAlias", "ssk"); 

	private XMLEventReader reader;

	public FlexLogConfigurationReader(XMLEventReader reader) {
		super();
		this.reader = reader;
	}

	public List<FlexLog> parseConfiguration(String sourceName) throws Throwable {
		List<FlexLog> logs = new ArrayList<FlexLog>();
		StartElement element = getElement(ELEMENT_FLEXLOGS, sourceName);

		while (reader.hasNext()) {
			element = getElement(ELEMENT_FLEXLOG, sourceName);
			
			if (element != null) {
			
				String logName = "flexlog";
				String filename = "FlexLog";
				int maxEntries = 0;
				int retention = 30;
				String separator = ",";
				String documentTag = "";
				String worksheet = "";
				boolean isDeliverable = false;
				boolean isOutputHeader = true;
				boolean isOutputEmpty = true;
				boolean isNoEventStatus = false;
	
				@SuppressWarnings("rawtypes")
				Iterator attributes = element.getAttributes();
				
				while (attributes.hasNext()) {
					Attribute attribute = (Attribute)attributes.next();
					if (attribute.getName().equals(ATTRIBUTE_LOG_NAME)) {
						logName = attribute.getValue();
					} else if (attribute.getName().equals(ATTRIBUTE_FILENAME)) {
						filename = attribute.getValue();
					} else if (attribute.getName().equals(ATTRIBUTE_MAX_ENTRIES)) {
						maxEntries = Integer.parseInt(attribute.getValue());
					} else if (attribute.getName().equals(ATTRIBUTE_RETENTION)) {
						retention = Integer.parseInt(attribute.getValue());
					} else if (attribute.getName().equals(ATTRIBUTE_SEPARATOR)) {
						separator = attribute.getValue();
					} else if (attribute.getName().equals(ATTRIBUTE_DOCUMENT_TAG)) {
						documentTag = attribute.getValue();
					} else if (attribute.getName().equals(ATTRIBUTE_WORKSHEET)) {
						worksheet = attribute.getValue();
					} else if (attribute.getName().equals(ATTRIBUTE_DELIVERABLE)) {
						if (StringUtils.isNotEmpty(attribute.getValue())) {
							isDeliverable = parseXmlBoolean(attribute.getValue(), isDeliverable);
						}
					} else if (attribute.getName().equals(ATTRIBUTE_OUTPUT_HEADER)) {
						if (StringUtils.isNotEmpty(attribute.getValue())) {
							isOutputHeader = parseXmlBoolean(attribute.getValue(), isOutputHeader);
						}
					} else if (attribute.getName().equals(ATTRIBUTE_OUTPUT_EMPTY)) {
						if (StringUtils.isNotEmpty(attribute.getValue())) {
							isOutputEmpty = parseXmlBoolean(attribute.getValue(), isOutputEmpty);
						}
					} else if (attribute.getName().equals(ATTRIBUTE_NO_EVENT_STATUS)) {
						if (StringUtils.isNotEmpty(attribute.getValue())) {
							isNoEventStatus = parseXmlBoolean(attribute.getValue(), isNoEventStatus);
						}
					}
				}
				
				List<FlexLogField> fields = new ArrayList<FlexLogField>();
				FlexLogField field = null;
				
				XMLEvent event = null;
	
				try {
					do {
						event = reader.nextEvent();
						field = null;
	
						if (event.isStartElement() && event.asStartElement().getName().equals(ELEMENT_FIELD)) {
							field = new FlexLogField();
							
							try {
								@SuppressWarnings("rawtypes")
								Iterator attributesOfField = event.asStartElement().getAttributes();
								
								while (attributesOfField.hasNext()) {
									Attribute attribute = (Attribute)attributesOfField.next();
									if (attribute.getName().equals(ATTRIBUTE_CLOUD_LOG_ALIAS)) {
										field.setCloudLogAlias(attribute.getValue());
									} else if (attribute.getName().equals(ATTRIBUTE_ETV_XTT_ALIAS)) {
										field.setEtvXttAlias(attribute.getValue());
									}
								}
								
								event = reader.nextEvent();
								
								do {
									if (event.isStartElement()) {
										QName childOfField = event.asStartElement().getName();
										
										if (ELEMENT_PARAMETER.equals(childOfField)) {
											do {
												event = reader.nextEvent();
												field.setParameter(event.asCharacters().getData());
											} while (!event.isCharacters());
										} else if (ELEMENT_HEADER.equals(childOfField)) {
											do {
												event = reader.nextEvent();
												field.setHeader(event.asCharacters().getData());
											} while (!event.isCharacters());
										}
									}
	
									event = reader.nextEvent();
									
								} while (!event.isEndElement() || (event.isEndElement() && !event.asEndElement().getName().equals(ELEMENT_FIELD)));
							} catch (XMLStreamException e) {
								throw new FlexLogConfigurationException("Error reading Field element", e);
							}
	
							fields.add(field);
						}
					} while (!event.isEndElement() || (event.isEndElement() && !event.asEndElement().getName().equals(ELEMENT_FLEXLOG)));
				} catch (XMLStreamException e) {
					throw new FlexLogConfigurationException("Error reading Field element", e);
				}
				
				logs.add(new FlexLog(logName, fields, maxEntries, retention, filename, separator, documentTag, worksheet, isDeliverable, isOutputHeader, isOutputEmpty, isNoEventStatus));
			}
			
		}
		
		return logs;
	}


	private StartElement getElement(QName name, String sourceName) throws FlexLogConfigurationException {
		StartElement startElement = null;
		XMLEvent event = null;

		try {
			while (reader.hasNext()) {
				event = reader.nextEvent();
				if (event.isStartElement()) {
					startElement = event.asStartElement();
					break;
				} else if (event.isEndElement()) {
					break;
				}
			}
		} catch (XMLStreamException e) {
    		log.error(e.getMessage(), e);
			throw new FlexLogConfigurationException("Error while attempting to locate root element in " + sourceName, e);
		}
		
		if (event.isEndDocument() || (event.isEndElement() && event.asEndElement().getName().equals(ELEMENT_FLEXLOGS))) {
			startElement = null;
		} else if (startElement == null) {
			throw new FlexLogConfigurationException("Unable to find element " + name + " in " + sourceName );			
		} else {
			if (!startElement.getName().equals(name)) {
				throw new FlexLogConfigurationException("Unexpected element " + name + " in " + sourceName, startElement);
			}
		}
		
		return startElement;		
	}
	
	private boolean parseXmlBoolean(String xmlValue, boolean defaultValue) {
		boolean returnValue = defaultValue;
		
		switch (xmlValue.toLowerCase()) {
			case "true":
				returnValue = true;
				break;
				
			case "yes":
				returnValue = true;
				break;
				
			case "1":
				returnValue = true;
				break;
				
			default:
				returnValue = false;
				break;
		}
		
		return returnValue;
	}
}
