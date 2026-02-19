package com.workday.custom.logging.test;

import java.io.BufferedReader;
import java.io.InputStreamReader;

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
import com.workday.aunit.annotations.AssertBefore;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.logging.CloudLogCount;
import com.workday.custom.logging.CloudLogLevel;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test XSLT with xsl:message and CloudLog output")
public class TestMDTOCloudLog extends AssemblyTestCase {
	Logger log = LogControl.getLogger( getClass() );
	int expectedLines;

	@UnitTest(startComponent="TransformNonClassic")
	public void testDefaultMinLevel() throws Exception {
		setVariable("mdt_inputDocument", "test/TransformInput.xml", "text/xml" );
		setVariable("xslt", "test/MDT-DemoLogging.xsl", "text/xsl" );
		expectedLines = 3;
	}
	
	@AssertBefore(id="CloudLogMessages-Store", step="Store")
	public void validateLog() {
		//
		// We should have a log with 1 error, 1 warning and 1 info message
		//
		MediationContext ctx = getMediationContext();
		Object o_counts = ctx.getProperty("_cloudLogCount");
		assertTrue("_cloudLogCount incorrect object", o_counts instanceof CloudLogCount);
		CloudLogCount counts = (CloudLogCount)o_counts;
		
		assertEquals("Info messages", 1, counts.getCount(CloudLogLevel.info) );
		assertEquals("Warn messages", 1, counts.getCount(CloudLogLevel.warn) );
		assertEquals("Error messages", 1, counts.getCount(CloudLogLevel.error));
		assertEquals("Debug messages", 0, counts.getCount(CloudLogLevel.debug));
		assertEquals("Fatal messages", 0, counts.getCount(CloudLogLevel.fatal));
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
	
	@AtComponent(id="ReportOutputStorage")
	public Action mockOutputFileAttachment() {
		return new StandardAction(Type.mock);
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
