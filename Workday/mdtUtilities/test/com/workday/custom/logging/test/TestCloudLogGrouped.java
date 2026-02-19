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
import com.workday.mediation.impl.mediators.etv.ETVInfo;
import com.workday.mediation.impl.mediators.etv.ETVInfoCollection;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestCloudLogGrouped extends AssemblyTestCase {
	Logger log = LogControl.getLogger( getClass() );
	int expectedLines;

	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testDefaultMinLevel() throws Exception {
		setupTest(null, null);
		expectedLines = 10;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testInfoMinLevel() throws Exception {
		setupTest("info", "INFO");
		expectedLines = 9;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testWarnMinLevel() throws Exception {
		setupTest("WARN", "WARNING");
		expectedLines = 6;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testErrorMinLevel() throws Exception {
		setupTest("ERROR", "ERROR");
		expectedLines = 4;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testCriticalMinLevel() throws Exception {
		setupTest("FATAL", "CRITICAL");
		expectedLines = 2;
	}
	
	@UnitTest(startComponent="CloudLogETVXSLTMessages")
	public void testDebugMinLevel() throws Exception {
		setupTest("debug", null);
		expectedLines = 10;
	}
	
	void setupTest( String xslt_min_severity, String etv_min_severity) {
		MediationContext ctx = getMediationContext();
		
		ETVInfoCollection etvinfo = new ETVInfoCollection();

		etvinfo.add( new ETVInfo("This is a message", ETVInfo.MessageSeverity.INFO) );
		etvinfo.add( new ETVInfo("This is a warning message",  ETVInfo.MessageSeverity.WARNING ) );
		etvinfo.add( new ETVInfo("This is an error message",  ETVInfo.MessageSeverity.ERROR ) );
		etvinfo.add( new ETVInfo("This is a critical message",  ETVInfo.MessageSeverity.CRITICAL ) );
		
		List<String> messages = new ArrayList<String>();
		
		messages.add("debug|This is a debug message");
		messages.add("This is a default severity message");
		messages.add("info|This is an info message");
		messages.add("warn|This is a warning message");
		messages.add("error|This is an error message");
		messages.add("fatal|This is a fatal message");
		
		

		ctx.setProperty("xsltstepMessages", messages);
		ctx.setProperty("etvMessages", etvinfo);
		ctx.setProperty("cloudLogSummary", "This is the cloud log of ETV and XSLT messages");
		ctx.setProperty("cloudLogFormat", "csv");
		if ( xslt_min_severity != null ) {
			ctx.setProperty("cloudLogMinLevel", xslt_min_severity);
			log.info("Testing with minLevel = " + xslt_min_severity);
		}
		if ( etv_min_severity != null ) {
			ctx.setProperty("etvMinSeverity", etv_min_severity);
			log.info("Testing with ETV minLevel = " + etv_min_severity);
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
