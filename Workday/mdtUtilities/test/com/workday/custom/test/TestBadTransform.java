package com.workday.custom.test;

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
import com.workday.aunit.annotations.AssertBefore;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test handling of stylesheet errors")
public class TestBadTransform extends AssemblyTestCase {

	Validator		validator;
	
	Logger log = LogControl.getLogger( getClass() );

	@UnitTest(startComponent="TransformNonClassic")
	public void testNonWellFormed() throws Exception {
		
		//
		// an XML file with an ndto:Files element with no element children
		//
		setVariable("xslt", "test/BadStylesheet-1.xsl", "text/xsl");
		setVariable("mdt_inputDocument", "test/TransformInput.xml", "text/xml" );
		
		validator = new Validator() {
			@Override public void validate(MediationContext ctx) throws Exception {
				String err_msg = String.valueOf( ctx.getProperty("ErrorMessage") );
				assertEquals("Error message incorrect for uncompilable stylesheet", "The stylesheet contains an error and cannot be compiled.  Please see the integration server log for more details", err_msg);
			}
		};
	}
	
	@UnitTest(startComponent="TransformNonClassic")
	public void testXPathError() throws Exception {
		
		//
		// an XML file with an ndto:Files element with no element children
		//
		setVariable("xslt", "test/BadStylesheet-2.xsl", "text/xsl");
		setVariable("mdt_inputDocument", "test/TransformInput.xml", "text/xml" );
		
		validator = new Validator() {
			@Override public void validate(MediationContext ctx) throws Exception {
				String err_msg = String.valueOf( ctx.getProperty("ErrorMessage") );
				String err_details = String.valueOf( ctx.getProperty("DetailMessage") );
				assertTrue( "Error message did not include XPath error description", err_msg.contains( "sequence of more than one item") );
				assertTrue( "Details message does not include XSLT location information", err_details.contains("line 8") );
			}
		};
	}
	
	@AtComponent(id="doProcessDirectOutput")
	public Action goneTooFar() throws Exception {
		return new StandardAction ( Type.terminate );
	}
	

	
	@Override
	public void setUp() throws Exception {
		super.setUp();
	}
	
	
	@AtComponent(id="PutErrorMessage")
	public Action mockPIM() {
		MediationContext ctx = getMediationContext();
		log.error("An error was caught: " + ctx.getErrorMessage(), ctx.getException() );
		return new StandardAction ( Type.mock );
	}
	
/*	@AtComponent(id="Abort", step="Eval")
	public Action mockTidyUp() {
		return new StandardAction ( Type.mock );
	}*/
	
	/**
	 * Validate that after MDTO processing there are no mdto:CloudLog elements in the generated file
	 */

	@AssertAfter(id="ProcessFile", step="eval")
	public void validateNoLogElements() {

		
	}
	
	@AtComponent(id="doStoreMDTO")
	public Action mockStore() {
		return new StandardAction ( Type.mock );
	}
	
	@AssertBefore(id="Abort", step="Eval")
	public void validateErrorReporting() throws Exception {
		validator.validate( getMediationContext() );
	}

	@AssertAfterCompletion
	public void validateAtCompletion() throws Exception {
		
		//
		// Check that we've had an exception
		//
		MediationContext ctx = getMediationContext();
		Throwable t = ctx.getException();
		assertNotNull("An exception was not generated", t);
		assertTrue("Error has been handled and cleared", ctx.isErrorHandled() );

	}
	
	interface Validator {
		
		public void validate(MediationContext ctx) throws Exception;
	}
	

}
