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
import com.workday.aunit.annotations.AssertAfterCompletion;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;

/**
 * Test cloud-log processing of xsl:message output
 * @author Doug Lee
 *
 */
@AssemblyTest(project="mdtUtilities", displayLabel="Test retrieving retrieving integration worktag mappings")
public class TestGetIntegrationSystems extends AssemblyTestCase {
	boolean	errorCaught;
	Validator validator;
	
	Logger log = LogControl.getLogger( getClass() );

	/**
	 * 
	 * 
	 * @throws Exception
	 */
	@UnitTest(startComponent="GetIntegrationSystem")
	public void testOneIS() throws Exception {
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "is.handleError", Boolean.FALSE );
		ctx.setProperty("is.system.parse", Boolean.FALSE);
		ctx.setProperty("is.system.wids", "f1a1dec883de01e1e37d9f16930ef2b3");
		
		validator = new Validator() {
			@Override public void validate(MediationContext ctx) {
				assertEquals("Message should contain one request", "1", eval("parts[0].xpath('count(//wd:Integration_System_Reference)')"));
			}
		};
	}
	/**
	 * Test that when integration attributes are found which specify an integration worktag mapping that a valid request is generated and that no error occurs
	 * 
	 * @throws Exception
	 */	
	
	@UnitTest(startComponent="GetIntegrationSystem")
	public void testGetMultipleSystems() throws Exception {
		MediationContext ctx = getMediationContext();
		ctx.setProperty( "is.handleError", Boolean.FALSE );
		ctx.setProperty("is.system.parse", Boolean.FALSE);
		List<String> wids = new ArrayList<String>();
		wids.add("f1a1dec883de01e1e37d9f16930ef2b3");
		wids.add("f1a1dec883de01e1e37d9f16930ef2b4");
		
		ctx.setProperty( "is.system.wids", wids);
		
		validator = new Validator() {
			@Override public void validate(MediationContext ctx) {
				assertEquals("Message should contain 2 worktag mappings", "2", String.valueOf( eval("parts[0].xpath('count(/env:Envelope/env:Body/wd:Get_Integration_Systems_Request/wd:Request_References/wd:Integration_System_Reference)')") ) ) ;
			}
		};
	}
	
	@AtComponent(id="GetIntegrationSystemPages")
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
