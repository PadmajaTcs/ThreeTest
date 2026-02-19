package com.workday.custom.mdt;

import static com.capeclear.assembly.annotation.Component.Type.mediation;
import static com.workday.custom.mdt.Constants.ATTR_ADD_BOM;
import static com.workday.custom.mdt.Constants.ATTR_APPLY_ETV;
import static com.workday.custom.mdt.Constants.ATTR_APPLY_XTT;
import static com.workday.custom.mdt.Constants.ATTR_ATT_EVENT_WID;
import static com.workday.custom.mdt.Constants.ATTR_ATT_OWNER;
import static com.workday.custom.mdt.Constants.ATTR_ATT_OWNER_TYPE;
import static com.workday.custom.mdt.Constants.ATTR_ATT_RETENTION;
import static com.workday.custom.mdt.Constants.ATTR_ATT_SEVERITY;
import static com.workday.custom.mdt.Constants.ATTR_ATT_TARGETS;
import static com.workday.custom.mdt.Constants.ATTR_ATT_TARGETS_TYPE;
import static com.workday.custom.mdt.Constants.ATTR_CONTENT_TYPE;
import static com.workday.custom.mdt.Constants.ATTR_DELIVERABLE;
import static com.workday.custom.mdt.Constants.ATTR_DESCRIPTION;
import static com.workday.custom.mdt.Constants.ATTR_DISCARD;
import static com.workday.custom.mdt.Constants.ATTR_FILENAME;
import static com.workday.custom.mdt.Constants.ATTR_HREF;
import static com.workday.custom.mdt.Constants.ATTR_LABELS;
import static com.workday.custom.mdt.Constants.ATTR_PLAIN_TEXT;
import static com.workday.custom.mdt.Constants.ATTR_RETRIEVED;
import static com.workday.custom.mdt.Constants.ATTR_SEC_REFS;
import static com.workday.custom.mdt.Constants.ATTR_SEC_REF_TYPE;
import static com.workday.custom.mdt.Constants.ELT_CLOUD_LOG;
import static com.workday.custom.mdt.Constants.ELT_FILE;
import static com.workday.custom.mdt.Constants.MDTO_ADD_BOM;
import static com.workday.custom.mdt.Constants.MDTO_APPLY_ETV;
import static com.workday.custom.mdt.Constants.MDTO_APPLY_XTT;
import static com.workday.custom.mdt.Constants.MDTO_CONTENT_TYPE;
import static com.workday.custom.mdt.Constants.MDTO_DISCARD;
import static com.workday.custom.mdt.Constants.MDTO_HAS_OUTPUT;
import static com.workday.custom.mdt.Constants.MDTO_HREF;
import static com.workday.custom.mdt.Constants.MDTO_NAMESPACE;
import static com.workday.custom.mdt.Constants.MDTO_PROP_ATT_DETAILS;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayDeque;
import java.util.HashSet;
import java.util.Queue;
import java.util.Set;
import java.util.regex.Pattern;

import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;
import javax.xml.stream.XMLStreamWriter;
import javax.xml.transform.Source;
import javax.xml.transform.stream.StreamSource;

import org.apache.commons.compress.utils.IOUtils;

import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.capeconnect.attachments.io.FileBackedManagedData;
import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationMessage;
import com.capeclear.mediation.impl.DataHandlerSource;
import com.capeclear.xml.utils.XmlUtils;
import com.workday.custom.charutils.CharacterUtils;


/**
 * Process a message containing an MDTO directive
 */
@Component(
        name = "ProcessMDTOFile",
        type = mediation,
        toolTip = "",
        scope = "prototype",
        smallIconPath = "icons/GetFileMetadata_16.png",
        largeIconPath = "icons/GetFileMetadata_24.png"
        )
public class ProcessMDTOFile {
	Logger logger = LogControl.getLogger( getClass() );
	
	/**
	 * The Set of attributes which are valid on a MDTO File element
	 */
	
	static Set<QName>	validFileAttributes;
	
	/**
	 * The Set of attribtues which are valid on an MDTO CloudLog element
	 */
	
	static Set<QName>	validCloudLogAttributes;

    @ComponentMethod
    public void process(MediationContext ctx) {
    		MediationMessage msg = ctx.getMessage();
    		
    		MDTCloudLogs cloud_logs = MDTCloudLogs.getCloudLogs(ctx);
    		//
    		// Property which indicates if output has been generated from this step.
    		//
    		// Output will be classed as having been generated if
    		//  1) The input message contained an mdto:File as it's root element, and
    		//  2) The processing of that element caused at least one byte to be output
    		//
    		
    		boolean has_output = false;
    		
    		//
    		// Obtain a stream on the incoming MDTO file
    		//
    		
    		@SuppressWarnings("unchecked")
		Class<Source> req_classes[] = new Class[] { StreamSource.class };
    		StreamSource source = (StreamSource)msg.getRootPart( req_classes );
    		XMLStreamReader reader = null;
    		
    		try {
			reader = XmlUtils.getXMLInputFactory().createXMLStreamReader( source.getInputStream() );

			//
			// The root tag should be a File or CloudLog element.  Anything else is currently considered an error
			// TODO: Introduce handling for mdto:PutIntegrationMessage
			// TODO: Introduce handling for mdto:WorkdayWebService

			reader.nextTag();
			QName name = reader.getName();
			if ( name.equals( ELT_FILE ) ) {
				//
				// Test whether any unrecognised attributes are present on the element
				//
				
				validateElementAttributes( reader, validFileAttributes);
				
				MDTOFileAttachment attachment = new MDTOFileAttachment();
				attachment.parseAttributes(reader);
				ctx.setProperty( MDTO_PROP_ATT_DETAILS, attachment);
				
//				String filename = reader.getAttributeValue(MDTO_NAMESPACE, ATTR_FILENAME);
//				
//				if ( attachment.getFilename() == null) {
//					throw new RuntimeException("Required attribute 'filename' is missing");
//				}
				
				//
				// Process attributes for which values are passed through onto context properties
				//
				
				String attr_names[] = new String[] {
						ATTR_HREF, ATTR_CONTENT_TYPE
				};
				String prop_names[] = new String[] {
						MDTO_HREF, MDTO_CONTENT_TYPE
				};

				for(int i=0; i<prop_names.length; i++) {
					String prop_name = prop_names[i];
					String attr_name = attr_names[i];
					
					String value = reader.getAttributeValue(MDTO_NAMESPACE, attr_name);
					if ( value == null ) {
						ctx.removeProperty(prop_name);
					}
					else {
						ctx.setProperty(prop_name, value);
					}
				}
				
				String boolean_attr_names[] = new String[] {
					ATTR_APPLY_ETV, ATTR_APPLY_XTT, ATTR_ADD_BOM, ATTR_DISCARD
				};
				String boolean_prop_names[] = new String[] {
					MDTO_APPLY_ETV, MDTO_APPLY_XTT, MDTO_ADD_BOM, MDTO_DISCARD
				};
				
				for (int i=0; i< boolean_attr_names.length; i++) {
					String prop_name = boolean_prop_names[i];
					String attr_name = boolean_attr_names[i];
					
					if ( reader.getAttributeValue(MDTO_NAMESPACE, attr_name) == null ) {
						ctx.removeProperty( prop_name );
					}
					else {
						ctx.setProperty(prop_name, XmlHelper.getAttributeAsBoolean(reader, MDTO_NAMESPACE, attr_name) );	
					}
				}
				
				//
				// Determine whether the contents of the XML should be processed as plain text rather than XML
				//
				
				boolean plain_text = XmlHelper.getAttributeAsBoolean(reader, MDTO_NAMESPACE, ATTR_PLAIN_TEXT);
				
				//
				// If an href attribute is present then we read the message from that
				//
				
				String href = (String)ctx.getProperty( MDTO_HREF );
				String content_type = (String)ctx.getProperty( MDTO_CONTENT_TYPE );
//				String filename = attachment.getFilename();
//				if ( filename == null ) {
//					filename = "unnamed file";
//				}
				
				if ( href != null ) {
					if ( content_type == null ) {
						throw new RuntimeException("Attribute 'contentType' must be specified when using 'href'");
					}
					

					//
					// Ignore the rest of the file
					//
					reader.close();
					//
					// Now create the new message from the specified URL
					//
					
					URL url = null;
					try {
						url = new URL(href);

						String protocol = url.getProtocol().toLowerCase();
						if ( ! (protocol.equals("file") || protocol.equals("mctx") ) ) {
							throw new XmlProcessingException("Protocol " + protocol + " is not allowed for the href attribute.  Only file and mctx may be used", reader.getLocation() );
						}
					}
					catch ( MalformedURLException mue) {
						throw new XmlProcessingException("Invalid URL specified for href=\"" + href + '"', reader.getLocation() );
					}
					
					FileBackedManagedData fbmd = new FileBackedManagedData( content_type );
	    				ctx.addDisposable(fbmd);
	    				
					try (	InputStream input = url.openStream();
							OutputStream output = fbmd.getOutputStream();) {
						IOUtils.copy(input,  output);
	    					msg.setRootPart(new DataHandlerSource(fbmd.getDataSource()), fbmd.getContentType() );
	    					
	    					input.close();
	    					has_output = msg.getLength() > 0;
	    					
	    					String url_filename = url.getFile();
	    					if ( url_filename != null ) {
		    					//
		    					// If we've successfuly retrieved the file we can now remove it from the filesystem.  The cleanup on TempDirectory will
	    						// remove any files which cannot be deleted
		    					//
		    					
		    					File tmp_file = new File(url_filename);
		    					if ( tmp_file.exists() ) {
		    						tmp_file.delete();
		    					}
	    					}

					}
					catch (Exception e) {
						throw new XmlProcessingException("Unable to retrieve file \"" + href + "\" for " + getFilenameForError(attachment), reader.getLocation() );
					}
				}
				else if ( plain_text ) {
					try {
						has_output = extractTextContent(reader, ctx, content_type, msg);
					} catch (IOException e) {
						throw new XmlProcessingException("Error extracing text content from File element for " + getFilenameForError(attachment), reader.getLocation(), e);
					}
				}
				else {
					//
					// Must be XML content
					//
					try {
						has_output = extractElementContents(reader, ctx, content_type, msg, cloud_logs);	
					}
					catch (Exception e) {
						throw new XmlProcessingException("Error extracing text content from File element for " + getFilenameForError(attachment), reader.getLocation(), e);
					}

				}
				
				//
				// TODO:  Default the filename in a usable way
				//
				
				if ( attachment.getFilename() == null ) {
					attachment.setFilename( "unnamedfile" );
				}
				
				msg.setHeader("Content-Disposition", "attachment; filename=\"" +  attachment.getFilename()  + '\"');
			}
			else if ( name.equals(ELT_CLOUD_LOG) ) {
				processCloudLog(reader, ctx, cloud_logs);
			}
			else {
				throw new RuntimeException("Root element must be " + ELT_FILE.toString() + " or " + ELT_CLOUD_LOG.toString() + " but was " + name.toString() );
			}

		} catch (Throwable t) {
			final String err_msg = "An exception occurred processing MDTO:Files content";
			logger.error(err_msg, t);
			if ( t instanceof RuntimeException) {
				throw (RuntimeException)t;
			}
			else {
				throw new RuntimeException(err_msg, t);
			}
		}
    		finally {
    			if ( reader != null ) {
    				try { reader.close(); } catch (XMLStreamException xse) {}
    			}
    		}
    		
    		ctx.setProperty(MDTO_HAS_OUTPUT, has_output ? Boolean.TRUE:Boolean.FALSE);
    		
    }
    
    static String getFilenameForError(FileAttachment attachment) {
    		String filename = attachment.getFilename();
    		String filename_msg = "";
    		if ( filename == null ) {
    			filename_msg = "unnamed file";
    		}
    		else {
    			filename_msg = "file \"" + filename + '"';
    		}
    		return filename_msg;
    }
    
    
    // TODO:  Add reporting of position of errors
    
    void processCloudLog(XMLStreamReader reader, MediationContext ctx, MDTCloudLogs cloud_logs) {
	    	//
	    	// Test for the presence of invalid attributes
	    	//
    		validateElementAttributes(reader, validCloudLogAttributes);
    		
	    	//
	    	// attributes controlling properties of the log itself
	    	//
    	
    		String	log_name = reader.getAttributeValue(MDTO_NAMESPACE, "name");
    		String	log_type = reader.getAttributeValue(MDTO_NAMESPACE, "type");
    		
    		//
    		// Attributes controling message output
    		//
    		
    		String	severity = reader.getAttributeValue(MDTO_NAMESPACE, "level");
    		String	message = reader.getAttributeValue(MDTO_NAMESPACE, "message");
    		String	detail = reader.getAttributeValue(MDTO_NAMESPACE, "detail");
    		String	ref_id = reader.getAttributeValue(MDTO_NAMESPACE, "referenceId");
    		
    		MDTCloudLogs.CloudLog log = cloud_logs.getCloudLog(log_name);
    		
    		//
    		// Get the attachment configuration
    		//
    		
    		((MDTOFileAttachment)log.getAttachmentConfiguration()).parseAttributes(reader);
    		
    		if ( log_type != null ) {
    			try {
    				log.setType(log_type);
    			}
    			catch (IllegalArgumentException iae) {
    				throw new RuntimeException("Invalid value \"" + log_type + "\" for CloudLog type.  Value must be one of html, csv, excel", iae);
    			}
    		}
    		
    		
    		if ( log_type != null ) {
    			log.setType( log_type );
    		}
    		
    		if ( message != null ) {
	    		MDTCloudLogs.CloudLogMessage msg = new MDTCloudLogs.CloudLogMessage(message);
	    		if ( severity != null ) {
	    			try {
	    				msg.setLevel(severity);
	    			}
	    			catch (IllegalArgumentException iae) {
	    				throw new RuntimeException("Invalid value \"" + severity + "\" for CloudLog severity.  Value must be one of info,error,warning,debug", iae );
	    			}
	    		}
	    		
	    		if ( detail != null ) {
	    			msg.setDetails(detail);
	    		}
	    		
	    		if ( ref_id != null ) {
	    			msg.setReferenceId(ref_id);
	    		}
	    		

	    		log.addMessage(msg);
		}
    		
    		//
    		// Skip to the end element.  Any content other than whitespace characters is an error
    		//
    		
    		try {
    			do {
    				reader.nextTag();
    				if ( reader.isStartElement() ) {
    					throw new RuntimeException("Element content is forbidden within a CloudLog element");
    				}
    				
    			} while ( !reader.isEndElement() );
    			
    		}
    		catch (XMLStreamException xse) {
    			throw new RuntimeException("Content is forbidden within a CloudLog element", xse);
    		}
    }
    
    /**
     * Extract the contents of an MDTO File element as plain text.  Only character data and CDATA content will be output
     * @param reader
     * @param ctx
     * @param content_type
     * @param msg
     * @return
     * @throws IOException
     * @throws XMLStreamException
     */
    boolean extractTextContent(XMLStreamReader reader, MediationContext ctx, String content_type, MediationMessage msg) throws IOException, XMLStreamException {
		FileBackedManagedData fbmd = new FileBackedManagedData( (content_type == null) ? "text/xml" : content_type);
		ctx.addDisposable(fbmd);
		boolean has_output = false;
		
		try (Writer writer = new OutputStreamWriter( fbmd.getOutputStream(), CharacterUtils.getCharacterEncodingFromContentType( content_type ) ) ) {
			int event;
			do {
				event = reader.next();
				switch (event ) {
					case XMLStreamReader.CDATA:
					case XMLStreamReader.CHARACTERS:
						has_output = true;
						writer.write( reader.getText() );
						break;
				}
			} while (!reader.isEndElement() );
		}
		
		msg.setRootPart( new DataHandlerSource(fbmd.getDataSource()), fbmd.getContentType() );
		
		return has_output;

    }
    
    boolean extractElementContents(XMLStreamReader reader, MediationContext ctx, String content_type, MediationMessage msg, MDTCloudLogs cloud_logs) throws XMLStreamException, IOException {
		FileBackedManagedData fbmd = new FileBackedManagedData( (content_type == null) ? "text/xml" : content_type);
		ctx.addDisposable(fbmd);

		int level = 1;
		int event;
		boolean has_elements = false;
		
		XMLStreamWriter xml_writer = null;
		OutputStreamWriter text_writer = null;
		
		Queue<SimpleData> queue = new ArrayDeque<SimpleData>();
		//
		// regex Pattern to detect the presence of non-whitespace characters
		//
		Pattern non_whitespace = Pattern.compile(".*\\S.*");
		do {
			event = reader.next();
			switch ( event ) {
			case XMLStreamReader.CHARACTERS:
				break;
			case XMLStreamReader.END_ELEMENT:
				--level;
				break;
			case XMLStreamReader.START_ELEMENT:
				has_elements = true;
				++level;
				//
				// We've got an XML document so if there is content in the queue then create a new document then
				// flush the existing events before writing our element
				//
				if ( queue != null ) {
					//
					// TODO: Set the character encoding from the specified content-type
					//
					xml_writer = XmlUtils.getXMLOutputFactory().createXMLStreamWriter( fbmd.getOutputStream(), CharacterUtils.getCharacterEncodingFromContentType(content_type) );

					for( SimpleData d : queue) {
						d.writeTo(xml_writer);
					}
					queue = null;
				}
				break;
			}
			
			if ( level != 0 ) {
				if ( queue != null ) {
					switch (event) {
					case XMLStreamReader.CHARACTERS:
						//
						// If we get non-whitespace characters here then it must mean that we're dealing with a plain text document
						//
						String char_data = reader.getText();
						if ( non_whitespace.matcher( char_data ).find() ) {
							//
							// If we've got non-blank data before the root element then we're dealing with non-XML data
							// Write out any previously encountered whitespace and then copy the rest of the file up to
							// the end tag for the root element
							//
							text_writer = new OutputStreamWriter(fbmd.getOutputStream(), CharacterUtils.getCharacterEncodingFromContentType(content_type));
							for(SimpleData d : queue) {
								d.writeTo(text_writer);
							}
							queue = null;
							text_writer.write( char_data );
						}
						else {
							queue.add( new CharacterData( reader.getText() ) );								
						}
						break;
					case XMLStreamReader.COMMENT:
						queue.add( new CommentData( reader.getText()));
						break;
					case XMLStreamReader.PROCESSING_INSTRUCTION:
						queue.add( new ProcessingInstructionData( reader.getPITarget(), reader.getPIData() ) );
						break;
					}
				}
				else if ( xml_writer != null ){
					switch (event ) {
					case XMLStreamReader.CHARACTERS:
						xml_writer.writeCharacters( reader.getText() );
						break;
					case XMLStreamReader.CDATA:
						xml_writer.writeCData( reader.getText() );
						break;
					case XMLStreamReader.COMMENT:
						xml_writer.writeComment( reader.getText( ));
						break;
					case XMLStreamReader.END_ELEMENT:
						xml_writer.writeEndElement();
						break;
					case XMLStreamReader.NAMESPACE:
						break;
					case XMLStreamReader.PROCESSING_INSTRUCTION:
						String data = reader.getPIData();
						if ( data != null ) {
							xml_writer.writeProcessingInstruction( reader.getPITarget(), data);
						} else {
							xml_writer.writeProcessingInstruction( reader.getPITarget() );
						}
						break;
					case XMLStreamReader.START_ELEMENT:
						has_elements = true;
						QName elt_name = reader.getName();
						//
						// If this is a CloudLog element then process that
						if ( elt_name.equals( ELT_CLOUD_LOG) ) {
							processCloudLog(reader, ctx, cloud_logs);
							--level;
						}
						else {
							String prefix = elt_name.getPrefix();
							String ns = elt_name.getNamespaceURI();
							String local = elt_name.getLocalPart();
							if ( prefix.length() == 0 ) {
								if ( ns.length() == 0 ) {
									xml_writer.writeStartElement( local );
								}
								else {
									xml_writer.writeStartElement(ns, local );
								}
							}
							else {
								xml_writer.writeStartElement(prefix, local, ns);
							}
	
							for(int i=0; i<reader.getAttributeCount(); i++) {
								String attr_prefix = reader.getAttributePrefix(i);
								String attr_ns = reader.getAttributeNamespace(i);
								String attr_local = reader.getAttributeLocalName(i);
								String attr_value = reader.getAttributeValue(i);
								
								if ( attr_prefix.length() == 0 ) {
									if ( attr_ns.length() == 0 ) {
										xml_writer.writeAttribute(attr_local, attr_value);
									}
									else {
										xml_writer.writeAttribute(attr_ns,  attr_local, attr_value);
									}
								}
								else {
									xml_writer.writeAttribute(attr_prefix,  attr_ns, attr_local, attr_value);
								}
							}
						}

					}

				}
				else if ( text_writer != null ) {
					switch (event) {
					case XMLStreamReader.CHARACTERS:
						text_writer.write( reader.getText() );
						break;
					default:
						throw new RuntimeException("Found XML content within plain text output file");
					}
				}
			}
		} while ( ! ( ( level == 0) && (event == XMLStreamReader.END_ELEMENT )) );
		
		if ( xml_writer != null ) {
			xml_writer.flush();
			xml_writer.close();
		}
		
		if ( text_writer != null ) {
			text_writer.flush();
			text_writer.close();
		}
		
		//
		// If the content-type was not explicitly of if we have an XML document then we populate it with text/xml for XML documents and text/plain for non-XML documents
		// If the XML is converted (for example by XTT) into a text document later in it's life then any content type specified with mdto:contentType will be
		// applied at that stage prior to storing the output document.
		//
		
		if ( ( content_type == null ) || has_elements ) {
			fbmd.setContentType( has_elements ? "text/xml" : "text/plain" );
		}
		msg.setRootPart( new DataHandlerSource(fbmd.getDataSource()), fbmd.getContentType() );
		return has_elements;
    }
	

    
    static void setHeaderFromAttribute(XMLStreamReader reader, MediationMessage msg, String hdr_name, String attr_name) {
		String value = reader.getAttributeValue(MDTO_NAMESPACE, hdr_name);
		
		if ( (value != null) && value.trim().length() > 0 ) {
			msg.setHeader( hdr_name, value);
		}   	
    }
    
    static void validateElementAttributes(XMLStreamReader reader, Set<QName> valid_attributes) {
    		StringBuilder builder = null;
    		
    		QName name;
    		for(int i=reader.getAttributeCount()-1; i>=0; i--) {
    			name = reader.getAttributeName(i);
    			if ( !valid_attributes.contains(name) ) {
    				if ( builder == null ) {
    					builder =
    						new StringBuilder(160)
    						.append( "The element " )
    						.append( reader.getName().toString() )
    						.append( " contains attribute(s) which are not allowed on this element: " )
    						.append( name.toString() );
    				}
    				else {
    					builder.append(", ");
    					builder.append( name );
    				}
    			}
    		}
    		
    		if ( builder != null ) {
    			throw new RuntimeException( builder.toString() );
    		}
    }
    
    
    
    abstract static class SimpleData {
    		String value;
    		SimpleData(String value) {
    			this.value = value;
    		}
    		
    		abstract void writeTo(XMLStreamWriter writer) throws XMLStreamException ;
    		
    		void writeTo(OutputStreamWriter writer) throws IOException {
    			throw new UnsupportedOperationException("Invalid document: non-blank character data detected before root element or comments/processing-instructions found in plain text document");
    		}
    }
    
    static class CharacterData extends SimpleData {
    		CharacterData(String value) { super(value); }
    		
    		@Override
    		void writeTo(XMLStreamWriter writer) throws XMLStreamException {
    			writer.writeCharacters(value);
    		}
    		
    		@Override
    		void writeTo(OutputStreamWriter writer) throws IOException {
    			writer.write( value );
    		}
    }
    
    static class ProcessingInstructionData extends SimpleData {
	    	String data;
	    	
//    		ProcessingInstructionData(String target) { super(target); }
    		ProcessingInstructionData(String target, String data) {
    			super(target);
    			this.data = data;
    		}
    		
    		@Override
    		void writeTo(XMLStreamWriter writer) throws XMLStreamException {
    			if ( data == null ) {
    				writer.writeProcessingInstruction(value);
    			}
    			else {
    				writer.writeProcessingInstruction(value, data);
    			}
    		}
    }
    
    static class CommentData extends SimpleData {
		CommentData(String value) { super(value); }
		
		@Override
		void writeTo(XMLStreamWriter writer) throws XMLStreamException {
			writer.writeComment(value);
		}
    }
    
    static {
	    	/*
	    	 * Attributes valid for document attachments which are valid on both File and CloudLog elements 
	    	 */
    		String attachment_attributes[] = {
    				ATTR_ATT_EVENT_WID, ATTR_ATT_SEVERITY, ATTR_DELIVERABLE, ATTR_DESCRIPTION, ATTR_FILENAME,
    				ATTR_LABELS, ATTR_ATT_RETENTION, ATTR_RETRIEVED, ATTR_SEC_REFS, ATTR_SEC_REF_TYPE,ATTR_ATT_TARGETS, ATTR_ATT_TARGETS_TYPE,
    				ATTR_ATT_OWNER, ATTR_ATT_OWNER_TYPE
    		};
    		/*
    		 * Attributes specific to the File element
    		 */
    		String file_attributes[]= {
    				ATTR_HREF, ATTR_CONTENT_TYPE, ATTR_APPLY_ETV, ATTR_APPLY_XTT, ATTR_ADD_BOM, ATTR_DISCARD, ATTR_PLAIN_TEXT
    		};
    		/*
    		 * Attributes specific to the CloudLog element
    		 */
    		String cloudlog_attributes[] = {
    	    		"name", "type", "level", "message", "detail", "referenceId"
    		};
    		
    		validFileAttributes = new HashSet<QName>( attachment_attributes.length + file_attributes.length );
    		validCloudLogAttributes = new HashSet<QName>( attachment_attributes.length + cloudlog_attributes.length );
    		
    		addToSet( validFileAttributes, attachment_attributes );
    		addToSet( validFileAttributes, file_attributes );
    		
    		addToSet( validCloudLogAttributes, attachment_attributes );
    		addToSet( validCloudLogAttributes, cloudlog_attributes );
    }
    
    static void addToSet(Set<QName> set, String names[]) {
    		for( String name:names ) {
    			set.add( new QName( MDTO_NAMESPACE, name) );
    		}
    }
    

}
