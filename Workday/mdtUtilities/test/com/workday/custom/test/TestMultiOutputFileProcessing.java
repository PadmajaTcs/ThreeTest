package com.workday.custom.test;

import java.io.InputStream;

import javax.xml.transform.stream.StreamSource;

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
import com.workday.custom.charutils.BOMUtils;
import com.workday.custom.mdt.Constants;
import com.workday.custom.mdt.FileAttachment;
import com.workday.esb.intsys.ParsedIntegrationSystems;

/**
 * Test setting up two test files in a temporary directory -one XML and one plain text
 * 
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving launch and integration system configuration")
public class TestMultiOutputFileProcessing extends AssemblyTestCase {
	int	fileCount;
	
	Logger log = LogControl.getLogger(getClass());

	@UnitTest(startComponent="TransformNonClassic")
	public void testMultiOutput() throws Exception {
		setVariable("xslt", "test/NDT-DemoMultiOutputFile.xsl", "text/xml");
		setVariable("mdt_inputDocument", "test/TransformInput.xml", "text/xml");
		
		MediationContext context = getMediationContext();
		context.setProperty( ParsedIntegrationSystems.INTEGRATION_SYSTEM_PROPERTY, loadParsedIntegrationSystem( getTestResourceInputStream("test/DemoMultiFile-1-IS.xml") ) );

		context.setProperty("mdt_attachEvent", "DummyEventWID");

	}
	
	@Override
	public void setUp() {
		fileCount = 0;
	}
	
	static final String filenames[] = {"xttOutputFile.csv","Request.xml","DirectOutput.txt"};
	static final boolean addBOM[] = {false,false,true};
	static final boolean deliverable[] = {true,false,true};
	static final boolean retrieved[] = {false,true,false};
	static final String labels[] = {"My Output Document", null, null};
	
	@AssertAfter(id="ProcessFile",step="eval")
	public void validateMDTOFile() throws Exception {
		MediationContext ctx = getMediationContext();
		
		Object o_attachnentDetails = ctx.getProperty( Constants.MDTO_PROP_ATT_DETAILS );
		assertNotNull( Constants.MDTO_PROP_ATT_DETAILS, o_attachnentDetails );
		assertTrue( Constants.MDTO_PROP_ATT_DETAILS + " instanceof " + FileAttachment.class.getName(), o_attachnentDetails instanceof FileAttachment );
		FileAttachment attachment = (FileAttachment)o_attachnentDetails;
		
		assertEquals("Filename", filenames[fileCount], attachment.getFilename() );
		assertEquals("Deliverable", deliverable[fileCount], attachment.isDeliverable() );
		assertEquals("Retrieved", retrieved[fileCount], attachment.isRetrieved() );
		String label = labels[fileCount];
		if ( label != null ) {
			assertEquals("Label", label, attachment.getLabels() );
		}
		else {
			assertNull("Label", attachment.getLabels() );
		}
	}
	
	@AssertAfter(id="ChangeContentTypeXML")
	public void validateFile() throws Exception {
		
		MediationContext ctx = getMediationContext();
		log.info("File " + fileCount);
		assertEquals("Filename", filenames[fileCount], String.valueOf( getProperty(ctx, "Filename", "store_filename") ) );

		
		assertEquals("Deliverable", deliverable[fileCount], getBooleanProperty(ctx, "Deliverable", "store_deliverable") );
		assertEquals("Retrieved", retrieved[fileCount], getBooleanProperty(ctx, "Deliverable", "store_retrieved") );
		
		boolean add_bom = getBooleanProperty(ctx, "addBOM", "store_addBOM") ;
		
		assertEquals("addBOM", addBOM[fileCount], add_bom);
		
		try(
			@SuppressWarnings({ "unused", "unchecked" })
			InputStream input = ((StreamSource)ctx.getMessage().getMessage( new Class[] { StreamSource.class })).getInputStream() ) {
			byte bom[] = new byte[3];
			input.read(bom);
			byte utf8_bom[] = BOMUtils.getBOMForEncoding("utf-8"); 
			if (add_bom) {
				assertEquals("BOM", utf8_bom[0], bom[0]);
			}
			else {
				assertFalse("BOM", utf8_bom[0] == bom[0]);
			}
		}

		++fileCount;
	}
	
	@AssertAfter(id="ChangeContentTypeNonXML")
	public void validateNonXML() throws Exception {
		validateFile();
	}
	
	boolean getBooleanProperty(MediationContext ctx, String label, String name) throws Exception {
		return ((Boolean)getProperty(ctx, label, name)).booleanValue();
	}
	
	Object getProperty(MediationContext ctx, String label, String name) throws Exception {
		Object o = ctx.getProperty( name );
		assertNotNull(label, o);
		return o;
	}
	
	@AtComponent(id="ReportOutputStorage")
	public Action mockReportStorage() {
		return new StandardAction(Type.mock);
	}
	
	@AtComponent(id="PutErrorMessage")
	public Action mockPIM() {
		MediationContext context = getMediationContext();
		
		log.error( context.getProperty("ErrorMessage").toString() );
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

		log.info(ctx.getMessage().getRootPartAsText());
	}

}
