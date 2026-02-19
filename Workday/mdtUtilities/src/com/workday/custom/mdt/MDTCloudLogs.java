package com.workday.custom.mdt;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.stream.Stream;

import com.capeclear.mediation.MediationContext;
import com.workday.custom.logging.CloudLogAdapter;
import com.workday.custom.logging.CloudLogLevel;
/**
 * This class provides a means by which multiple cloud-log documents and messages can be populated from an MDT output file.
 * The initial implementation provides in-memory storage of the log information.  Future optimization may include tokenization
 * of information, compression and persistence of data to disk.
 * 
 * @author Doug Lee
 *
 */
public class MDTCloudLogs {
	Map<String,CloudLog>		cloudLogs;
	CloudLog		defaultCloudLog;

	public MDTCloudLogs() {
	}
	
	public CloudLog	getCloudLog(String name) {
		CloudLog cloud_log;
		
		if ( name == null ) {
			if ( defaultCloudLog == null ) {
				defaultCloudLog = new CloudLog();
			}
			cloud_log = defaultCloudLog;
		}
		else {
			if ( cloudLogs == null ) {
				cloudLogs = new HashMap<String, CloudLog>();
			}
			cloud_log = cloudLogs.get(name);
			if ( cloud_log == null ) {
				cloud_log = new CloudLog();
				cloudLogs.put(name,  cloud_log);
			}
		}
		return cloud_log;
	}
	
	public Iterator<CloudLog> iterateAllCloudLogs(boolean output_default, boolean output_named) {
		ArrayList<CloudLog> logs = new ArrayList<CloudLog>();
		if (output_default && (defaultCloudLog != null) && defaultCloudLog.hasMessages() ) {
			logs.add(defaultCloudLog);
		}
		
		if ( output_named && ( cloudLogs != null ) ) {
			cloudLogs.entrySet().
				stream().
				map(E -> E.getValue() ).
				filter( L -> L.hasMessages() ).
				forEach( L -> logs.add( L) );
		}
		
		return logs.iterator();
	}
	
	public static MDTCloudLogs getCloudLogs(MediationContext ctx) {
		MDTCloudLogs logs = null;
		Object o_cloud_logs = ctx.getProperty(Constants.PROP_CLOUD_LOG);
		if ( o_cloud_logs == null ) {
			logs = new MDTCloudLogs();
			ctx.setProperty(Constants.PROP_CLOUD_LOG, logs);
		}
		else {
			if ( o_cloud_logs instanceof MDTCloudLogs ) {
				logs = (MDTCloudLogs)o_cloud_logs;
			}
			else {
				throw new RuntimeException("Property " + Constants.PROP_CLOUD_LOG + " contains and instance of " + o_cloud_logs.getClass().getName() + " and not MDTCloudLogs");
			}
		}
		
		return logs;
	}
	
	public static class CloudLog {
		/**
		 * Attachment information
		 */
		
		MDTOFileAttachment	attachment = new MDTOFileAttachment();
		
		enum LogType {html, csv, excel };
		ArrayList<CloudLogMessage>	messages = new ArrayList<CloudLogMessage>();
		
		LogType logType = LogType.html;
		
		/**
		 * The minimum severity of messages to store.  The default behavior is to store anything at info or above
		 */
		
		CloudLogLevel		minSeverity = CloudLogLevel.info;
		
		/**
		 * The minimum severity which will trigger the log to be output.  The default behavior is to output anything at info or above
		 */
		
		CloudLogLevel		triggerSeverity = CloudLogLevel.info;
		
		/**
		 * Maximum severity detected on messages put into the log
		 */
		
		CloudLogLevel		maxSeverity = CloudLogLevel.debug;
		
		
		CloudLog() {
			attachment.filename			= "cloud-log.html";
			attachment.retentionPeriod	= "P7D";
		}
		
		/**
		 * Determine if the log has any messages at or above the minimum severity.  Any log with no messages will not be attached to the integration event
		 * @return
		 */
		
		public boolean hasMessages() {
			return messages != null && !messages.isEmpty() && (triggerSeverity.compareTo(maxSeverity) >= 0);
		}
		
		public void setType(String type) throws IllegalArgumentException {
			logType = LogType.valueOf( type.trim().toLowerCase() );
		}
		
		public String getType() {
			return logType.toString();
		}
		
		public void addMessage(CloudLogMessage message) {
			if ( message.getLevel().compareTo(minSeverity) >= 0 ) {
				messages.add(message);
			}
		}
		
		public Iterator<CloudLogMessage> getMessages() {
			// TODO implement filtering by severity
			return messages.iterator();
		}
		
		public Stream<CloudLogMessage> messages() {
			return messages.stream();
		}
		
		/**
		 * Retrieve the configuration of how the log is to be attached to the integration event
		 * @return
		 */
		
		public FileAttachment getAttachmentConfiguration() {
			return attachment;
		}
		
		public void setMinSeverity(String min_severity) throws IllegalArgumentException {
			this.minSeverity = CloudLogLevel.valueOf(min_severity);
		}
		
		public String getMinSeverity() {
			return minSeverity.toString();
		}
		
		public CloudLogLevel getMinLogLevel() {
			return minSeverity;
		}
		
		public void setTriggerSeverity(String trigger_severity) throws IllegalArgumentException {
			triggerSeverity = CloudLogLevel.valueOf( trigger_severity );
		}
		
	};

	public static class CloudLogMessage implements CloudLogAdapter {
		CloudLogLevel		level;
		String		message;
		String		details;
		String		referenceId;
		
		CloudLogMessage(String message) {
			this(CloudLogLevel.info, message);
		}
		
		CloudLogMessage(CloudLogLevel level, String message) {
			this.level = level;
			this.message = message;
		}
		
		public void setDetails(String details) {
			this.details = details;
		}
		
		public void setReferenceId(String ref_id) {
			this.referenceId = ref_id;
		}

		@Override
		public CloudLogLevel getLevel() {
			return level;
		}
		
		public void setLevel( String level ) throws IllegalArgumentException {
			this.level = CloudLogLevel.valueOf( level.trim().toLowerCase() );
		}

		@Override
		public String getMessage() {
			return message;
		}

		@Override
		public String getDetails() {
			return details;
		}

		@Override
		public String getReferenceId() {
			return referenceId;
		}

	}
}
