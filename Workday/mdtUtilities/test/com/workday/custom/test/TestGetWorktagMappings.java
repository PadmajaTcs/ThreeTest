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
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving retrieving integration worktag mappings")
public class TestGetWorktagMappings extends AssemblyTestCase {
	boolean	errorCaught;
	Validator validator;
	
	Logger log = LogControl.getLogger( getClass() );

	/**
	 * Test that when no integration attributes specify an integration worktag mapping that no request is generated and that no error occurs
	 * 
	 * @throws Exception
	 */
	@UnitTest(startComponent="GetWorktags")
	public void testNoWorktags() throws Exception {
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "getworktags_handleError", Boolean.FALSE );
		setMessagePart(0, "test/GetIntegrationSystemsResponse_Transform.xml", "text/xml");
		
		validator = new Validator() {
			@Override public void validate(MediationContext ctx) {
				assertTrue("Message should be null", (Boolean)eval("message.length == 0"));
			}
		};
	}
	/**
	 * Test that when integration attributes are found which specify an integration worktag mapping that a valid request is generated and that no error occurs
	 * 
	 * @throws Exception
	 */	
	
	@UnitTest(startComponent="GetWorktags")
	public void testGetWorktags() throws Exception {
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "getworktags_handleError", Boolean.FALSE );
		setMessagePart(0, "test/worktags/Get_IS_With_WorktagMappings.xml", "text/xml");
		
		validator = new Validator() {
			@Override public void validate(MediationContext ctx) {
				assertTrue("Message should be nonnull", (Boolean)eval("message.length > 0"));
				assertEquals("Message should contain 2 worktag mappings", "2", String.valueOf( eval("parts[0].xpath('count(//wd:Integration_Worktag_Mapping_Reference)')") ) ) ;
			}
		};
	}
	
	@AtComponent(id="GetIntegrationWorktagMappings")
	public Action stopAtPagedGet() {
		return new StandardAction ( Type.mock );
	}
	
	@Override
	public void setUp() throws Exception {
		super.setUp();
		errorCaught = false;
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
		assertFalse(errorCaught);

		//
		// Check that the target message exists in the intended message/variable
		//
		
		validator.validate(ctx);
	}
	

	interface Validator {
		public void validate(MediationContext ctx) throws Exception;
	}
	
}
