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

/**
 * Tests the detection and handling of invalid attributes on File and CloudLog elements
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestBadAttributes extends AssemblyTestCase {
	String		expectedExceptionMessage;
	Throwable	caughtException;
	
	Logger log = LogControl.getLogger( getClass() );

	@UnitTest(startComponent="MDTOXML")
	public void testFileOneBad() throws Exception {
		
		//
		// an XML file with an ndto:Files element with one bad attribute
		//
		setMessagePart(0, "test/output/TestBadAttributes-1.xml", "text/xml");
		expectedExceptionMessage = "The element {urn:com.workday/multiDocumentTransform/Output}File contains attribute(s) which are not allowed on this element: {urn:badNamespace}deliverable";
	}
	
	@UnitTest(startComponent="MDTOXML")
	public void testFileMultipleBad() throws Exception {
		//
		// an XML file with an ndto:Files element with one bad attribute
		//
		setMessagePart(0, "test/output/TestBadAttributes-2.xml", "text/xml");
		expectedExceptionMessage = "The element {urn:com.workday/multiDocumentTransform/Output}File contains attribute(s) which are not allowed on this element: {urn:com.workday/multiDocumentTransform/Output}type, unknown, deliverable";
		
	}
	
	@UnitTest(startComponent="MDTOXML")
	public void testCloudLogMultipleBad() throws Exception {
		//
		// an XML file with an ndto:Files element with one bad attribute
		//
		setMessagePart(0, "test/output/TestBadAttributes-3.xml", "text/xml");
		expectedExceptionMessage = "The element {urn:com.workday/multiDocumentTransform/Output}CloudLog contains attribute(s) which are not allowed on this element: unknown";
	}
	
	@Override
	public void setUp() throws Exception {
		super.setUp();
		caughtException = null;
	}

	
	@AtComponent(id="PutErrorMessage")
	public Action mockPIM() {
		MediationContext ctx = getMediationContext();
		log.error("An error was caught: " + ctx.getErrorMessage(), ctx.getException() );
		caughtException = ctx.getException().getCause();
		return new StandardAction ( Type.mock );
	}
	
	@AtComponent(id="Abort", step="Eval")
	public Action mockTidyUp() {
		return new StandardAction ( Type.mock );
	}
	

	@AssertAfterCompletion
	public void validateAtCompletion() throws Exception {

		assertNotNull( "An Exception was expected", caughtException);
		assertEquals( "Exception message was not as expected", expectedExceptionMessage, caughtException.getMessage() );
	}
	

}
