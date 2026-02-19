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
 * Test processing for retrieving blobitory documents
 * 
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving a document from the blobitory")
public class TestRetrieveDocument extends AssemblyTestCase {
	boolean	errorCaught;
	String	filename;
	String	mimetype;
	
	Logger log = LogControl.getLogger( getClass() );

	/**
	 * Test retrieval of an XML document for which no filename is passed as a parameter and none is available on the retrieved blobitory entry
	 * 
	 * @throws Exception
	 */
	@UnitTest(startComponent="RetrieveDocument")
	public void testRetrieveXML() throws Exception {
		MediationContext ctx = getMediationContext();
		
		String collection_name = "cloud";
		String entry_id = "1";
		
		ctx.setProperty( "documentId", collection_name + "/" + entry_id);
		mimetype = "text/xml";
		this.putToBlobitory("test/workers-1.xml", collection_name, entry_id, "text/xml");
		filename = "noname";
	}
	
/*	@UnitTest(startComponent="RetrieveDocument")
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
	}*/
	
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
		// We should have the source document wrapped in an ndti:File element
		//
		
		assertTrue( "Output is not correct", (Boolean)eval("vars['c2pMdtiInputDocument'].xpathB('/mdti:File/workers')") );

	}
	

}
