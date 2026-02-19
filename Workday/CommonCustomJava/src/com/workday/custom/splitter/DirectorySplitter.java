package com.workday.custom.splitter;

import java.io.File;
import java.nio.file.DirectoryStream;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.activation.DataSource;
import javax.activation.FileDataSource;

import com.capeclear.assembly.impl.AssemblyUtils;
import com.capeclear.assembly.model.SplitterStrategyType;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationMessage;
import com.capeclear.mediation.MediationMessageSplitter;
import com.capeclear.mediation.impl.DataHandlerSource;
import com.capeclear.mediation.impl.cc.MediationTube;

/**
 * This splitter can be used to iterate over the contents of a temporary directory accessible to the integration runtime.
 */
public class DirectorySplitter implements MediationMessageSplitter {
	/**
	 * Name of the MediationContext property that will contain the TempDirectory instance holding our target directory
	 */
	
	String					directoryPropertyName;
	Map<String,String>		mimeTypeMap;
	DirectoryStream<Path>	directoryStream;
	Iterator<File>			itr;

	static Pattern fileTypePattern = Pattern.compile(".+(\\..*)$");

    /**
     * Sets the Mediation Context containing the <code>MediationMessage</code> to be split.
     */
	@SuppressWarnings("unchecked")
	public void setMediationMessage(MediationMessage message) throws Exception {
		if ( directoryPropertyName == null ) {
			throw new RuntimeException("directoryPropertyName has not be configured in the assembly");
		}
		
		MediationContext context = MediationTube.getCurrentMediationContext();
		
		Object o_dir = context.getProperty( directoryPropertyName );
		if ( o_dir == null ) {
			throw new RuntimeException("Property \"" + directoryPropertyName + "\" has not been assigned");
		}
		if ( o_dir instanceof Iterable<?> ) {
			itr = ((Iterable<File>)o_dir).iterator();
		}
		else {
			throw new RuntimeException("Property \"" + directoryPropertyName + "\" is not the correct type of object");
		}
	}

    /**
     * Create a message from the next file in the directory or return null if no more files remain to be processed
     * 
     * @return the contents of the next file as a <code>MediationMessage</code>, 
     * or null if there are no more messages.  
     */

	public MediationMessage getNextMessage() throws Exception {
		MediationMessage msg = null;
		
		if ( itr.hasNext() ) {
			//
			// Get the next file
			//
			
			File next_file = itr.next();
			
			//
			// Create the MediationMessage which will hold our contents
			//
			
			MediationContext ctx = MediationTube.getCurrentMediationContext();
			msg = AssemblyUtils.getMediationHelper().createMessage( ctx );


			//
			// We can use a FileDataSource to wrap the access to the file.  The ESB will automatically read from the
			// file whenever it tries to access the MediationMessage contents.  None of the file contents will be held
			// in memory.
			//
			
			DataSource ds = new FileDataSource( next_file );
			
			// 
			// Try to guess the mimetype from the file extension.
			//
			
			String filename = next_file.getName();
			
			String mimetype = null;
			
			Matcher matcher = fileTypePattern.matcher(filename);
			if ( matcher.matches() ) {
				mimetype = mimeTypeMap.get( matcher.group(1) );
			}
			if ( mimetype == null ) {
				mimetype = "application/octet-stream";
			}
			
			//
			// Set the message content and put the filename into the content-disposition header so that it
			// available to all standard runtime functions which understand that header
			//
			
			msg.setRootPart(new DataHandlerSource(ds), mimetype);
			msg.setHeader("Content-Disposition", "attachment; filename=\"" + filename + '\"');
		}
		
		return msg;
	}
	
    /**
     * @return a <code>String</code> which will be placed into the 'header'
     * element of the bulk report, or null if this part should not be included.
     */
	public String getHeaderForReport() throws Exception {
		return null;
	}

    /**
     * @return a <code>String</code> which will be placed into the 'footer'
     * element of the bulk report, or null if this part should not be included.
     */
	public String getFooterForReport() throws Exception {
		return null;
	}

    /**
     * Sets the splitter strategy configuration.  We can use this function as a hook which will be called before passing the message to the splitter.  It can thus be used to handle initialization
     */
	public void setConfig(SplitterStrategyType splitterConfig) {
		if ( mimeTypeMap == null ) {
			mimeTypeMap = new HashMap<String, String>();
			mimeTypeMap.put(".txt", "text/plain" );
			mimeTypeMap.put(".xml", "text/xml" );
			mimeTypeMap.put(".json", "application/json" );
			mimeTypeMap.put(".csv", "text/csv");
		}
	}
	
	///////////////////////////////////////////////////////////////////////////////////////////////////
	// Getters and Setters for configuring this bean from Spring
	//

	public String getDirectoryPropertyName() {
		return directoryPropertyName;
	}

	public void setDirectoryPropertyName(String directoryPropertyName) {
		this.directoryPropertyName = directoryPropertyName;
	}

	public Map<String, String> getMimeTypeMap() {
		return mimeTypeMap;
	}

	public void setMimeTypeMap(Map<String, String> mimeTypeMap) {
		this.mimeTypeMap = mimeTypeMap;
	}

}
