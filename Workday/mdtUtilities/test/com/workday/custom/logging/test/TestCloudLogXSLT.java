package com.workday.custom.logging.test;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MessageVariable;
import com.workday.aunit.AssemblyTestCase;
import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.Action.Type;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfterCompletion;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestCloudLogXSLT extends AssemblyTestCase {
	Logger log = LogControl.getLogger( getClass() );
	int expectedLines;

	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testDefaultMinLevel() throws Exception {
		setupTest(null);
		expectedLines = 6;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testInfoMinLevel() throws Exception {
		setupTest("info");
		expectedLines = 5;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testWarnMinLevel() throws Exception {
		setupTest("WARN");
		expectedLines = 3;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testErrorMinLevel() throws Exception {
		setupTest("ERROR");
		expectedLines = 2;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testCriticalMinLevel() throws Exception {
		setupTest("FATAL");
		expectedLines = 1;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testDebugMinLevel() throws Exception {
		setupTest("debug");
		expectedLines = 6;
	}
	
	void setupTest( String min_severity) {
		List<String> messages = new ArrayList<String>();
		
		messages.add("debug|This is a debug message");
		messages.add("This is a default severity message");
		messages.add("info|This is an info message");
		messages.add("warn|This is a warning message");
		messages.add("error|This is an error message");
		messages.add("fatal|This is a fatal message");
		
		
		MediationContext ctx = getMediationContext();
		ctx.setProperty("xsltstepMessages", messages);
		ctx.setProperty("cloudLogSummary", "This is the cloud log of ETV messages");
		ctx.setProperty("cloudLogFormat", "csv");
		if ( min_severity != null ) {
			ctx.setProperty("cloudLogMinLevel", min_severity);
			log.info("Testing with minLevel = " + min_severity);
		}
	}
	
	@AtComponent(id="CloudLogMessages-Init", step="TidyUp")
	public Action mockTidyUp() {
		return new StandardAction ( Type.mock );
	}
	
	@AtComponent(id="reportMessageCloudLogError")
	public Action stopIntegration() {
		MediationContext ctx = getMediationContext();
		log.error("An error occurred: " + ctx.getMessage() + " at " + ctx.getErrorComponentId(), ctx.getException() );
		return new StandardAction ( Type.terminate );
	}
	
	@AtComponent(id="ReportCloudLogError")
	public Action stopAtCloudLogError() {
		MediationContext ctx = getMediationContext();
		log.error("An error occurred: " + ctx.getMessage() + " at " + ctx.getErrorComponentId(), ctx.getException() );
		return new StandardAction ( Type.terminate );
	}
	
	@AtComponent(id="CloudLogMessages-ReportAttachment")
	public Action mockPIM() {
		log.info("Storing message");
		return new StandardAction( Type.mock );
	}

	@AssertAfterCompletion
	public void validateAtCompletion() throws Exception {
		MediationContext ctx = getMediationContext();
		
		//
		// Check that we've had no exceptions
		//
		
		Throwable t = ctx.getException();
		if ( t!= null ) {
			LogControl.getLogger(getClass()).error("An unexpected error occurred" + t.getMessage(), t);
		}
		assertNull( "An unexpected exception occurred", t);


		MessageVariable var = getMediationContext().getVariables().get("CloudLog-Variable");
		assertNotNull("Variable containing the cloud-log was not found", var);
		BufferedReader reader = new BufferedReader( new InputStreamReader( var.getInputStream() ) );
		int line_count = 0;
		String line;
		do {
			line = reader.readLine();
			if ( line != null ) {
				++line_count;
			}
			log.info(line);
		} while ( line != null);
		//
		// Adjust the line count in order to account for the additional linefeed at the end of the CSV
		//
		--line_count;
		
		assertEquals("Log file line count", expectedLines, line_count);
	}	

}
