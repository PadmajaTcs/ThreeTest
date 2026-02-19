package com.workday.custom.test.output;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

import javax.xml.transform.stream.StreamSource;

import org.apache.commons.compress.utils.IOUtils;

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
import com.workday.esb.intsys.ParsedIntegrationSystems;

/**
 * Test setting up four output files -
 *  1. one text/csv generated from XML output using XTT processing:
 *  2. Simple XML output
 *  3. Plain text output embedded within an MDTO File element
 *  4. Plain text output direct to temporary filesystem
 * 
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestMultiFile extends AssemblyTestCase {
	Logger log = LogControl.getLogger(getClass());
	int fileCount = 0;
	/**
	 * Comparison data
	 */
	String mimetypes[] = new String[] { "text/csv", "text/xml", "text/plain", "text/plain" };
	String filenames[] = new String[] { "xttOutputFile.csv", "Request.xml", "TextOutput.txt", "DirectOutput.txt" };
	boolean deliverable[] = new boolean[] {true, false, false, true};
	boolean retrieved[] = new boolean[] {false, true, false, false};
	String labels[] = new String[] {null, null, "Output Document", null};
	String	comparisonFiles[] = new String[] {"test/output/xttOutputFile.csv","test/output/Request.xml","test/output/Embedded.txt","test/output/DirectOutput.txt"};

	@UnitTest(startComponent="TransformNonClassic", startStep="Eval")
	public void testMultiFileAllTypes() throws Exception {
		
		MediationContext context = getMediationContext();
		context.setProperty( ParsedIntegrationSystems.INTEGRATION_SYSTEM_PROPERTY, loadParsedIntegrationSystem( getTestResourceInputStream("test/DemoMultiFile-1-IS.xml") ) );

		context.setProperty("mdt_attachEvent", "DummyEventWID");
		setVariable("xslt", "test/output/TestMultiFileAllTypes.xsl", "text/xsl");
		setVariable("mdt_inputDocument", "test/TransformInput.xml", "text/xml");

	}
	
	/**
	 * For the AUnit test we need to create the direct output file here since the security manager in the AUnit test will work differently to that in the
	 * server in that we cannot write files in the temporary directory from the AUnit test whilst we can in the server.
	 * 
	 * @return
	 * @throws Exception
	 */
	
	@AtComponent(id="TransformNonClassic", step="XsltPlus")
	public Action mockFileCreation() throws Exception {
		MediationContext ctx = getMediationContext();
		
		//
		// Create the direct output files
		//
		
		Object o_tmpdir = ctx.getProperty("outputDirectory");
		FileUtils.TempDirectory tmpdir = (FileUtils.TempDirectory)o_tmpdir;
		copyTestFile(tmpdir, "DirectOutput.txt", "test/output/DirectOutput.txt");
		
		ctx.setProperty("aunit_directOutputURL", tmpdir.getPath().resolve("DirectOutput.txt").toUri().toString() );
		
		//copyTestFile(tmpdir, "result-document-with-xtt.txt", "test/DirectNDTOFile.xml");
		
		//
		// Now let the rest of the transform run
		//
		return new StandardAction(Type.invoke);
	}
	
	void copyTestFile(FileUtils.TempDirectory tmpdir, String filename, String testfile) throws IOException {
		try(
			OutputStream output = tmpdir.createFile(filename).getOutputStream();
			InputStream input = getTestResourceInputStream(testfile) ) {
			IOUtils.copy(input, output);
		}
	}
	
/*	@AtComponent( id="StoreInBlobitory", step="Store" )
	public Action finishTest() {
		return new StandardAction(Type.terminate);
	}*/
	
	@AtComponent(id="PutErrorMessage")
	public Action mockPIM() {
		MediationContext context = getMediationContext();
		
		log.error( context.getProperty("ErrorMessage").toString() );
		return new StandardAction(Type.terminate);
	}
	
	@AssertAfter(id="ChangeContentTypeXML", step="ChangeContentType")
	public void validateXmlFile() throws Exception {
		assertEquals("Only second file should be XML", 2, ++fileCount);
		checkFileMetadata();
//		assertMessage( Comparator.dom );
	}
	

	@AssertAfter(id="ChangeContentTypeNonXML", step="ChangeContentType")
	public void validateNonXmlFile() throws Exception {
		//
		// All files except the second should be non-XML
		//
		++fileCount;
		assertTrue( "Only second file should be non-XML", fileCount != 2);
		checkFileMetadata();
		
//		assertMessage( Comparator.text );
	}

	@SuppressWarnings("unchecked")
	void assertMessage( Comparator comparator) throws Exception {
		MediationContext ctx = getMediationContext();
		
		int idx = fileCount - 1;
		StreamSource source = (StreamSource)ctx.getMessage().getMessage( new Class[] { StreamSource.class } );
		assertTrue( "Output message \"" + filenames[idx] + "\" is incorrect", compare( getTestResourceInputStream(comparisonFiles[ idx ]), mimetypes[ idx], source.getInputStream(), getMimeType(), Comparator.dom));
	}
	

	void checkFileMetadata() throws Exception {
		int idx = fileCount-1;
		
		MediationContext ctx = getMediationContext();
		Object o_filename = getProperty(ctx, "store_filename");
		assertEquals("Unexpected filename for file " + fileCount, filenames[ idx ], String.valueOf( o_filename ) );
		assertEquals("Unexpected mimetype for file " + fileCount, mimetypes[ idx ], getMimeType() );
		
		Object o_deliverable = getProperty(ctx, "store_deliverable");
		assertEquals("Unexpected store_deliverable for file " + fileCount, deliverable[ idx ], ((Boolean)o_deliverable).booleanValue() );

		Object o_retrieved = getProperty(ctx, "store_retrieved");
		assertEquals("Unexpected store_retrieved for file " + fileCount, retrieved[ idx ], ((Boolean)o_retrieved).booleanValue() );
		
		if ( labels[ idx ] != null ) {
			Object o_labels = getProperty(ctx, "store_labels");
			assertEquals("Unexpected filename for file " + fileCount, labels[ idx ], String.valueOf( o_labels ) );
		}
		else {
			assertNull("Property store_labels should be unassigned", getProperty(ctx, "store_labels", false) );
		}
	}
	
	String getMimeType() {
		String content_type = getMediationContext().getMessage().getMimeType(0);
		int idx = content_type.indexOf(';');
		return ( idx > 0 ) ? content_type.substring(0, idx) : content_type;
	}
	
	Object getProperty(MediationContext ctx, String property_name) throws Exception {
		return getProperty(ctx, property_name, true);
	}
	
	Object getProperty(MediationContext ctx, String property_name, boolean required) throws Exception {
		Object property = ctx.getProperty( property_name );
		if ( required ) {
			assertNotNull("Property \"" + property_name +"\" not found", property);
		}
		return property;
	}
	
	@AtComponent(id="ReportOutputStorage")
	public Action mockReportOutputStorage() {
		return new StandardAction(Type.mock);
	}
	
	/**
	 * Terminate before attempting to output any cloud-log messages
	 * @throws Exception
	 */
	
	@AtComponent(id="doOutputStandardMessagesToCloudLog")
	public Action stopAfterDocOutput() {
		return new StandardAction(Type.terminate);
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

		assertEquals("Four output files should have been generated", 4, fileCount);
	}	

}
