package com.workday.custom.aunit.int343b.utilities.ssk118;

import java.util.List;

import javax.xml.stream.XMLStreamWriter;

import com.capeclear.capeconnect.attachments.io.FileBackedManagedData;
import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.workday.aunit.actions.Action;
import com.workday.aunit.actions.StandardAction;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AtComponent;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int343b.utilities.UtilitiesTestCase;
import com.workday.custom.int343b.DateUtils;
import com.workday.custom.int343b.SSKUtils;

@AssemblyTest(project="INT343b_Update_PO_Fields_from_PR_Boomerang")
public class SSKComponent118HighVolumeSimpleSchemaTestCase extends UtilitiesTestCase {
	private Logger log = LogControl.getLogger(getClass());

	private long startTimestamp;
	private long stopTimestamp;
	
	private int totalRows = 1000;
	private String importName = "Import_Reported_Time_Blocks_Request";

	public static final String PROP_PARAMETER_IN_PROCESS_WID = "inProcessWID";
	public static final String PROP_LOCAL_NODE_NAME = "localRootNodeName118";
	public static final String PROP_PARAMETER_IN_LOG_SUCCESS = "inIsLogSuccessfulRecords";
	public static final String PROP_LOCAL_XSLT_USES_FLEXLOG = "localIsXsltUsesFlexLog118";
	public static final String PROP_LOCAL_FLEXLOG_TARGET = "localFlexLogTarget118";
	public static final String PROP_LOCAL_CUSTOM_FX_PATH = "localFlexLogCustomFunctionPath118";
	public static final String PROP_LOCAL_XSLT_PATH = "localXsltFilePath118";

	public static final String PROP_LOCAL_SSK118_XSLT_MESSAGES = "localXsltMessages118";
	
	public static final String VALUE_CUSTOM_FX_FILE = "test/ssk/ssk118/SSK118_FlexLog_customLogFunction.xsl";
	public static final String VALUE_DATA_PREFIX = "test/ssk/ssk118/SSK118_localPreTransformData118_";
	public static final String VALUE_XSLT_PATH = "xslt/ssk118/REQUEST.xsl";
	
	public static final String VAR_SOURCE = "localPreTransformData118";

	private static final String SEPARATOR = "<ssk:fl>";

	public static final String FLEXLOG_CONFIGURATION = "test/ssk/ssk118/SSK118_FlexLogForTests.xml";
	public static final String FLEXLOG_CUSTOM_LOG_FX = "test/ssk/ssk118/SSK118_FlexLog_customLogFunction.xsl";

	private String request = "";
	private String[] expectedMessages;

	@Override
	protected String getFlexLogConfigurationFile() {
		return FLEXLOG_CONFIGURATION;
	}
	
	@Override
	protected void setUp() throws Exception {
		super.setUp();
		
		expectedMessages = new String[totalRows];

		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_WID, VALUE_WID_1);

		if (getName().contains("CloudLog")) {
			ctx.setProperty(PROP_LOCAL_FLEXLOG_TARGET, "notUsed");
		} else {
			ctx.setProperty(PROP_LOCAL_FLEXLOG_TARGET, "Import_Reported_Time_Blocks_Request");
		}
		ctx.setProperty(PROP_LOCAL_CUSTOM_FX_PATH, SSKUtils.getContextualURL(ctx, VALUE_CUSTOM_FX_FILE).replace("WSAR-INF/", ""));
	}

	private void configureTest(String nameOverride) throws Exception {
		request = (nameOverride == null) ? getName().substring(4) : nameOverride;
		
		ctx.setProperty(PROP_LOCAL_NODE_NAME, request);
		ctx.setProperty(PROP_LOCAL_XSLT_PATH, VALUE_XSLT_PATH.replace("REQUEST", request));
	}
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testCloudLogSuccess() throws Exception {
		configureTest("Import_Reported_Time_Blocks_Request");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, true);
		ctx.setProperty(PROP_LOCAL_XSLT_USES_FLEXLOG, false);
		
		FileBackedManagedData fbmd = SSKUtils.createUnreferencedTypedData(ctx, CONTENT_TYPE_TEXT_XML);
		XMLStreamWriter out = SSKUtils.getXmlStreamWriter(fbmd);

		DataGenerator generator = new DataGenerator();
		generator.generateSimpleSchemaData(out, totalRows, importName);
		
		SSKUtils.storeUnreferencedTypedDataToVariable(ctx, fbmd, VAR_SOURCE, CONTENT_TYPE_TEXT_XML);
		
		for (int x = 0; x < totalRows; x++) {
			String i = String.valueOf(x + 1);
			String data = "&lt;wd:Reported_Time_Block_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt;&lt;wd:Worker_Reference&gt;&lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;EE_"+ i +"&lt;/wd:ID&gt;&lt;/wd:Worker_Reference&gt;&lt;wd:ID&gt;RTB_"+ i +"&lt;/wd:ID&gt;&lt;wd:Time_Entry_Code_Reference&gt;&lt;wd:ID wd:type=&quot;Time_Code_Reference_ID&quot;&gt;TCR_"+ i +"&lt;/wd:ID&gt;&lt;/wd:Time_Entry_Code_Reference&gt;&lt;wd:Date&gt;2023-04-07&lt;/wd:Date&gt;&lt;wd:Quantity&gt;"+ i +"&lt;/wd:Quantity&gt;&lt;wd:Position_Reference&gt;&lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_"+ i +"&lt;/wd:ID&gt;&lt;/wd:Position_Reference&gt;&lt;/wd:Reported_Time_Block_Data&gt;";

			expectedMessages[x] = composeExpectedCloudLogMessage(i, "error", "Error - " + importName + " for Employee_ID = EE_" + i + " Time_Code_Reference_ID = TCR_" + i + " Quantity = "+ i, "Error Message Number " + i, VALUE_WID_1, "11802", "Call_CloudLogXSLTMessages_Dynamic_118", data);
		}
		
		startTimestamp = DateUtils.now().getTime();
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testCloudLogErrorOnly() throws Exception {
		configureTest("Import_Reported_Time_Blocks_Request");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, false);
		ctx.setProperty(PROP_LOCAL_XSLT_USES_FLEXLOG, false);
		
		FileBackedManagedData fbmd = SSKUtils.createUnreferencedTypedData(ctx, CONTENT_TYPE_TEXT_XML);
		XMLStreamWriter out = SSKUtils.getXmlStreamWriter(fbmd);

		DataGenerator generator = new DataGenerator();
		generator.generateSimpleSchemaData(out, totalRows, importName);
		
		SSKUtils.storeUnreferencedTypedDataToVariable(ctx, fbmd, VAR_SOURCE, CONTENT_TYPE_TEXT_XML);
		
		for (int x = 0; x < totalRows; x++) {
			String i = String.valueOf(x + 1);
			String data = "&lt;wd:Reported_Time_Block_Data xmlns:wd=&quot;urn:com.workday/bsvc&quot;&gt;&lt;wd:Worker_Reference&gt;&lt;wd:ID wd:type=&quot;Employee_ID&quot;&gt;EE_"+ i +"&lt;/wd:ID&gt;&lt;/wd:Worker_Reference&gt;&lt;wd:ID&gt;RTB_"+ i +"&lt;/wd:ID&gt;&lt;wd:Time_Entry_Code_Reference&gt;&lt;wd:ID wd:type=&quot;Time_Code_Reference_ID&quot;&gt;TCR_"+ i +"&lt;/wd:ID&gt;&lt;/wd:Time_Entry_Code_Reference&gt;&lt;wd:Date&gt;2023-04-07&lt;/wd:Date&gt;&lt;wd:Quantity&gt;"+ i +"&lt;/wd:Quantity&gt;&lt;wd:Position_Reference&gt;&lt;wd:ID wd:type=&quot;Position_ID&quot;&gt;POS_"+ i +"&lt;/wd:ID&gt;&lt;/wd:Position_Reference&gt;&lt;/wd:Reported_Time_Block_Data&gt;";

			expectedMessages[x] = composeExpectedCloudLogMessage(i, "error", "Error - " + importName + " for Employee_ID = EE_" + i + " Time_Code_Reference_ID = TCR_" + i + " Quantity = "+ i, "Error Message Number " + i, VALUE_WID_1, "11802", "Call_CloudLogXSLTMessages_Dynamic_118", data);
		}

		startTimestamp = DateUtils.now().getTime();
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testFlexLogSuccess() throws Exception {
		configureTest("Import_Reported_Time_Blocks_Request");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, true);
		ctx.setProperty(PROP_LOCAL_XSLT_USES_FLEXLOG, true);
		
		FileBackedManagedData fbmd = SSKUtils.createUnreferencedTypedData(ctx, CONTENT_TYPE_TEXT_XML);
		XMLStreamWriter out = SSKUtils.getXmlStreamWriter(fbmd);

		DataGenerator generator = new DataGenerator();
		generator.generateSimpleSchemaData(out, totalRows, importName);
		
		SSKUtils.storeUnreferencedTypedDataToVariable(ctx, fbmd, VAR_SOURCE, CONTENT_TYPE_TEXT_XML);
		
		for (int x = 0; x < totalRows; x++) {
			String i = String.valueOf(x + 1);

			expectedMessages[x] = composeExpectedFlexLogMessage(i, "error", "Error Message Number " + i, "RTB_" + i, "EE_" + i, "POS_" + i, "TCR_" + i, "2023-04-07", String.valueOf(i));
		}

		startTimestamp = DateUtils.now().getTime();
	}

	@UnitTest(startComponent="PrepareDetailedMessages_118")
	public void testFlexLogErrorOnly() throws Exception {
		configureTest("Import_Reported_Time_Blocks_Request");
		ctx.setProperty(PROP_PARAMETER_IN_LOG_SUCCESS, false);
		ctx.setProperty(PROP_LOCAL_XSLT_USES_FLEXLOG, true);
		
		FileBackedManagedData fbmd = SSKUtils.createUnreferencedTypedData(ctx, CONTENT_TYPE_TEXT_XML);
		XMLStreamWriter out = SSKUtils.getXmlStreamWriter(fbmd);

		DataGenerator generator = new DataGenerator();
		generator.generateSimpleSchemaData(out, totalRows, importName);
		
		SSKUtils.storeUnreferencedTypedDataToVariable(ctx, fbmd, VAR_SOURCE, CONTENT_TYPE_TEXT_XML);
		
		for (int x = 0; x < totalRows; x++) {
			String i = String.valueOf(x + 1);

			expectedMessages[x] = composeExpectedFlexLogMessage(i, "error", "Error Message Number " + i, "RTB_" + i, "EE_" + i, "POS_" + i, "TCR_" + i, "2023-04-07", String.valueOf(i));
		}

		startTimestamp = DateUtils.now().getTime();
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Validations
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@SuppressWarnings("rawtypes")
	@Override
	protected void extendedExitStateVerification(Throwable t) throws Exception {
		log.info(getName() + " executed in " + (stopTimestamp - startTimestamp) + " ms.");

		Object oList = ctx.getProperty(PROP_LOCAL_SSK118_XSLT_MESSAGES);
		assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_LOCAL_SSK118_XSLT_MESSAGES), oList);

		List xsltMessages = (List)oList;
		assertEquals(
				String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_LOCAL_SSK118_XSLT_MESSAGES), 
				totalRows, 
				xsltMessages.size());

		if (getName().contains("CloudLog")) {
			for (int x = 0; x < totalRows; x++) {
				String expected = expectedMessages[x];
				String actual = xsltMessages.get(x).toString();
				
				assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_ANY, "Message " + String.valueOf(x)), expected.contentEquals(actual));
			}
		} else {
			for (int x = 0; x < totalRows; x++) {
				String expected = expectedMessages[x];
				String actual = xsltMessages.get(x).toString();
				
				assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_ANY, "Message " + String.valueOf(x)), actual.endsWith(expected));
			}
		}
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
		stopTimestamp = DateUtils.now().getTime();
		
		return new StandardAction(Action.Type.terminate);
	}
	
	private String composeExpectedCloudLogMessage(String number, String level, String summary, String detail, String refID, String code, String localIn, String data) {
		return "<lm><l>"+ level +"</l><m>"+ summary +"</m><d>"+ detail +"</d><r>"+ refID +"</r><n>"+ String.valueOf(number) +"</n><t>"+ localIn +"</t><c>"+ code +"</c><a>"+ ((data == "") ? "" : "The original import request data was: " + data) +"</a></lm>";
	}
	
	private String composeExpectedFlexLogMessage(String number, String level, String summary, String blockId, String employeeId, String positionId, String timeEntryId, String date, String amount) {
		return SEPARATOR + level + SEPARATOR + summary + SEPARATOR + String.valueOf(number) + SEPARATOR + blockId + SEPARATOR + employeeId + SEPARATOR + positionId + SEPARATOR + timeEntryId + SEPARATOR + date + SEPARATOR + amount;
	}
}
