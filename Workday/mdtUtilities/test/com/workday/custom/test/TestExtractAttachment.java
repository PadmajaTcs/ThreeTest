package com.workday.custom.test;

import javax.xml.transform.stream.StreamSource;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationMessage;
import com.capeclear.mediation.MessageVariable;
import com.workday.aunit.AssemblyTestCase;
import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.Action.Type;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.AssertAfterCompletion;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestExtractAttachment extends AssemblyTestCase {
	String	targetVariable = null;
	boolean	errorCaught;
	
	Logger log = LogControl.getLogger( getClass() );

	/**
	 * Extract to current message
	 * 
	 * @throws Exception
	 */
	@UnitTest(startComponent="GetAttachmentFromIS")
	public void testExtractToMessage() throws Exception {
		targetVariable = null;
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "handleError", Boolean.FALSE );
	}
	
	/**
	 * Extract to current message with WID selection
	 * 
	 * @throws Exception
	 */
	@UnitTest(startComponent="GetAttachmentFromIS")
	public void testExtractToMessageWithWID() throws Exception {
		targetVariable = null;
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "handleError", Boolean.FALSE );
		ctx.setProperty( "integrationSystemWID", "c41e5b2cc808011c3284f3c5b9018097");
	}
	
	/**
	 * Extract to variable
	 * 
	 * @throws Exception
	 */
	
	@UnitTest(startComponent="GetAttachmentFromIS")
	public void testExtractToVariable() throws Exception {
		targetVariable = "myxslt";
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "handleError", Boolean.FALSE );
		ctx.setProperty( "variableName", targetVariable );
	}
	
	@Override
	public void setUp() throws Exception {
		super.setUp();
		setMessagePart(0, "test/GetIntegrationSystemsResponse_Transform.xml", "text/xml");
		errorCaught = false;
	}
	
	@AssertAfter(id="ExtractIntegrationAttachment", step="Base64Decode")
	public void validateExtractedContent() throws Exception {
		validateMessage();
	}
	
	@AtComponent(id="PutErrorMessage")
	public Action mockPIM() {
		MediationContext ctx = getMediationContext();
		log.error("An error was caught: " + ctx.getErrorMessage(), ctx.getException() );
		return new StandardAction ( Type.mock );
	}
	
	@AtComponent(id="Abort", step="Eval")
	public Action mockTidyUp() {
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

		//
		// Check that the target message exists in the intended message/variable
		//
		
		if ( targetVariable == null ) {
			validateMessage();
			//
			// Check that the filename is set correctly
			//
			assertEquals("Filename is not as intended", "Test1.xsl", String.valueOf( eval("parts[0].fileName") ) );
		}
		else {
			MessageVariable var = ctx.getVariables().get(targetVariable);
			assertNotNull( "Target variable does not exist", var);
			validateSource( (StreamSource)var.getSource() );
		}
	}
	
	void validateSource(StreamSource source) throws Exception {
		assertTrue("Decoded attachment does not match expected contents", compare( getTestResourceInputStream("test/Test1.xsl"), "text/xml", source.getInputStream(), "text/xml", Comparator.text) );
	}
	
	void validateMessage() throws Exception {
		MediationContext ctx = getMediationContext();
		MediationMessage msg = ctx.getMessage();
		
		@SuppressWarnings("unchecked")
		StreamSource src = (StreamSource)msg.getMessage( new Class[] { StreamSource.class } );
		validateSource( src );
	}

}
