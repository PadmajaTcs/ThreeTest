package com.workday.custom.mdt;

import static com.capeclear.assembly.annotation.Component.Type.mediation;
import static com.workday.custom.mdt.Constants.ELT_FILES;
import static com.workday.custom.mdt.Constants.MDTO_NAMESPACE;

import java.io.IOException;
import java.io.OutputStreamWriter;
import java.util.HashMap;
import java.util.Map;

import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;
import javax.xml.stream.XMLStreamWriter;
import javax.xml.transform.Source;
import javax.xml.transform.stream.StreamSource;

import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationMessage;
import com.capeclear.xml.utils.XmlUtils;


/**
 * Custom mediation
 *
 * TODO Modify the Component annotation. Also add Property annotations to any
 * bean pattern methods you add and want to appear in the Assembly Editor.
 */
@Component(
        name = "GetFileMetadata",
        type = mediation,
        toolTip = "",
        scope = "prototype",
        smallIconPath = "icons/GetFileMetadata_16.png",
        largeIconPath = "icons/GetFileMetadata_24.png"
        )
public class GetMDTOConfig {
	static Map<String, Boolean>	BooleanValues = new HashMap<String,Boolean>();
	MDTCloudLogs	cloudLogs;

    @ComponentMethod
    public void process(MediationContext ctx) {
    		MediationMessage msg = ctx.getMessage();
    		
    		@SuppressWarnings("unchecked")
		Class<Source> req_classes[] = new Class[] { StreamSource.class };
    		StreamSource source = (StreamSource)msg.getRootPart( req_classes );
    		XMLStreamReader reader = null;
    		
    		try {
			reader = XmlUtils.getXMLInputFactory().createXMLStreamReader( source.getInputStream() );

			//
			// The File tag should be at the root of the document.  Anything else is currently considered an error
			// TODO: Introduce handling for mdto:PutIntegrationMessage
			// TODO: Introduce handling for mdto:CloudLog
			// TODO: Introduce handling for mdto:WorkdayWebService

			reader.nextTag();
			QName name = reader.getName();
			if ( name.equals( ELT_FILES ) ) {

			}
			else {
				throw new RuntimeException("Root element must be " + ELT_FILES.toString() + " but was " + name.toString() );
			}

		} catch (XMLStreamException e) {
			e.printStackTrace();
		}
    		finally {
    			if ( reader != null ) {
    				try { reader.close(); } catch (XMLStreamException xse) {}
    			}
    		}
    		
    }
	

    
    static void setHeaderFromAttribute(XMLStreamReader reader, MediationMessage msg, String hdr_name, String attr_name) {
		String value = reader.getAttributeValue(MDTO_NAMESPACE, hdr_name);
		
		if ( (value != null) && value.trim().length() > 0 ) {
			msg.setHeader( hdr_name, value);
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
    		for(String v: new String[] {"1","true","yes"}) {
    			BooleanValues.put(v,  Boolean.TRUE);
    		}
    		for(String v: new String[] {"0","false","no"}) {
    			BooleanValues.put(v,  Boolean.FALSE);
    		}
    		BooleanValues.put("1", Boolean.TRUE);

    }
}
