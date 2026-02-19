package com.workday.custom.aunit.int343b.utilities.ssk175;

import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int343b.utilities.UtilitiesTestCase;
import com.workday.custom.int343b.MediationConstants;

@AssemblyTest(project="INT343b_Update_PO_Fields_from_PR_Boomerang")
public class SSKComponent175TestCase extends UtilitiesTestCase {

	private static final String PROP_PARAMETER_OUT_PARENT_WID = "outParentEventWID175";
	
	private static final String VALUE_EVENT_WID = "12f2fc516b911006b84253ffebc80000";
	
	private static final String EXPECTED_VALUE = "12f2fc516b911006b8409f28d5250000";
	
	public static final String MOCK_MESSAGE_SSK175_MATCH = "test/ssk/ssk175/SSK175_Get_Integration_Event_Response__Match.xml";
	public static final String MOCK_MESSAGE_SSK175_NO_MATCH = "test/ssk/ssk175/SSK175_Get_Integration_Event_Response__NoMatch.xml";
	public static final String MOCK_MESSAGE_SSK175_EMPTY_MESSAGE = "test/ssk/ssk175/SSK175_Get_Integration_Event_Response__EmptyMessage.xml";

	
	@Override
	protected void setUp() throws Exception {
		super.setUp();
		
		ctx.setProperty(MediationConstants.PROPERTY_SSK_EVENT_WID, VALUE_EVENT_WID);
		ctx.setProperty(MediationConstants.PROPERTY_SSK_IS_DEBUG_MODE, false);
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="GetLaunchIntegrationParent")
	public void testMatch() throws Exception {

	}

	@UnitTest(startComponent="GetLaunchIntegrationParent")
	public void testNoMatch() throws Exception {

	}

	@UnitTest(startComponent="GetLaunchIntegrationParent")
	public void testEmptyMessage() throws Exception {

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

	@AssertAfter(id = "InitializeAndFinalize_175", step = "SetValues")
	public void validateOutputParameter() throws Exception {
		String actualValue = null;
		switch(getName()) {
		case "testMatch" :
			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_PARAMETER_OUT_PARENT_WID), ctx.getProperty(PROP_PARAMETER_OUT_PARENT_WID));
			actualValue = ctx.getProperty(PROP_PARAMETER_OUT_PARENT_WID).toString();
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_MATCH, PROP_PARAMETER_OUT_PARENT_WID, EXPECTED_VALUE, actualValue), EXPECTED_VALUE, actualValue);
			break;
		case "testNoMatch" :
			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_PARAMETER_OUT_PARENT_WID), ctx.getProperty(PROP_PARAMETER_OUT_PARENT_WID));
			actualValue = ctx.getProperty(PROP_PARAMETER_OUT_PARENT_WID).toString();
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_MATCH, PROP_PARAMETER_OUT_PARENT_WID, "", actualValue), "", actualValue);
			break;
		case "testEmptyMessage" :
			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_PARAMETER_OUT_PARENT_WID), ctx.getProperty(PROP_PARAMETER_OUT_PARENT_WID));
			actualValue = ctx.getProperty(PROP_PARAMETER_OUT_PARENT_WID).toString();
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_MATCH, PROP_PARAMETER_OUT_PARENT_WID, "", actualValue), "", actualValue);
			break;
		default :
			fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName()));
		}
	}
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/

	@Override
	protected String getResourceFileForSSK175() {
		switch(getName()) {
		case "testMatch" :
			return MOCK_MESSAGE_SSK175_MATCH;
		case "testNoMatch" :
			return MOCK_MESSAGE_SSK175_NO_MATCH;
		case "testEmptyMessage" :
			return MOCK_MESSAGE_SSK175_EMPTY_MESSAGE;
		default :
			return super.getResourceFileForSSK175();
		}
	}

}
