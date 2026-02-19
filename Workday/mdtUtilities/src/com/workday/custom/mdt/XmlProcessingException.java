package com.workday.custom.mdt;

import javax.xml.stream.Location;

@SuppressWarnings("serial")
class XmlProcessingException extends RuntimeException {
	int	characterOffset = -1;
	int	line = -1;
	int	column = -1;

	public XmlProcessingException(String message, Location loc, Throwable cause) {
		super(
				XmlHelper.buildLocationString(new StringBuilder(message), loc).toString(),
				cause);
	}
	
	public XmlProcessingException(String message, Location loc) {
		super( XmlHelper.buildLocationString(new StringBuilder(message), loc).toString() );
	}
	
	public int getLineNumber() {
		return line;
	}
	
	public int getColumnNumber() {
		return column;
	}
	
	public int getCharacterOffset() {
		return characterOffset;
	}

}
