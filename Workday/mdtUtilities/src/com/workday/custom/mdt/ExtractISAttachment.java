package com.workday.custom.mdt;

import static com.capeclear.assembly.annotation.Component.Type.mediation;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.StringWriter;
import java.io.Writer;

import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;

import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.logger.LogControl;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.impl.cc.MediationTube;
import com.capeclear.xml.utils.XmlUtils;
import com.workday.custom.charutils.CharacterUtils;


/**
 * Custom mediation
 *
 * TODO Modify the Component annotation. Also add Property annotations to any
 * bean pattern methods you add and want to appear in the Assembly Editor.
 */
@Component(
        name = "ExtractISAttachment",
        type = mediation,
        toolTip = "",
        scope = "prototype",
        smallIconPath = "icons/ExtractISAttachment_16.png",
        largeIconPath = "icons/ExtractISAttachment_24.png"
        )
public class ExtractISAttachment {

    /**
     * Extract the base-64 encoded attachment data held in the wd:File element.  This is placed into the current message.  The contents of the FileName element
     * are placed into the mdti_filename context property
     */
	
    @ComponentMethod
    public void process(InputStream in, OutputStream out) {

    		boolean found_file = false;
    		boolean found_filename = false;
    		try (Writer writer = new OutputStreamWriter(out, CharacterUtils.getCharacterEncoding(out) ) ) {
    			
    			XMLStreamReader reader = XmlUtils.getXMLInputFactory().createXMLStreamReader( in );
    			
    			int event = 0;
    			do {
    				event = reader.next();
    				if ( event == XMLStreamReader.START_ELEMENT ) {
    					String local_name = reader.getLocalName();
    					if ( "File".equals( local_name ) ) {
    						event = copyCharacters(reader, writer);
    						found_file = true;
    					}
    					else if ("FileName".equals(local_name) ) {
    						StringWriter sw = new StringWriter();
    						event = copyCharacters(reader, sw);
    						MediationContext ctx = MediationTube.getCurrentMediationContext();
    						ctx.setProperty("mdti_filename", sw.toString() );
    						found_filename = true;
    					}
    				}
    			} while (event != XMLStreamReader.END_DOCUMENT);
    			
    			if ( ! ( found_file && found_filename ) ) {
    				StringBuilder err = new StringBuilder();
    				err.append("Not all required attachment elements were detected.");
    				if ( !found_file ) {
    					err.append("  File data was not found.");
    				}
    				if ( !found_filename ) {
    					err.append("  FileName was not found.");
    				}
    				throw new RuntimeException( err.toString() );
    			}
    		}
    		catch (Throwable t) {
    			String err_msg = "An error occurred extracting attachment data: " + t.getMessage();
    			LogControl.getLogger( getClass() ).error(err_msg, t);
    			if ( ! (t instanceof RuntimeException ) ) {
    				throw new RuntimeException( err_msg, t);
    			}
    			
    		}
    }
    
    static int copyCharacters(XMLStreamReader reader, Writer writer) throws XMLStreamException, IOException {
    		int event;
    		do {
    			event = reader.next();
    			if ( event == XMLStreamReader.CHARACTERS ) {
    				writer.write( reader.getTextCharacters(),  reader.getTextStart(), reader.getTextLength() );
    			}
    		} while ( event != XMLStreamReader.END_ELEMENT );
    		return event;
    }
}
