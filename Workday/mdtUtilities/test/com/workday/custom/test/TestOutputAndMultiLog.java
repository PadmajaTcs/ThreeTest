package com.workday.custom.test;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.workday.aunit.AssemblyTestCase;
import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.Action.Type;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfterCompletion;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.mdt.Constants;
import com.workday.custom.mdt.MDTCloudLogs;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestOutputAndMultiLog extends AssemblyTestCase {
	boolean	errorCaught;
	LogValidator		logValidator;
	int		cloudLogCount;
	int		outputFileCount;
	
	Logger log = LogControl.getLogger( getClass() );

	/**
	 * Test that we can run to completion with no errors
	 * @throws Exception
	 */
	
	@UnitTest(startComponent="TransformNonClassic")
	public void testMultiLog() throws Exception {
		setVariable("xslt", "test/MDT-SimpleDemo-1-1-1.xsl", "text/xsl");
		setVariable("mdt_inputDocument", "test/TransformInput.xml", "text/xml" );
		
	}
	

	
	@Override
	public void setUp() throws Exception {
		super.setUp();
		errorCaught = false;
		cloudLogCount = 0;
		outputFileCount = 0;
	}
	
	
	@AtComponent(id="PutErrorMessage")
	public Action mockPIM() {
		MediationContext ctx = getMediationContext();
		log.error("An error was caught: " + ctx.getErrorMessage(), ctx.getException() );
		errorCaught = true;
		return new StandardAction ( Type.mock );
	}
	
	@AtComponent(id="Abort", step="Eval")
	public Action mockTidyUp() {
		return new StandardAction ( Type.mock );
	}
	
	@AtComponent(id="ReportNoFiles")
	public Action mockReportNoFiles() {
		MediationContext ctx = getMediationContext();
		ctx.setErrorHandled(true);
		ctx.setException(null);
		return new StandardAction ( Type.mock );
	}
	
	@AtComponent(id="CloudLogMessages-ReportAttachment")
	public Action mockReportAttachment() {
		MediationContext ctx = getMediationContext();
		Boolean log_has_attachment = (Boolean)ctx.getProperty("log_has_messages");
		if ( log_has_attachment) {
			++cloudLogCount;
		}

		return new StandardAction ( Type.mock );
	}
	
	@AtComponent(id="doStoreMDTO")
	public Action mockStore() {
		MediationContext ctx = getMediationContext();
		Boolean store_output = (Boolean)ctx.getProperty( "mdto_processOutput" );
		if ( store_output ) {
			++outputFileCount;
		}
		return new StandardAction ( Type.mock );
	}

	@AssertAfterCompletion
	public void validateAtCompletion() throws Exception {
		MediationContext ctx = getMediationContext();
		
		//
		// Check that we've had no exceptions
		//
		
		Throwable t = ctx.getException();
		if ( t!= null ) {
			LogControl.getLogger(getClass()).error("An unexpected error occurred" + t.getMessage() + " at " + ctx.getErrorComponentId(), t);
		}
		assertNull( "An unexpected exception occurred", t);
		
		assertFalse("An unexpected error occurred and was handled", errorCaught);

		Object o_cloud_log = ctx.getProperty(Constants.PROP_CLOUD_LOG);
		assertNotNull( "Property " +Constants.PROP_CLOUD_LOG + " not found in context", o_cloud_log );
		assertTrue("Property " +Constants.PROP_CLOUD_LOG + " was not an instance of MDTCloudLogs", o_cloud_log instanceof MDTCloudLogs);

		//
		// We should have no errors, one main output file, and two cloud-log files
		//
		
		assertEquals("Cloud log count", 2, cloudLogCount);
		assertEquals("Output file count", 1, outputFileCount);
	}
	
	interface LogValidator {
		
		public void validateLog(MDTCloudLogs.CloudLog log) throws Exception;
	}
	

}
