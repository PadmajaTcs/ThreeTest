package com.workday.custom.step;

import static com.capeclear.assembly.annotation.Component.Type.mediation;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PushbackInputStream;
import java.util.ArrayDeque;
import java.util.Queue;

import javax.xml.stream.XMLEventReader;
import javax.xml.stream.XMLEventWriter;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.StartDocument;
import javax.xml.stream.events.XMLEvent;
import javax.xml.transform.stream.StreamSource;

import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.capeconnect.attachments.io.FileBackedManagedData;
import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationMessage;
import com.capeclear.mediation.impl.DataHandlerSource;
import com.capeclear.xml.utils.XmlUtils;
import com.workday.custom.charutils.BOMUtils;
import com.workday.custom.charutils.CharacterUtils;
import com.workday.custom.util.IOUtils;


/**
 * Custom mediation step used to configurably alter the content-type of the current message.
 * 
 * Note that this bean ignores the configuring of the following custom step properties:
 * <ul>
 * <li>Input</li>
 * <li>Output</li>
 * <li>Output Mimetype</li>
 * </ul>
 */
@Component(
        name = "ChangeCharacterEncoding",
        type = mediation,
        toolTip = "Configurably change the character encoding of the incoming message",
        scope = "prototype",
        smallIconPath = "icons/ChangeCharacterEncoding_16.png",
        largeIconPath = "icons/ChangeCharacterEncoding_24.png"
        )
public class ChangeCharacterEncoding {
	/**
	 * The name of the context property which contains the Configuration.  This property will be used if the config data member has not been
	 * assigned.
	 */
	
	public String	configPropertyName;
	
	/**
	 * Configuration data.  This means of configuring the custom step should not be used if the step is to be used multi-threaded and
	 * where the configuration may differ between concurrently executing threads
	 */
	
	Configuration beanConfig;

	Logger	log = LogControl.getLogger( getClass() );
	
	static final String EXCEPTION_LOG_MSG = "An error occurred processing, or determining the need for, changing the character encoding %s";

    /**
     * This method is called by the Assembly framework to convert the character encoding, or add a BOM to, a non-XML text message
     * 
     */
    @ComponentMethod
    public void processText(MediationContext ctx) {
    		process( ctx,
    			new MessageProcessor() {
	    			public boolean processMessage(Configuration config, MediationContext ctx, MediationMessage msg, String input_encoding, String output_encoding) {
	    				boolean changed = false;
	    				
	 		    		if ( config.isRemoveBOM() || config.isAddBOM() || ! input_encoding.equals(output_encoding) ) {
	 		    			
	 		    			try {
		 		    			//
		 		    			// First see if we have a BOM on the incoming message
		 		    			//
	 		    				MessageStatus msg_status = new MessageStatus().processBOM(config, msg, input_encoding, output_encoding);
	 		    				
	 		    				//
	 		    				// If any changes are required to the input message then rewrite it
	 		    				//
	 		    				
    							if ( msg_status.rewrite ) {
    								
	    				    			FileBackedManagedData fbmd = new FileBackedManagedData( config.getTargetContentType() );
	    				    			ctx.addDisposable(fbmd);
    				    			
								try (	@SuppressWarnings("unchecked")
	 		    							InputStream in = ((StreamSource)msg.getMessage(new Class[] { StreamSource.class })).getInputStream();
										OutputStream out = fbmd.getOutputStream() ) {
									//
									// If a BOM is to be removed then skip over the existing BOM
									//
									
									
									if ( config.isRemoveBOM() && msg_status.hasBOM() ) {
										byte skip[] = new byte[msg_status.getBOMLength()];
										IOUtils.read(in, skip);
									}
									
									//
									// Add a BOM if one is required
									//
									
									if ( config.isAddBOM() ) {
										out.write( getBOM( output_encoding) );
									}
									
									if ( msg_status.transcode ) {
										IOUtils.copy(in, msg_status.effectiveInputEncoding, out, output_encoding);
									}
									else {
										IOUtils.copy(in, out);
									}
									out.flush();
									out.close();
									msg.setRootPart(new DataHandlerSource(fbmd.getDataSource()), fbmd.getContentType() );
				    					changed = true;
								}
							}

	 		    			}
	 		    			catch (IOException io_e) {
	 		    				throw new RuntimeException("Error changing character encoding: " + io_e.getMessage(), io_e);
	 		    			}
	 		    		}
							
	 		    		return changed;
				}
    		});
    }

    @ComponentMethod
    public void processXml(MediationContext ctx) {
    	//
    	// An XML input message could have the character encoding specified in the XML prolog, a BOM or the configured input encoding.
    	// We treat the actual encoding as the first of those which is detected
    	//
		process(ctx,
    			new MessageProcessor() {
    				public boolean processMessage(Configuration config, MediationContext ctx, MediationMessage msg, String input_encoding, String output_encoding) {
 		    			//
 		    			// First see if we have a BOM on the incoming message
 		    			//
    					try {
		    				MessageStatus msg_status = new MessageStatus().processBOM(config, msg, input_encoding, output_encoding);
		    				
	 		    			try(	@SuppressWarnings("unchecked")
			    				InputStream input = ((StreamSource)msg.getMessage(new Class[] { StreamSource.class })).getInputStream() ) {
	 		    				
	 		    				//
	 		    				// If we detected a BOM then skip over the BOM ready for the XML processing
	 		    				//
	 		    				
	 		    				if ( msg_status.hasBOM() ) {
	 		    					IOUtils.read(input, new byte[ BOMUtils.getBOMForEncoding( msg_status.encodingFromBOM).length ] );
	 		    				}
							
							//
							// For XML messages we always need to process a little the content since the character encoding can be specified within the XML prolog
							//
							
							XMLEventReader reader = XmlUtils.getXMLInputFactory().createXMLEventReader( input );
			    				Queue<XMLEvent>	event_queue = new ArrayDeque<XMLEvent>();
			    				boolean changed = false;
			    				
			    				msg_status.processXML(config, reader, event_queue);
		    				
			    				if ( msg_status.rewrite ) {
					    			FileBackedManagedData fbmd = new FileBackedManagedData( config.getTargetContentType() );
					    			ctx.addDisposable(fbmd);
					    			
								try (	OutputStream out = fbmd.getOutputStream() ) {
									//
									// Add a BOM if one is required
									//
									if ( config.isAddBOM() ) {
										out.write( getBOM(output_encoding) );
									}
									    		    				
			    		    				XMLEventWriter writer = XmlUtils.getXMLOutputFactory().createXMLEventWriter(out, output_encoding);
			    		    				
			    		    				//
			    		    				// Write any events that we've captured so far to the output rewriting the StartDocument if we had one
			    		    				//
			    		    				XMLEvent e = null;
			    		    				while ( (e = event_queue.poll()) != null ) {
			    		    					if ( e.isStartDocument() ) {
			    		    						StartDocument start = (StartDocument)e;
			    		    						if ( start.encodingSet()  && !start.getCharacterEncodingScheme().trim().equals( output_encoding) ) {
			    		    							e = XmlUtils.getXMLEventFactory().createStartDocument(output_encoding, start.getVersion() );
			    		    						}
			    		    					}
					    					writer.add( e );
			    		    				}
			    		    				//
			    		    				// Copy the remainder of the document
			    		    				//
			    		    				writer.add( reader );
			    		    				writer.flush();
			    		    				writer.close();
			    		    				changed = true;
			    		    				
			    		    			}
			    		    			catch (XMLStreamException xse) {
			    		    				throw new RuntimeException("Unable to rewrite XML: " + xse.getMessage(), xse);
			    		    			}
			    		    			
			    	    				msg.setRootPart(new DataHandlerSource(fbmd.getDataSource()), fbmd.getContentType() );
			    				}
			    	
			    				reader.close();
			    				return changed;
			    			}
    					}
		    			catch (Exception e) {
		    				throw new RuntimeException("Unable to read input XML: " + e.getMessage(), e);
		    			}
    			}
    		}  );
    }
    
    /**
     * Utility code common to processing text and XML messages
     * 
     * @param ctx
     * @param processor
     */
    
    void process(MediationContext ctx, MessageProcessor processor) {
	    	try {
	    		
	    		MediationMessage msg = ctx.getMessage();
	    		
			if ( msg.getNumberParts() > 1 ) {
				throw new RuntimeException("Multi-part message detected.  This bean can only process single-part messages");
			}
			
			Configuration config = null;
			if ( configPropertyName != null ) {
				Object o_config = ctx.getProperty( configPropertyName);
				if ( o_config == null ) {
					throw new RuntimeException("No configuration was assigned to the property \"" + configPropertyName + '"');
				}
				if ( ! (o_config instanceof Configuration ) ) {
					throw new RuntimeException("Property \"" + configPropertyName + "\" does not contain an instance of com.workday.custom.step.ChangeCharacterEncoding.Configuration" );
				}
				config = (Configuration)o_config;
			}
			else {
				if ( beanConfig == null ) {
					throw new RuntimeException("Configuration has not been created on either the bean or in a property in the MediationContext.");
				}
				config = beanConfig;
			}
			
			String input_encoding = CharacterUtils.getCharacterEncodingFromContentType( msg.getMimeType(0) ).toLowerCase();
			String output_encoding = CharacterUtils.getCharacterEncodingFromContentType( config.getTargetContentType() ).toLowerCase();

			processor.processMessage(config, ctx, msg, input_encoding, output_encoding);
			
			//
			// See if there's a need to change the mimetype on the message
			//
    			
			if ( !config.getTargetContentType().equals( msg.getMimeType(0) ) ) {
	    			msg.setMimeType(0, config.getTargetContentType() );
			}
	    	}
	    	catch (Exception e) {
    			String msg = String.format(EXCEPTION_LOG_MSG, e.getMessage() );
    			log.error(msg, e);
    			if ( ! (e instanceof RuntimeException ) ) {
    				throw new RuntimeException(msg, e);
    			}
    			else {
    				throw (RuntimeException)e;
    			}
	    	}
    }

	private byte[] getBOM(String output_encoding) {

		try {
			return BOMUtils.getBOMForEncoding(output_encoding);
		}
		catch (IllegalArgumentException iae) {
			throw new RuntimeException("Configured output encoding has no BOM: " + iae.getMessage(), iae);
		}
	}
    
    public Configuration getConfiguration() {
    		return beanConfig;
    }
    
    public void setConfiguration(Configuration config) {
    		this.beanConfig = config;
    }
    
    public String getConfigurationPropertyName() {
    		return configPropertyName;
    }
    
    public void setConfigurationPropertyName(String name) {
    		configPropertyName = name;
    }

	static public class Configuration {
		boolean	addBOM = false;
		boolean removeBOM = false;
		String	targetContentType = "text/xml; charset=utf-8";
		
		public boolean isAddBOM() {
			return addBOM;
		}

		public void setAddBOM(boolean addBOM) {
			this.addBOM = addBOM;
		}
		
		public boolean isRemoveBOM() {
			return removeBOM;
		}
		
		public void setRemoveBOM(boolean remove_bom) {
			removeBOM = remove_bom;
		}

		public String getTargetContentType() {
			return targetContentType;
		}

		public void setTargetContentType(String content_type) {
			this.targetContentType = content_type.toLowerCase();
		}
		
		public String getTargetEncoding() {
			return CharacterUtils.getCharacterEncodingFromContentType( targetContentType ) ;
		}
		
	}
	
	class MessageStatus {
		String	effectiveInputEncoding;
		String	encodingFromBOM;
		boolean	rewrite;
		boolean	transcode;
		
		MessageStatus() {}
		
		public MessageStatus processBOM(Configuration config, MediationMessage msg, String config_input_encoding, String config_output_encoding ) throws IOException {
			
			try(@SuppressWarnings("unchecked")
	 		    	InputStream in = ((StreamSource)msg.getMessage(new Class[] { StreamSource.class })).getInputStream()) {
				byte bom_bytes[] = new byte[5];
				IOUtils.read(in, bom_bytes);
				
				return checkRequiredActions( config, BOMUtils.findEncodingFromBOM( bom_bytes ), config_input_encoding, config_output_encoding);
			}

		}
		
		/**
		 * @return The length of the BOM, zero if no BOM has been detected
		 */
		
		public int getBOMLength() {
			int length = 0;
			if ( encodingFromBOM != null ) {
				byte bom[] = BOMUtils.getBOMForEncoding(encodingFromBOM);
				if ( bom != null ) {
					length = bom.length;
				}
			}
			return length;
		}
		
		public boolean hasBOM() {
			return encodingFromBOM != null;
		}
		
		private MessageStatus checkRequiredActions(Configuration config, String encoding_from_bom, String config_input_encoding, String config_output_encoding) {
			encodingFromBOM = encoding_from_bom;
			effectiveInputEncoding = (encoding_from_bom != null ) ? encoding_from_bom : config_input_encoding;
			
			rewrite = false;
			
			//
			// We need to modify the document under any of the following conditions:
			//  1. There is no BOM on the incoming file and we need one on the outgoing file
			//  2. There is a BOM on the incoming file but we do not require one on the outgoing file
			//  3. The input character encoding does not match the output character encoding
			
			//
			// If there was a BOM on the input then move the input stream over the input BOM
			//
			

			//
			// We need to change the current message if there is no BOM required on the output
			//

			rewrite = ( encoding_from_bom != null ) && !config.isAddBOM();
			
			//
			// We will be writing the message if there is no BOM on the input and we require a BOM on the output
			//
			
			if ( !rewrite ) {
				rewrite = (encoding_from_bom == null ) && config.isAddBOM();
			}
			
			//
			// We need to transcode the file if the input encoding is not the same as the output encoding
			//
			
			transcode = !effectiveInputEncoding.equals( config_output_encoding );
			
			rewrite = rewrite || transcode;
			
			return this;
		}
		
		public MessageStatus processBOM(Configuration config, PushbackInputStream in, String config_input_encoding, String config_output_encoding ) throws IOException {
			return checkRequiredActions( config, BOMUtils.findEncodingFromBOM(in), config_input_encoding, config_output_encoding);
		}
		
		public MessageStatus processXML(Configuration config, XMLEventReader reader, Queue<XMLEvent> event_queue) throws XMLStreamException {
			XMLEvent event;
			
			//
			// Inspect the XML document to see if the character encoding has been specified on the XML declaration
			// If present, then we'll allow this to override whatever was specified on the content-type of the incoming
			// message
			//
			
			do {
				event = reader.nextEvent();
				event_queue.add(event);
				
				if ( event.isStartDocument() ) {
					StartDocument start = (StartDocument)event;
					if ( start.encodingSet() ) {
						effectiveInputEncoding = start.getCharacterEncodingScheme().toLowerCase();
					}
				}

			} while ( ! (event.isStartElement() || event.isStartDocument() ) );
			
			return this;
		}
		
	}
	
	interface MessageProcessor {
		/**
		 * Processes the message to change the character encoding and/or add a BOM.
		 * 
		 * @param config the Configuration for the potential changes to be made to the message
		 * @param ctx
		 * @param msg
		 * @param input_encoding
		 * @param output_encoding
		 * @return true if a change has been made to the content of the file, otherwise false
		 * @throws Exception
		 */
		
		public boolean processMessage(Configuration config, MediationContext ctx, MediationMessage msg, String input_encoding, String output_encoding) throws Exception;
	}
    
}