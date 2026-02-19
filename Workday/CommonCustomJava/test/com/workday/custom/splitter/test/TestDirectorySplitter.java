package com.workday.custom.splitter.test;

import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.nio.file.Path;
import java.util.HashSet;
import java.util.Set;

import com.capeclear.logger.LogControl;
import com.capeclear.mediation.MediationContext;
import com.workday.aunit.AssemblyTestCase;
import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.Action.Type;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfterCompletion;
import com.workday.aunit.annotations.AssertBefore;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.util.FileUtils;
import com.workday.custom.util.FileUtils.TempDirectory;

/**
 * Test setting up two test files in a temporary directory -one XML and one plain text
 * 
 * @author Doug Lee
 *
 */
@AssemblyTest(project="CommonCustomJava", displayLabel="Test of the directory splitter")
public class TestDirectorySplitter extends AssemblyTestCase {
	
	Set<String>	filenames = new HashSet<String>();

	@UnitTest(startComponent="TestDirectorySplitter")
	public void testDirectorySplitter() throws Exception {
		MediationContext ctx = getMediationContext();
		
		TempDirectory temp = FileUtils.createTempDirectory(ctx, "XsltOutput");
		
		Path temp_path = temp.getPath();
		File temp_dir = temp_path.toFile();
		
		createTestFile(temp_dir, "test_xml.xml", "<?xml version='1.0' encoding='utf-8'?><test/>");
		createTestFile(temp_dir, "test_txt.txt", "This is a test");
		
		filenames.add("test_xml.xml");
		filenames.add("test_txt.txt");
		
		ctx.setProperty( "testDirectory", temp );
		
		
	}
	
	@AtComponent(id="ProcessSplitFile", step="Log")
	public Action mockStore() {
		String filename = eval("util.currentFilename").toString();
		
		if ( !filenames.remove(filename) ) {
			return new StandardAction(Type.mock_exception, new RuntimeException("Unexpected file " + filename) );			
		}
		else {
			return new StandardAction(Type.mock);
		}
		
	}
	
	@AssertBefore(id="ProcessSplitFile")
	public void validateSplit() throws Exception {
		String filename = eval("util.filename").toString();
		
		assertTrue("Unknown file '" + filename + "'", filenames.remove(filename) );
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
		
		assertEquals("Not all files were processed: " + filenames.toString(), 0, filenames.size() );
	}
	
	static void createTestFile(File dir, String filename, String contents) throws IOException {
		File file = new File(dir, filename);
		
		FileWriter writer = new FileWriter(file);
		writer.write( contents );
		writer.flush();
		writer.close();
	}
	

}
