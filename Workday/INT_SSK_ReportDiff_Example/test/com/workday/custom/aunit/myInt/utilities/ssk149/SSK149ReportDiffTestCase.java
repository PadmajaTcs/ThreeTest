package com.workday.custom.aunit.myInt.utilities.ssk149;

import java.util.HashSet;
import java.util.Set;

import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.myInt.utilities.UtilitiesTestCase;

@AssemblyTest(project="INT_SSK_ReportDiff_Example")
public class SSK149ReportDiffTestCase extends UtilitiesTestCase {

	public static final String VAR_DATA_SOURCE_1 = "myVariable1";
	public static final String VAR_DATA_SOURCE_2 = "myVariable2";
	
	public static final String PROP_PARAMETER_IN_DATA_SOURCE_CURRENT = "inDataSourceCurrent";
	public static final String PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC = "inDataSourceHistoric";
	public static final String PROP_PARAMETER_IN_LIST_CURRENT = "inPropertyWithCurrentList";
	public static final String PROP_PARAMETER_IN_LIST_HISTORIC = "inPropertyWithHistoricList";
	public static final String PROP_PARAMETER_IN_DELTA_ONLY = "inIsReturnChangesOnly";
	public static final String PROP_PARAMETER_IN_LOG_TARGET = "inLogTarget";
	public static final String PROP_PARAMETER_IN_ABORT_ON_ERROR = "inIsAbortOnError";

	public static final String VALUE_POSITION_ID_1 = "P-00001";	//not in historic; added to current		add
	public static final String VALUE_POSITION_ID_2 = "P-00002";	//in historic; changed in current		updated
	public static final String VALUE_POSITION_ID_3 = "P-00003";	//in historic; removed from current		remove
	public static final String VALUE_POSITION_ID_4 = "P-00004";	//in historic; unchanged in current		static
	
	public static final String MOCK_XML_DATA_HISTORIC = "test/ssk/ssk149/SSK149_Positions_Historic.xml";
	public static final String MOCK_XML_DATA_CURRENT = "test/ssk/ssk149/SSK149_Positions_Current.xml";
	public static final String MOCK_XML_DATA_RESULT_DELTA = "test/ssk/ssk149/SSK149_Positions_DiffResult_DeltaFile.xml";
	public static final String MOCK_XML_DATA_RESULT_FULL = "test/ssk/ssk149/SSK149_Positions_DiffResult_FullFile.xml";

	public static final String MOCK_XML_DATA_NESTED_MULTI_HISTORIC = "test/ssk/ssk149/SSK149_NestedMultiValue_Historic.xml";
	public static final String MOCK_XML_DATA_NESTED_MULTI_CURRENT = "test/ssk/ssk149/SSK149_NestedMultiValue_Current.xml";
	public static final String MOCK_XML_RESULT_NESTED_MULTI_DELTA = "test/ssk/ssk149/SSK149_NestedMultiValue_DiffResult_DeltaFile.xml";
	public static final String MOCK_XML_RESULT_NESTED_MULTI_FULL = "test/ssk/ssk149/SSK149_NestedMultiValue_DiffResult_FullFile.xml";

	@Override
	protected void setUp() throws Exception {
		super.setUp();

		ctx.setProperty(PROP_PARAMETER_IN_LIST_HISTORIC, buildHistoricList());
		ctx.setProperty(PROP_PARAMETER_IN_LIST_CURRENT, buildCurrentList());
		
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, "primary");
		ctx.setProperty(PROP_PARAMETER_IN_ABORT_ON_ERROR, true);
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="ReportDiff")
	public void testDeltaFileMessageSourceReturnMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, true);

		setMessagePart(0, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testDeltaFileMessageSourceReturnVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, true);

		setMessagePart(0, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testDeltaFileVariableSourceReturnMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, true);
		
		setVariable(VAR_DATA_SOURCE_1, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testDeltaFileVariableSourceReturnVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, true);
		
		setVariable(VAR_DATA_SOURCE_1, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testFullFileMessageSourceReturnMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, false);

		setMessagePart(0, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testFullFileMessageSourceReturnVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, "message");
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, false);

		setMessagePart(0, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testFullFileVariableSourceReturnMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, "message");
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, false);
		
		setVariable(VAR_DATA_SOURCE_1, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testFullFileVariableSourceReturnVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, false);
		
		setVariable(VAR_DATA_SOURCE_1, MOCK_XML_DATA_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_HISTORIC, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="ReportDiff")
	public void testFullFileNestedMultiValue() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_HISTORIC, VAR_DATA_SOURCE_2);
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_CURRENT, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_DATA_SOURCE_1);
		ctx.setProperty(PROP_PARAMETER_IN_DELTA_ONLY, false);
		
		setVariable(VAR_DATA_SOURCE_1, MOCK_XML_DATA_NESTED_MULTI_CURRENT, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_DATA_SOURCE_2, MOCK_XML_DATA_NESTED_MULTI_HISTORIC, CONTENT_TYPE_TEXT_XML);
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

	}
	
	@AssertAfter(id="ExecuteReportCompare_149")
	public void verifyDiffResult() throws Exception {
		if (getName().contains("DeltaFile") && getName().contains("ReturnMessage")) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_XML_DATA_RESULT_DELTA),
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_RESULT_DELTA, CONTENT_TYPE_TEXT_XML));
		} else if (getName().contains("DeltaFile") && getName().contains("ReturnVariable")) {
			assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_DATA_SOURCE_1, MOCK_XML_DATA_RESULT_DELTA),
					compareAgainstVariable(VAR_DATA_SOURCE_1, CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_RESULT_DELTA, CONTENT_TYPE_TEXT_XML));
		} else if (getName().contains("FullFile") && getName().contains("ReturnMessage")) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_XML_DATA_RESULT_FULL),
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_RESULT_FULL, CONTENT_TYPE_TEXT_XML));
		} else if (getName().contains("FullFile") && getName().contains("ReturnVariable")) {
			assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_DATA_SOURCE_1, MOCK_XML_DATA_RESULT_FULL),
					compareAgainstVariable(VAR_DATA_SOURCE_1, CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_RESULT_FULL, CONTENT_TYPE_TEXT_XML));
		} else if (getName().contains("FullFile") && getName().contains("NestedMultiValue")) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_XML_RESULT_NESTED_MULTI_FULL),
					compareAgainstVariable(VAR_DATA_SOURCE_1, CONTENT_TYPE_TEXT_XML, MOCK_XML_RESULT_NESTED_MULTI_FULL, CONTENT_TYPE_TEXT_XML));
		} else if (getName().contains("DeltaFile") && getName().contains("NestedMultiValue")) {
			assertTrue(String.format(MESSAGE_VARIABLE_UNEXPECTED_VALUE, VAR_DATA_SOURCE_1, MOCK_XML_RESULT_NESTED_MULTI_DELTA),
					compareAgainstVariable(VAR_DATA_SOURCE_1, CONTENT_TYPE_TEXT_XML, MOCK_XML_DATA_RESULT_DELTA, CONTENT_TYPE_TEXT_XML));
		}
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	private Set<String> buildHistoricList() throws Exception {
		Set<String> returnValue = new HashSet<String>();

		returnValue.add(VALUE_POSITION_ID_2);
		returnValue.add(VALUE_POSITION_ID_3);
		returnValue.add(VALUE_POSITION_ID_4);
		
		return returnValue;
	}

	private Set<String> buildCurrentList() throws Exception {
		Set<String> returnValue = new HashSet<String>();

		returnValue.add(VALUE_POSITION_ID_2);
		returnValue.add(VALUE_POSITION_ID_1);
		returnValue.add(VALUE_POSITION_ID_4);
		
		return returnValue;
	}
}
