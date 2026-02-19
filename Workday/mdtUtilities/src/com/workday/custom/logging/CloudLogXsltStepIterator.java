package com.workday.custom.logging;

import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/**
 * An iterator over messages produced by an XSLT+ step
 * @author doug.lee
 *
 */
public class CloudLogXsltStepIterator implements Iterator<CloudLogAdapter> {
	
	/**
	 * The minimum severity level that will be output.  By default all information will be output
	 */
	
	CloudLogLevel		minLevel;
	Iterator	<String>		messageIterator;
	CloudLogAdapter		next;

	private CloudLogXsltStepIterator(List<String> messages, CloudLogLevel min_level) {
		minLevel = min_level;
		//
		// Get an iterator over all messages
		//
		messageIterator = messages.iterator();
		//
		// Find the first ETVInfo message which meets our minimum severity criteria
		//
		moveToNext();
	}
	/**
	 * 
	 * @param messages Note that we are forced to specify the raw type here as the MVEL use of reflection is unable to find the method if
	 * we use a generic
	 * @param min_level The minimum level for which messages will be output.  Must be one of "debug", "info", "warn", "error", "critical"
	 * @return
	 * @throws IllegalArgumentException If an invalid minimum level is specified
	 */
	@SuppressWarnings("unchecked")
	public static Iterator<CloudLogAdapter> getIterator(@SuppressWarnings("rawtypes") List messages, String min_level) throws IllegalArgumentException {
		return new CloudLogXsltStepIterator((List<String>)messages, CloudLogLevel.parse( min_level ) );
	}
	
	/**
	 * 
	 * @param messages Note that we are forced to specify the raw type here as the MVEL use of reflection is unable to find the method if
	 * we use a generic
	 * @return
	 * @throws IllegalArgumentException
	 */
	@SuppressWarnings("unchecked")
	public static Iterator<CloudLogAdapter> getIterator(@SuppressWarnings("rawtypes") List messages) throws IllegalArgumentException {
		return new CloudLogXsltStepIterator((List<String>)messages, CloudLogLevel.debug );
	}
	
	private void moveToNext() {
		do {
			next = messageIterator.hasNext() ? new CloudLogEntry( messageIterator.next() ) : null;

		} while ( ( next != null ) && (next.getLevel().compareTo( minLevel ) < 0) );
	}
	
	//
	// Interface Iterator<CloudLogAdaptor>
	//

	@Override
	public boolean hasNext() {
		return next != null;
	}

	/**
	 * Obtain the a CloudLogAdapter instance wrapping the next message
	 * 
	 * @throws NoSuchElementException if no messages are available
	 */
	
	@Override
	public CloudLogAdapter next() {
		if ( next == null ) {
			throw new NoSuchElementException("No more ETV messages are available");
		}
		
		CloudLogAdapter next_value = next;
		
		moveToNext();
		
		return next_value;
	}

	class CloudLogEntry implements CloudLogAdapter {
		CloudLogLevel level;
		String		  message;
		
		CloudLogEntry(String xsl_message) {
			xsl_message = xsl_message.trim();
			String test_level = (xsl_message.length() > 6) ? xsl_message.substring(0,6) : xsl_message;
			
			int pipe_idx = test_level.indexOf('|');
			if ( pipe_idx > 0 ) {
				try {
					level = CloudLogLevel.parse( test_level.substring(0, pipe_idx) );
				}
				catch (IllegalArgumentException iae) {
					throw new RuntimeException("Invalid cloud-log severity level in message \"" + message + "\"");
				}

				message = (xsl_message.length() > pipe_idx+1) ? xsl_message.substring(pipe_idx+1) : "";
			}
			else {
				level = CloudLogLevel.info;
				message = xsl_message;
			}
		}

		@Override
		public CloudLogLevel getLevel() {
			return level;
		}

		@Override
		public String getMessage() {
			return message;
		}

	}
}
