package com.workday.custom.aunit.int343b.utilities.ssk107;

import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.AssertBefore;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int343b.utilities.UtilitiesTestCase;

@AssemblyTest(project="INT343b_Update_PO_Fields_from_PR_Boomerang")
public class SSKComponent107AccumulatorMapTestCase extends UtilitiesTestCase {

	public static final String VAR_GLOBAL_RAAS_RESULTS = "globalRaaSResults";
	public static final String VAR_GLOBAL_INPUT_DATA = "globalInputData";
	public static final String VAR_GLOBAL_DATA = "globalData";
	public static final String VAR_GLOBAL_MESSAGE = "globalMessage";
	
	public static final String VAR_LOCAL_PRE_TRANSFORM = "localPreTransformData107";

	public static final String PROP_PARAMETER_IN_XSLT_PATH = "inPathToXsltFile";
	public static final String PROP_PARAMETER_IN_DATA_SOURCE_LOCATIONS = "inDataSourceLocationList";
	public static final String PROP_PARAMETER_IN_ABORT_ERROR = "inIsAbortOnError";
	
	public static final String PROP_LOCAL_CACHE_MESSAGE = "localCacheMessage";

	public static final String MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_ENRICHMENT_DATA = "test/ssk/ssk107/SSK107_XML_AccumulatorMap_EnrichmentData.xml";
	public static final String MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_PAYLOAD_DATA = "test/ssk/ssk107/SSK107_XML_AccumulatorMap_PayloadData.xml";
	public static final String MOCK_XSLT_SSK107_STREAM_WITH_ENRICHMENT_ACCUMULATOR_MAP = "test/ssk/ssk107/SSK107_StreamWithEnrichment_AccumulatorMap.xsl";
	public static final String MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_CONCATENATED_DATA = "test/ssk/ssk107/SSK107_XML_AccumulatorMap_ConcatenatedData.xml";
	public static final String MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT = "test/ssk/ssk107/SSK107_XML_AccumulatorMap_Transform_Results.xml";

	public static final String MOCK_XSLT_SSK107_STREAM_WITH_ENRICHMENT_ACCUMULATOR_MAP_GAPS = "test/ssk/ssk107/SSK107_StreamWithEnrichment_AccumulatorMapWithGaps.xsl";
	public static final String MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_ENRICHMENT_DATA_GAPS = "test/ssk/ssk107/SSK107_XML_AccumulatorMap_EnrichmentDataWithGaps.xml";
	public static final String MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_CONCATENATED_DATA_GAPS = "test/ssk/ssk107/SSK107_XML_AccumulatorMap_ConcatenatedDataWithGaps.xml";
	public static final String MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT_GAPS = "test/ssk/ssk107/SSK107_XML_AccumulatorMap_Transform_Results_WithGaps.xml";

	@Override
	protected void setUp() throws Exception {
		super.setUp();
		setupPrimaryLogInitialization();
		setupGlobalInitialization();
		
		ctx.setProperty(PROP_PARAMETER_IN_ABORT_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_XSLT_PATH, loadXsltToVariable(TEMPORARY_IN_MEMORY_XSLT, getName().contains("Gaps") ? MOCK_XSLT_SSK107_STREAM_WITH_ENRICHMENT_ACCUMULATOR_MAP_GAPS : MOCK_XSLT_SSK107_STREAM_WITH_ENRICHMENT_ACCUMULATOR_MAP));		
	}
	
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="StreamDataMerge")
	public void testDataInMessageMapInVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_LOCATIONS, VAR_GLOBAL_RAAS_RESULTS + "," + VALUE_PARAMETER_TARGET_TYPE_MESSAGE);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VALUE_PARAMETER_TARGET_TYPE_MESSAGE);
		
		setMessagePart(0, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_PAYLOAD_DATA, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_GLOBAL_RAAS_RESULTS, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_ENRICHMENT_DATA, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="StreamDataMerge")
	public void testDataInVariableMapInVariable() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_LOCATIONS, VAR_GLOBAL_RAAS_RESULTS + "," + VAR_GLOBAL_INPUT_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_GLOBAL_DATA);
		
		setVariable(VAR_GLOBAL_INPUT_DATA, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_PAYLOAD_DATA, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_GLOBAL_RAAS_RESULTS, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_ENRICHMENT_DATA, CONTENT_TYPE_TEXT_XML);
	}

	@UnitTest(startComponent="StreamDataMerge")
	public void testDataInVariableMapInMessage() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_LOCATIONS, VALUE_PARAMETER_TARGET_TYPE_MESSAGE + "," + VAR_GLOBAL_INPUT_DATA);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_GLOBAL_DATA);
		
		setVariable(VAR_GLOBAL_INPUT_DATA, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_PAYLOAD_DATA, CONTENT_TYPE_TEXT_XML);
		setMessagePart(0, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_ENRICHMENT_DATA, CONTENT_TYPE_TEXT_XML);

	}

	@UnitTest(startComponent="StreamDataMerge")
	public void testDataInVariableMapInVariableMessageNameConflict() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_LOCATIONS, VAR_GLOBAL_RAAS_RESULTS + "," + VAR_GLOBAL_MESSAGE);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VAR_GLOBAL_DATA);
		
		setVariable(VAR_GLOBAL_MESSAGE, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_PAYLOAD_DATA, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_GLOBAL_RAAS_RESULTS, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_ENRICHMENT_DATA, CONTENT_TYPE_TEXT_XML);
	}
	
	@UnitTest(startComponent="StreamDataMerge")
	public void testDataInMessageMapInVariableEnrichmentGaps() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_SOURCE_LOCATIONS, VAR_GLOBAL_RAAS_RESULTS + "," + VALUE_PARAMETER_TARGET_TYPE_MESSAGE);
		ctx.setProperty(PROP_PARAMETER_IN_RETURN_RESULTS, VALUE_PARAMETER_TARGET_TYPE_MESSAGE);
		
		setMessagePart(0, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_PAYLOAD_DATA, CONTENT_TYPE_TEXT_XML);
		setVariable(VAR_GLOBAL_RAAS_RESULTS, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_ENRICHMENT_DATA_GAPS, CONTENT_TYPE_TEXT_XML);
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
		if (String.valueOf(ctx.getProperty(PROP_PARAMETER_IN_RETURN_RESULTS)).equalsIgnoreCase(VALUE_PARAMETER_TARGET_TYPE_MESSAGE)) {
			if (getName().contains("Gaps")) {
				assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT_GAPS), 
						compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT_GAPS, CONTENT_TYPE_TEXT_XML));
			} else {
				assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT), 
						compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT, CONTENT_TYPE_TEXT_XML));
			}
		} else {
			assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_VARIABLE, VAR_GLOBAL_DATA), 
					compareAgainstVariable(VAR_GLOBAL_DATA, CONTENT_TYPE_TEXT_XML, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT, CONTENT_TYPE_TEXT_XML));
		}
	}

	@Override
	protected void unhandledExceptionVerification(Throwable t) throws Exception {
		if (!testsExpectingHandledExceptions.contains(getName())) {
			super.unhandledExceptionVerification(t);
		}
	}

	@AssertBefore(id="Transform_107")
	public void verifyAggregateData() throws Exception {
		if (getName().contains("Gaps")) {
			assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_VARIABLE, VAR_LOCAL_PRE_TRANSFORM), 
					compareAgainstVariable(VAR_LOCAL_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_CONCATENATED_DATA_GAPS, CONTENT_TYPE_TEXT_XML));
		} else {
			assertTrue(String.format(MESSAGE_UNEXPECTED_VALUE_VARIABLE, VAR_LOCAL_PRE_TRANSFORM), 
					compareAgainstVariable(VAR_LOCAL_PRE_TRANSFORM, CONTENT_TYPE_TEXT_XML, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_CONCATENATED_DATA, CONTENT_TYPE_TEXT_XML));
		}
	}

//	@AssertAfter(id="Transform_107", step="ExecuteTransform")
	public void verifyTransform() throws Exception {
		if (getName().contains("Gaps")) {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT_GAPS), 
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT_GAPS, CONTENT_TYPE_TEXT_XML));
		} else {
			assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT), 
					compareAgainstMessageRoot(CONTENT_TYPE_TEXT_XML, MOCK_MESSAGE_SSK107_ACCUMULATOR_MAP_TRANSFORM_RESULT, CONTENT_TYPE_TEXT_XML));
		}
	}
	
	@AssertAfter(id="PrepareDataSources_107")
	public void verifyPropertiesForAggregationControl() throws Exception {
		if ("testDataInVariableMapInVariableMessageNameConflict".equalsIgnoreCase(getName())) {
			assertFalse(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_LOCAL_CACHE_MESSAGE), (boolean)ctx.getProperty(PROP_LOCAL_CACHE_MESSAGE));
		}
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
}
