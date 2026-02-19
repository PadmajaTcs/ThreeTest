package com.workday.custom.mdt;

import java.util.HashMap;
import java.util.Map;

import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamReader;

public class XmlHelper {
	static Map<String, Boolean>	BooleanValues = new HashMap<String,Boolean>();

	static boolean getAttributeAsBoolean(XMLStreamReader reader, String namespace, String name) throws XmlProcessingException {
		String attr = reader.getAttributeValue(namespace, name);
		boolean result = false;
		
		if ( attr != null ) {
			try {
				result = asBoolean(attr);
			}
			catch (IllegalArgumentException iae) {
				throw new XmlProcessingException( iae.getMessage() + " for attribute \"Q{" + namespace + '}' + name + '"', reader.getLocation(), iae);
			}
		}

		return result;
	}
	
	static StringBuilder buildLocationString(StringBuilder builder, Location loc) {
		if ( loc != null ) {
			int line = loc.getLineNumber();
			int column = loc.getColumnNumber();
			int character_offset = loc.getCharacterOffset();
			
			if ( line >= 0 ) {
				builder.append( " at line ");
				builder.append( line );
				if ( column >= 0 ) {
					builder.append(" and ");
				}
			}
			if ( column >= 0 ) {
				builder.append(" at column ");
				builder.append( column );
				if ( character_offset >= 0 ) {
					builder.append(" and ");
				}
			}
			if ( character_offset >= 0) {
				builder.append(" at character offset ");
				builder.append( character_offset );
			}
		}
		return builder;

	}
	
	static boolean asBoolean(String value) {
		boolean result = false;
		if ( value != null ) {
			Boolean mapped_value = BooleanValues.get( value.trim().toLowerCase() );
			if ( mapped_value != null ) {
				result = mapped_value;
			}
			else {
				throw new IllegalArgumentException("Value \"" + value + "\" is not a valid boolean value: it must be one of 0, 1, false, true, no, yes\"");
			}
		}
		return result;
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
