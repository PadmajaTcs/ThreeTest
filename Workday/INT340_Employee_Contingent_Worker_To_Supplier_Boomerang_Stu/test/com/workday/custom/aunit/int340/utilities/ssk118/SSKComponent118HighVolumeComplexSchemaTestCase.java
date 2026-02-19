package com.workday.custom.aunit.int340.utilities.ssk118;

import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int340.utilities.UtilitiesTestCase;

//@AssemblyTest(project="INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu")
public class SSKComponent118HighVolumeComplexSchemaTestCase extends UtilitiesTestCase {

	public static final String FLEXLOG_CONFIGURATION = "test/ssk/ssk118/SSK118_FlexLogForTests.xml";
	public static final String FLEXLOG_CUSTOM_LOG_FX = "test/ssk/ssk118/SSK118_FlexLog_customLogFunction.xsl";

	@Override
	protected String getFlexLogConfigurationFile() {
		return FLEXLOG_CONFIGURATION;
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testTripleRequestNoDetailsLogByPropertyClear() throws Exception {

	}


	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Validations
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@Override
	protected void extendedExitStateVerification(Throwable t) throws Exception {
		// TODO Auto-generated method stub

	}

	
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@AtComponent(id="RouteMessages_118")
	public Action mockRouteMessages118() throws Exception {
		return new StandardAction(Action.Type.terminate);
	}
}
