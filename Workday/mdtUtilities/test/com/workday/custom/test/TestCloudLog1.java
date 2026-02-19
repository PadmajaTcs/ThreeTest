package com.workday.custom.test;

import java.util.Iterator;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.workday.aunit.AssemblyTestCase;
import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.Action.Type;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.AssertAfterCompletion;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.logging.CloudLogLevel;
import com.workday.custom.mdt.Constants;
import com.workday.custom.mdt.FileAttachment;
import com.workday.custom.mdt.MDTCloudLogs;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestCloudLog1 extends AssemblyTestCase {
	boolean	errorCaught;
	boolean	noFilesGenerated;
	LogValidator		logValidator;
	
	Logger log = LogControl.getLogger( getClass() );

	@UnitTest(startComponent="MDTOXML")
	public void testDefaults() throws Exception {
		//
		// Perform initialization which would be performed prior to the transform
		//
		com.workday.custom.mdt.MDTCloudLogs.getCloudLogs( getMediationContext() );
		//
		// an XML file with an ndto:Files element with no element children
		//
		setMessagePart(0, "test/NDTO-EmptyFiles.xml", "text/xml");
		
		logValidator = new LogValidator() {
			@Override public void validateLog(MDTCloudLogs.CloudLog log) throws Exception {

				//
				// For this case all of the log values should be default
				//

				assertEquals("html", log.getType() );
				FileAttachment attachment = log.getAttachmentConfiguration();
				assertEquals("cloud-log.html", attachment.getFilename() );
				assertEquals("P7D",attachment.getRetentionPeriod() );
				assertFalse("Log should have no messages", log.hasMessages() );

			}
		};
	}
	
	@UnitTest(startComponent="MDTOXML")
	public void testConfigureLog() throws Exception {
		//
		// an XML file with an ndto:Files element with a single ndto:ClougLog element changing the default log properties
		//
		setMessagePart(0, "test/ndtcloudlog/NDTO-SetDefaultLog.xml", "text/xml");
		
		//
		// Validate that the log configuration has been changed to match the values in the file
		//
		
		logValidator = new LogValidator() {
			@Override public void validateLog(MDTCloudLogs.CloudLog log) throws Exception {

				//
				// For this case all of the log values should be taken from the MDTO file
				//

				assertEquals("csv", log.getType() );
				FileAttachment attachment = log.getAttachmentConfiguration();
				assertEquals("ValidationMessages.csv", attachment.getFilename() );
				assertEquals("P14D",attachment.getRetentionPeriod() );
				assertEquals("Validation messages", attachment.getDescription() );
				assertFalse("Log should have no messages", log.hasMessages() );

			}
		};
		
	}
	
	@UnitTest(startComponent="MDTOXML")
	public void testTwoMessages() throws Exception {
		//
		// an XML file with an ndto:Files element with a ndto:ClougLog element changing the default log properties and two ndto:CloudLog elements adding messages
		//
		setMessagePart(0, "test/ndtcloudlog/NDTO-LogWithMessages.xml", "text/xml");
		
		logValidator = new LogValidator() {
			@Override public void validateLog(MDTCloudLogs.CloudLog log) throws Exception {
				assertEquals("csv", log.getType() );
				FileAttachment attachment = log.getAttachmentConfiguration();
				assertEquals("ValidationMessages.csv", attachment.getFilename() );
				assertEquals("P14D",attachment.getRetentionPeriod() );
				assertEquals("Validation messages", attachment.getDescription() );
				
				assertTrue("Log should have messages", log.hasMessages() );
				Iterator<MDTCloudLogs.CloudLogMessage>	itr = log.getMessages();

				assertTrue("Should have two messages", itr.hasNext() );
				MDTCloudLogs.CloudLogMessage msg = itr.next();
				assertNotNull(msg);
				assertEquals("Message#1 - Level incorrect", CloudLogLevel.error, msg.getLevel() );
				assertEquals("Message#1 - message incorrect", "Message1", msg.getMessage() );
				assertEquals("Message#1 - detail incorrect", "Detail1", msg.getDetails() );
				assertNull("Message#1 - ref ID", msg.getReferenceId() );

				assertTrue("Should have two messages", itr.hasNext() );
				msg = itr.next();
				assertNotNull(msg);
				assertEquals("Message#2 - Level incorrect", CloudLogLevel.error, msg.getLevel() );
				assertEquals("Message#2 - message incorrect", "Message2", msg.getMessage() );
				assertNull("Message#2 - detail", msg.getDetails() );
				assertEquals("Message#2 - ref ID", "21001", msg.getReferenceId() );
				
				assertFalse("Two messages expected", itr.hasNext() );
			}
		};
	}
	
	/**
	 * Test a cloud-log message embedded within an output XML message.  We need to validate that a cloud-log entry has been generated, an output file has been generated and 
	 * @throws Exception
	 */
	@UnitTest(startComponent="MDTOXML")
	public void testEmbeddedMessage() throws Exception {
		//
		// an XML file with an ndto:Files element with a ndto:ClougLog element changing the default log properties and two ndto:CloudLog elements adding messages
		//
		setMessagePart(0, "test/ndtcloudlog/NDTO-ContentWithCloudLog.xml", "text/xml");
		
		logValidator = new LogValidator() {
			@Override public void validateLog(MDTCloudLogs.CloudLog log) throws Exception {
				assertTrue("Log should have a message", log.hasMessages() );
				Iterator<MDTCloudLogs.CloudLogMessage>	itr = log.getMessages();

				assertTrue("Should have a message", itr.hasNext() );
				MDTCloudLogs.CloudLogMessage msg = itr.next();
				assertNotNull(msg);
				assertEquals("Level incorrect", CloudLogLevel.info, msg.getLevel() );
				assertEquals("Mmessage incorrect", "Message1", msg.getMessage() );
				assertEquals("Detail incorrect", "Detail1", msg.getDetails() );
				assertNull("Ref ID", msg.getReferenceId() );
				
				assertFalse("Should only have a single message", itr.hasNext() );
				
			}
		};
	}
	

	
	@Override
	public void setUp() throws Exception {
		super.setUp();
		errorCaught = false;
		noFilesGenerated = false;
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
		noFilesGenerated = true;
		MediationContext ctx = getMediationContext();
		ctx.setErrorHandled(true);
		ctx.setException(null);
		return new StandardAction ( Type.mock );
	}
	
	/**
	 * Validate that after MDTO processing there are no mdto:CloudLog elements in the generated file
	 */

	@AssertAfter(id="ProcessFile", step="eval")
	public void validateNoLogElements() {
		MediationContext ctx = getMediationContext();
		Object o_process_output = ctx.getProperty("mdto_processOutput");
		assertNotNull("Process mdt_processOutput was not assigned", o_process_output);
		assertTrue("Process mdt_processOutput was no a boolean", o_process_output instanceof java.lang.Boolean);

		if ((Boolean)o_process_output) {
			assertFalse("CloudLog content detected in output file", (Boolean)eval("parts[0].xpathB('exists(//mdto:CloudLog)')") );
			
		}
	}
	
	@AtComponent(id="doStoreMDTO")
	public Action mockStore() {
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
			LogControl.getLogger(getClass()).error("An unexpected error occurred" + t.getMessage(), t);
		}
		assertNull( "An unexpected exception occurred", t);
		
		assertFalse("An unexpected error occurred and was handled", errorCaught);

		Object o_cloud_log = ctx.getProperty(Constants.PROP_CLOUD_LOG);
		assertNotNull( "Property " +Constants.PROP_CLOUD_LOG + " not found in context", o_cloud_log );
		assertTrue("Property " +Constants.PROP_CLOUD_LOG + " was not an instance of MDTCloudLogs", o_cloud_log instanceof MDTCloudLogs);
		//
		// Get the default cloud log
		//

		logValidator.validateLog( ((MDTCloudLogs)o_cloud_log).getCloudLog(null) );
	}
	
	interface LogValidator {
		
		public void validateLog(MDTCloudLogs.CloudLog log) throws Exception;
	}
	

}
