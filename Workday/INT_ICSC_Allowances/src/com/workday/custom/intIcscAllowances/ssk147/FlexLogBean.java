package com.workday.custom.intIcscAllowances.ssk147;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

import javax.xml.stream.XMLEventReader;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.StringUtils;

import com.capeclear.assembly.impl.AssemblyUtils;
import com.capeclear.capeconnect.attachments.io.FileBackedManagedData;
import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationMessage;
import com.capeclear.mediation.impl.DataHandlerSource;
import com.capeclear.xml.utils.XmlUtils;
import com.workday.custom.intIcscAllowances.DateUtils;
import com.workday.custom.intIcscAllowances.MediationConstants;
import com.workday.custom.intIcscAllowances.SSKUtils;
import com.workday.esb.StringList;
import com.workday.mediation.impl.mediators.etv.ETVInfo;
import com.workday.mediation.impl.mediators.etv.ETVInfoCollection;
import com.workday.mediation.impl.mediators.etv.ETVInfoCollection.Target;


/**
 * Custom mediation
 *
 * TODO For more integration with the Assembly Editor, add a Component
 * annotation to the class and Property annotations to bean pattern methods.
 */
public class FlexLogBean {
	private Logger log = LogControl.getLogger(getClass());

	private final String CONTENT_TYPE = "text/csv";
	private final String DEFAULT_LOG_NAME = "flexlog";
	
	private final String IN_PARAMETER_LOG_NAME = "inLogName";
	private final String IN_VAR_CONFIG = "sskFlexLogConfiguration147";
	private final String XSLT_MESSAGE_SEPARATOR = "<ssk:fl>";
	private final String XSLT_MESSAGE_EMPTY = "<ssk:nil>";
	
	private Map<String, FlexLog> logConfiguration;
	private Map<ETVInfo.MessageSeverity, FlexLogLevel> etvLevelMap;
	
	public static boolean isValidFlexLog(MediationContext mc, String logName) {
		Object o = mc.getProperty(MediationConstants.PROPERTY_SSK_FLEX_LOG);
		return (o != null) && ((FlexLogBean)o).isConfiguredFlexLog(logName);
	}
	
	public static FlexLogBean getFlexLogBean(MediationContext mc) {
		Object o = mc.getProperty(MediationConstants.PROPERTY_SSK_FLEX_LOG);
		
		return (o == null) ? null : (FlexLogBean)o;
	}
	
	public FlexLogBean() {
		logConfiguration = new HashMap<String, FlexLog>();
		
		etvLevelMap = new HashMap<ETVInfo.MessageSeverity, FlexLogLevel>();
		etvLevelMap.put(ETVInfo.MessageSeverity.INFO, FlexLogLevel.info);
		etvLevelMap.put(ETVInfo.MessageSeverity.WARNING, FlexLogLevel.warn);
		etvLevelMap.put(ETVInfo.MessageSeverity.ERROR, FlexLogLevel.error);
		etvLevelMap.put(ETVInfo.MessageSeverity.CRITICAL, FlexLogLevel.critical);
	}
	
	private boolean isConfiguredFlexLog(String logName) {
		return logConfiguration != null && logConfiguration.containsKey(logName);
	}

	public void configureNewLog(MediationContext mc) throws Throwable {
		List<FlexLog> logs = null;
		XMLEventReader eventReader = null;
		
		try {
			eventReader = XmlUtils.getXMLInputFactory().createXMLEventReader(SSKUtils.getVariableInputStream(mc, IN_VAR_CONFIG), "utf-8");
			
			FlexLogConfigurationReader reader = new FlexLogConfigurationReader(eventReader);

			logs = reader.parseConfiguration(IN_VAR_CONFIG);
			
		} catch (Throwable t) {
    		log.error(t.getMessage(), t);
    		throw new RuntimeException(t);
		} finally {
    		try {
	    		if (eventReader != null) {
	    			eventReader.close();
	    		}
    		} catch (Throwable t) {
        		log.error(t.getMessage(), t);
        		throw new RuntimeException(t);
    		}
		}
		
		if (logs == null || logs.size() == 0) {
    		log.info("SSK Flex Log configuration has not been defined.  Flex Log will not be configured.");
		} else {
			for (FlexLog flog : logs) {
				if (logConfiguration.containsKey(flog.getLogName())) {
					throw new FlexLogConfigurationException("The integration already has a configured Flex Log of the name ["+ flog.getLogName() +"]");
				}
				
				flog.setLogData(createManagedData(mc));
				logConfiguration.put(flog.getLogName(), flog);
			}
		}
		
		mc.getVariables().remove(IN_VAR_CONFIG);
    }
	
	public boolean isConfigured() {
		return !this.logConfiguration.isEmpty();
	}

    private FileBackedManagedData createManagedData(MediationContext mc) {
    	FileBackedManagedData returnValue = new FileBackedManagedData(CONTENT_TYPE);
    	returnValue.setLongLived(true);
        mc.addDisposable(returnValue);
        
        return returnValue;
    }
    
    public void primeLog(MediationContext mc, String variableNameWithContent, String logName) throws Throwable {
    	FlexLog flog = logConfiguration.get(logName);
		if (flog == null) {
			throw new FlexLogConfigurationException("The FlexLog ["+ logName +"] to be primed has not been configured.");
		}
		
		InputStream in = SSKUtils.getVariableInputStream(mc, variableNameWithContent);
		BufferedReader br = new BufferedReader(new InputStreamReader(in, "UTF-8"));
    	
		flog.primeLogWithEntries(br);
		
		try {
			
		} catch (Throwable t) {
			throw t;
		} finally {
			if (br != null) {
				br.close();
				br = null;
			}
			if (in != null) {
				in.close();
				in = null;
			}
		}
    }
	
	public void writeLogEntry(MediationContext mc) throws Throwable {
		String logName = StringUtils.defaultIfEmpty(getLogContextValue(mc, IN_PARAMETER_LOG_NAME), DEFAULT_LOG_NAME);
		FlexLog flog = logConfiguration.get(logName);
		List<FlexLogField> fields = flog.getFields();
		
		StringBuilder sb = new StringBuilder();
		FlexLogLevel level = null;

		for (FlexLogField f : fields) {
			if (sb.length() > 0) {
				sb.append(flog.getSeparator());
			}
			if (FlexLog.PARAMETER_TIMESTAMP.equals(f.getParameter())) {
				sb.append(flog.escapeContentForRFC4180(getTimestamp()));
			} else if (FlexLog.IN_PARAMETER_LOG_LEVEL.equals(f.getParameter())) {
				String content = getLogContextValue(mc, f);
				if (StringUtils.isBlank(content)) {
					throw new FlexLogException("Field ["+ f.getParameter() +"] is required, but no log entry value was provided." + (f.getCloudLogAlias() != null ? "  Also checked MediationContext property ["+ f.getCloudLogAlias() +"] as the CloudLog alias." : ""));
				}
				level = FlexLogLevel.parse(content);
				sb.append(level.toString());
			} else {
				String content = getLogContextValue(mc, f);
				sb.append(flog.escapeContentForRFC4180(content));
			}
		}
		
		sb.append(flog.getNewline());

		flog.writeLine(level, sb.toString());
    }
	
	public void writeLogEntry(String logName, String severity, String... orderedValues) throws Throwable {
		FlexLog flog = logConfiguration.get(logName);
		
		StringBuilder sb = new StringBuilder();
		FlexLogLevel level = FlexLogLevel.parse(severity);

		sb.append(flog.escapeContentForRFC4180(getTimestamp()));
		sb.append(flog.getSeparator());
		sb.append(level.toString());

		for (int i = 0; i < orderedValues.length; i++) {
			sb.append(flog.getSeparator());
			sb.append(flog.escapeContentForRFC4180(orderedValues[i]));
		}
		
		sb.append(flog.getNewline());

		flog.writeLine(level, sb.toString());
	}

	public String writeLogEntryFromXsltExtension(String logName, String severity, String... orderedValues) {
		try {
			FlexLog flog = logConfiguration.get(logName);
			
			StringBuilder sb = new StringBuilder();
			FlexLogLevel level = FlexLogLevel.parse(severity);
	
			sb.append(flog.escapeContentForRFC4180(getTimestamp()));
			sb.append(flog.getSeparator());
			sb.append(level.toString());
	
			for (int i = 0; i < orderedValues.length; i++) {
				sb.append(flog.getSeparator());
				sb.append(flog.escapeContentForRFC4180(orderedValues[i]));
			}
			
			sb.append(flog.getNewline());
	
			flog.writeLine(level, sb.toString());
			
			return null;
		} catch (Throwable t) {
			log.error("Flex Log Entry Error", t);
			return t.getMessage();
		}
	}
	
	public void writeLogEntries(StringList entries) throws Throwable {
		writeLogEntries(entries.toArray(new String[0]));
	}
	
	public void writeLogEntries(String[] entries) throws Throwable {
		if (entries != null && entries.length > 0) {
			StringBuilder sb = new StringBuilder();
			FlexLog flog = null;
			
			for (int i = 0; i < entries.length; i++) {
				sb.setLength(0);
				String[] values = entries[i].split(XSLT_MESSAGE_SEPARATOR);
				
				String logName = values[0];
				if (flog == null || !flog.getLogName().equals(logName)) {
					flog = logConfiguration.get(logName);
				}

				String level = values[2];
				sb.append(values[1]);
				sb.append(flog.getSeparator());
				sb.append(level);
				
				for (int v = 3; v < values.length; v++) {
					String messageValue = values[v];
					
					sb.append(flog.getSeparator());
					sb.append(flog.escapeContentForRFC4180(XSLT_MESSAGE_EMPTY.equalsIgnoreCase(messageValue) ? "" : messageValue));
				}
				
				sb.append(flog.getNewline());
		
				flog.writeLine(FlexLogLevel.parse(level), sb.toString());
			}
		}
	}
	
	public void writeLogEntries(String logName, ETVInfoCollection etvMessages, String minimumLevel) throws Throwable {
		FlexLog flog = logConfiguration.containsKey(logName) ? logConfiguration.get(logName) : logConfiguration.get(DEFAULT_LOG_NAME);
		List<FlexLogField> fields = flog.getFields();

		Iterator<ETVInfo> etvIterator = etvMessages.iterator(true);
		ETVInfo	next;
		StringBuilder sb = new StringBuilder();
		FlexLogLevel level = null;
		
		do {
			next = etvIterator.hasNext() ? etvIterator.next() : null;
			
			if (next != null) {
				sb.setLength(0);
				
				level = etvLevelMap.get(next.getSeverity());
				
				Set<Target> targets = etvMessages.getTargets(next);
				if (CollectionUtils.isEmpty(targets) || targets.size() == 1) {
					Target target = CollectionUtils.isEmpty(targets) ? null : targets.iterator().next();

					sb = buildMessage(sb, flog, fields, next, target);					
					sb.append(flog.getNewline());

					flog.writeLine(level, sb.toString());
				} else {
					for (Target target : targets) {
						sb = buildMessage(sb, flog, fields, next, target);					
						sb.append(flog.getNewline());

						flog.writeLine(level, sb.toString());
						sb.setLength(0);
					}
				}
			}
		} while (next != null);
	}
	
	private StringBuilder buildMessage(StringBuilder sb, FlexLog flog, List<FlexLogField> fields, ETVInfo info, Target target) {
		for (FlexLogField f : fields) {
			if (sb.length() > 0) {
				sb.append(flog.getSeparator());
			}
			if (FlexLog.PARAMETER_TIMESTAMP.equals(f.getParameter())) {
				sb.append(flog.escapeContentForRFC4180(getTimestamp()));
			} else if (FlexLog.IN_PARAMETER_LOG_LEVEL.equals(f.getParameter()) || FlexLog.IN_PARAMETER_ETV_LEVEL.equals(f.getEtvXttAlias())) {
				FlexLogLevel content = etvLevelMap.get(info.getSeverity());
				if (content == null) {
					throw new FlexLogException("Field ["+ f.getParameter() +"] is required, but no ETV/XTT Severity was provided.");
				}
				sb.append(content.toString());
			} else {
				String content = getEtvContent(f, info, target);
				sb.append(flog.escapeContentForRFC4180(content));
			}
		}
		
		return sb;
	}
	
	private String getEtvContent(FlexLogField f, ETVInfo info, Target target) {
		switch (f.getEtvXttAlias()) {
			case "summary" :
				return info.getSummary();
			case "severity" :
				return info.getSeverity().toDisplayString();
			case "errorCode" :
				return info.getErrorCode();
			case "targetOf" :
				return info.getTargetOf();
			case "target" :
				return (target == null) ? "" : target.getName();
			case "targetWID" :
				return (target == null) ? "" : target.getWID();
			case "targetID" :
				return (target == null) ? "" : target.getID();
			case "actual" :
				return info.getActual();
			default :
				return "";
		}
	}

	public void writeLogEntries(String logName, StringList entries) throws Throwable {
		writeLogEntries(logName, entries.toArray(new String[0]));
	}
	
	public void writeLogEntries(String logName, String[] entries) throws Throwable {
		if (entries != null && entries.length > 0) {
			StringBuilder sb = new StringBuilder();
			FlexLog flog = logConfiguration.get(logName);

			for (int i = 0; i < entries.length; i++) {
				sb.setLength(0);
				String[] values = entries[i].split(XSLT_MESSAGE_SEPARATOR);
				
				String level = values[1];
				sb.append(values[0]);
				sb.append(flog.getSeparator());
				sb.append(level);
				
				for (int v = 2; v < values.length; v++) {
					String messageValue = values[v];
					
					sb.append(flog.getSeparator());
					sb.append(flog.escapeContentForRFC4180(XSLT_MESSAGE_EMPTY.equalsIgnoreCase(messageValue) ? "" : messageValue));
				}
				
				sb.append(flog.getNewline());
		
				flog.writeLine(FlexLogLevel.parse(level), sb.toString());
			}
		}
	}

	private String getTimestamp() {
		return DateUtils.convertDateTimeToXmlString(Calendar.getInstance().getTime());
	}
    
    private String getLogContextValue(MediationContext mc, FlexLogField f) {
    	Object o = null;
    	if (mc.containsProperty(f.getParameter())) {
    		o = mc.getProperty(f.getParameter());
    	} else if (f.isSetCloudLogAlias() && mc.containsProperty(f.getCloudLogAlias())) {
    		o = mc.getProperty(f.getCloudLogAlias());
    	}
    	return (o == null) ? "" : o.toString();
    }

    private String getLogContextValue(MediationContext mc, String propertyName) {
    	Object o = mc.getProperty(propertyName);
    	return (o == null) ? "" : (String)o;
    }

    public void removeLogContextValues(MediationContext mc) {
    	removeLogContextValues(mc, StringUtils.defaultIfEmpty(getLogContextValue(mc, IN_PARAMETER_LOG_NAME), DEFAULT_LOG_NAME));
    }

    public void removeLogContextValues(MediationContext mc, String logName) {
		FlexLog flog = logConfiguration.get(logName);
		List<FlexLogField> fields = flog.getFields();

		for (FlexLogField f : fields) {
			if (mc.containsProperty(f.getParameter())) {
				mc.removeProperty(f.getParameter()); //remove contextProperty to avoid chance of stale values on the next entry written
			} else if (f.isSetCloudLogAlias() && mc.containsProperty(f.getCloudLogAlias())) {
				mc.removeProperty(f.getCloudLogAlias()); //remove contextProperty to avoid chance of stale values on the next entry written
			}
		}
    }

	public String[] getAllLogNames() {
		return this.logConfiguration.keySet().toArray(new String[0]);
	}
	
	public void setLogToMessageRootPart(MediationContext mc, String logName) throws Throwable {
		mc.setMessage(createMessage(this.logConfiguration.get(logName).getLogData()));
	}

	private MediationMessage createMessage(FileBackedManagedData fbmd) throws IOException {
		MediationMessage returnValue = AssemblyUtils.getMediationHelper().createMessage();
        returnValue.setRootPart(new DataHandlerSource(fbmd.getDataSource()), fbmd.getContentType());
        returnValue.setHeader("Content-Type", fbmd.getContentType());

        return returnValue;
	}

	public boolean isSplitLogFile(String logName) {
		FlexLog flog = this.logConfiguration.get(logName);
		return flog.getMaxLinesPerFile() > 0;
	}
	
	public int getMaxLinesPerFile(String logName) {
		return this.logConfiguration.get(logName).getMaxLinesPerFile();
	}

	public String getStorageFilename(String logName) {
		return this.logConfiguration.get(logName).getStorageFilename();
	}

	public String getRetention(String logName) {
		return this.logConfiguration.get(logName).getRetention();
	}
	
	public String getDocumentTag(String logName) {
		return this.logConfiguration.get(logName).getDocumentTag();
	}
	
	public boolean isDeliverable(String logName) {
		return this.logConfiguration.get(logName).isDeliverable();
	}
	
	public boolean isNoLogIfEmpty(String logName) {
		FlexLog flog = this.logConfiguration.get(logName);
		return !flog.isOutputEmpty() && flog.isEmpty();
	}
	
	public FlexLog getFlexLog(String logName) {
		return this.logConfiguration.get(logName);
	}

	public String getLogsToAggregate() {
		StringBuilder sb = new StringBuilder();
		
		for (Map.Entry<String, FlexLog> log : logConfiguration.entrySet()) {
			FlexLog flog = log.getValue();
			if (flog.isLogAggregation()) {
				if (sb.length() > 0) {
					sb.append(",");
				}
				sb.append(log.getKey()).append("|").append(flog.getWorksheetTabName()).append("|").append(flog.getDocumentTag());
			}
		}
		
		return sb.toString();
	}
}
	
