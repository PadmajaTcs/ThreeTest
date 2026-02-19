package com.workday.custom.test;

import java.net.URL;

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
import com.workday.custom.util.FileUtils;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestParallelRetrieval extends AssemblyTestCase {
	Logger log = LogControl.getLogger( getClass() );

	@UnitTest(startComponent="EventDocumentRetrieval")
	public void testParallelRetrieval() throws Exception {
		setMessagePart(0, "test/GetEventDocuments_1.xml", "text/xml");
		MediationContext ctx = getMediationContext();
		ctx.setProperty("anyDocumentTags", "2bea9621794710001a97acff14700001,57dd9b291fc74888a9b132266b67d832");
		ctx.setProperty("tempDirectory", FileUtils.createTempDirectory(ctx, "attachments") );
		
		//
		// Set up the blobitory contents
		//
		
		putToBlobitory("test/testattachment.txt", "244441aa277501e047f8fb74dd022a11", "5a265c70-2f4e-4244-0146-2c4765380c46", "text/plain");
		putToBlobitory("test/workers-1.xml", "DISTest", "5e641d3e-403d-4634-3310-7a1f60583131", "text/xml");
		putToBlobitory("test/workers-2.xml", "DISTest", "5e641d3e-403d-4634-3310-7a1f60583132", "text/xml");
		putToBlobitory("test/workers-3.xml", "DISTest", "5e641d3e-403d-4634-3310-7a1f60583133", "text/xml");
		putToBlobitory("test/workers-4.xml", "DISTest", "5e641d3e-403d-4634-3310-7a1f60583134", "text/xml");

	}
	
	@AssertAfter(id="FilterAndSortDocuments", step="Transform")
	public void validateFilteredContent() throws Exception {
		assertEquals("Incorrect number of documents", "5", eval("parts[0].xpath('count(/*/wd:Repository_Document)')").toString());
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


		assertEquals("Incorrect number of aggregated documents", "5", eval("parts[0].xpath('count(/*/*)')").toString() );
		assertEquals("Incorrect sorting of text file", "testattachment.txt", eval("parts[0].xpath('/*/mdti:File[1]/@mdti:filename')") );
		Object o_href = eval("parts[0].xpath('/*/mdti:File[1]/@mdti:href')");
		assertFalse("href not present or empty", o_href == null || (o_href.toString().trim().length() == 0));
		assertTrue("Missing/incorrect text file",  compare(getTestResourceInputStream("test/testattachment.txt"),"text/plain", new URL(o_href.toString()).openStream(), "text/plain", Comparator.text) );
	}

}
