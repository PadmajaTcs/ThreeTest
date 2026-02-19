package com.workday.custom.test;

import java.util.ArrayList;
import java.util.List;

import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.workday.aunit.AssemblyTestCase;
import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.Action.Type;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;

@AssemblyTest(project="mdtUtilities", displayLabel="Test lookup data attachment extraction")
public class TestGetLookupData extends AssemblyTestCase{
	Logger log = LogControl.getLogger( getClass() );
	int	attachmentCount;
	String	expectedFilenames[];
	
	boolean	error_caught;

	@UnitTest(startComponent="RetrieveLookupData")
	public void testThreeAttachments() throws Exception {
		List<String> wids = new ArrayList<String>();
		wids.add("9115a54e38a101c41524b4bdb43b3980");
		wids.add("9115a54e38a101b297890b44cb3a0114");
		
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "integrationSystemWIDRefList", wids );
		ctx.setProperty("tempDirectory", com.workday.custom.util.FileUtils.createTempDirectory(ctx, "test") );
		ctx.setProperty("mdt_wsVersion", "v33.0");
		ctx.setProperty("mdt_configEffectiveDate", java.time.LocalDate.now().toString() );
		ctx.setProperty("mdt_configEntryDateTime", java.time.LocalDateTime.now().toString() );
		expectedFilenames = new String[] { "empty.txt", "XmlWithBOM.xml", "beautiful.txt"};
	}
	
	@AtComponent(id="GetISPages")
	public Action mockGetISPages() throws Exception {
		setMessagePart(0, "test/input/LookupDataAttachments.xml", "text/xml");
		return new StandardAction( Type.mock );
	}
	
	@AtComponent(id="reportLookupError")
	public Action mockReportLookupError() throws Exception {
		log.error("An error was caught", getMediationContext().getException() );
		error_caught = true;
		return new StandardAction( Type.mock );
	}
	
	@AssertAfter(id="WrapAttachmentXML", step="XsltPlus")
	public void checkXMLFile() throws Exception {
		validateFilename();
	}
	
	@AssertAfter(id="RefAttachmentNonXML",step="Write")
	public void checkNonXMLFile() throws Exception {
		validateFilename();
	}
	
	public void validateFilename() throws Exception {
		assertEquals( "Incorrect filename", expectedFilenames[ attachmentCount ], getMediationContext().getProperty( "mdti_filename") );
		++attachmentCount;
	}

	public void validateAtCompletion() throws Exception {
		MediationContext ctx = getMediationContext();
		Throwable t = ctx.getException();
		if ( ( t != null ) && !ctx.isErrorHandled() ) {
			log.error("Unexpected exception", t);
			assertNotNull("Unexpected exception", t);
		}
		
		assertFalse("An exception was handled", error_caught);
		assertEquals("Incorrect attachment count", 3, attachmentCount);
	}
	
	public void setUp() {
		error_caught = false;
		attachmentCount = 0;
	}
}
