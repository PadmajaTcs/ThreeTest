package com.workday.custom.aunit.myInt.utilities.ssk117;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

import com.capeclear.capeconnect.attachments.io.FileBackedManagedData;
import com.capeclear.logger.LogControl;
import com.capeclear.logger.Logger;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.impl.cc.MediationTube;
import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.myInt.utilities.UtilitiesTestCase;
import com.workday.custom.myInt.ssk117.writers.XmlTransformer;
import com.workday.utils.collections.ConcurrentHashSet;

@AssemblyTest(project="INT_SSK_ReportDiff_Example", displayLabel="Test runner for Text block splitter")
public class SSKComponent117TestCase extends UtilitiesTestCase {
	private Logger log = LogControl.getLogger(getClass());

	public static final String VAR_DATA_LOCATION = "someVariableName";
	
	public static final String PROP_PARAMETER_IN_DATA_LOCATION = "inDataLocation";
	public static final String PROP_PARAMETER_IN_BLOCK_SIZE = "inBlockSize";
	public static final String PROP_PARAMETER_IN_GROUPBY_COLUMN = "inGroupByColumnName";
	public static final String PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER = "inIsFirstLineHeader";
	public static final String PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR = "inCsvFieldSeparator";
	public static final String PROP_PARAMETER_IN_FIXED_WIDTH_POSITIONS = "inFixedWidthPositions";
	public static final String PROP_PARAMETER_IN_TRANSFORMER = "inTransformer";
	public static final String PROP_PARAMETER_IN_PROCESS_ENDPOINT = "inProcessEndpoint";
	public static final String PROP_PARAMETER_IN_AGGREGATION_ENDPOINT = "inAggregationEndpoint";
	public static final String PROP_PARAMETER_IN_THREAD_COUNT = "inParallelThreadCount";
	public static final String PROP_PARAMETER_IN_THREAD_TIMEOUT = "inParallelThreadTimeout";
	public static final String PROP_PARAMETER_IN_SPLITTER_TIMEOUT = "inParallelSplitterTimeout";	
	public static final String PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR = "inIsNoBlockSplitAnError";
	public static final String PROP_PARAMETER_IN_THREAD_BLOCK_COUNT = "inThreadPropertyBlockCount";
	public static final String PROP_PARAMETER_IN_THREAD_BLOCK_LINE_COUNT = "inThreadPropertyBlockLineCount";
	public static final String PROP_PARAMETER_IN_THREAD_GROUP_KEY_VALUE = "inThreadPropertyGroupKeyValue";

	public static final String VALUE_PROPERTY_NAME_BLOCK_COUNT = "c2pBlockCount117";
	public static final String VALUE_PROPERTY_NAME_LINE_COUNT = "c2pBlockLineCount117";
	public static final String VALUE_PROPERTY_NAME_GROUP_KEY = "c2pGroupKeyValue117";

	public static final String MOCK_SSK117_PROCESS_ENDPOINT = "vm://INT_Studio_StarterKit/WorkerEndpoint_117";
	public static final String MOCK_SSK117_AGGREGATION_ENDPOINT = "vm://INT_Studio_StarterKit/AggregatorEndpoint_117";

	int	blockSize;
	String processEndpoint;
	AtomicInteger threadSpawnCounter;
	ConcurrentHashSet<Integer> blockCounts = new ConcurrentHashSet<Integer>();
	
	public static final String MOCK_SSK117_CSV_COMPLEX_NO_HEADER = "test/ssk/ssk117/ComplexNoHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_1 = "test/ssk/ssk117/Results_ComplexNoHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_2 = "test/ssk/ssk117/Results_ComplexNoHeader_2.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_3 = "test/ssk/ssk117/Results_ComplexNoHeader_3.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_4 = "test/ssk/ssk117/Results_ComplexNoHeader_4.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_5 = "test/ssk/ssk117/Results_ComplexNoHeader_5.xml";

	public static final String MOCK_SSK117_CSV_COMPLEX_WITH_HEADER = "test/ssk/ssk117/ComplexWithHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_1 = "test/ssk/ssk117/Results_ComplexWithHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_2 = "test/ssk/ssk117/Results_ComplexWithHeader_2.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_3 = "test/ssk/ssk117/Results_ComplexWithHeader_3.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_4 = "test/ssk/ssk117/Results_ComplexWithHeader_4.xml";
	public static final String RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_5 = "test/ssk/ssk117/Results_ComplexWithHeader_5.xml";
	
	public static final String MOCK_SSK117_CSV_EMPTY_NO_HEADER = "test/ssk/ssk117/EmptyNoHeader.csv";
	
	public static final String MOCK_SSK117_CSV_EMPTY_WITH_HEADER = "test/ssk/ssk117/EmptyWithHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_EMPTY = "test/ssk/ssk117/Results_Empty.xml";

	public static final String MOCK_SSK117_CSV_JOURNALS_NO_HEADER = "test/ssk/ssk117/JournalsNoHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_1 = "test/ssk/ssk117/Results_Journal_NoHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_2 = "test/ssk/ssk117/Results_Journal_NoHeader_2.xml";
	public static final String RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_3 = "test/ssk/ssk117/Results_Journal_NoHeader_3.xml";
	public static final String RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_4 = "test/ssk/ssk117/Results_Journal_NoHeader_4.xml";

	public static final String MOCK_SSK117_CSV_JOURNALS_WITH_HEADER = "test/ssk/ssk117/JournalsWithHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_1 = "test/ssk/ssk117/Results_Journal_WithHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_2 = "test/ssk/ssk117/Results_Journal_WithHeader_2.xml";
	public static final String RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_3 = "test/ssk/ssk117/Results_Journal_WithHeader_3.xml";
	public static final String RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_4 = "test/ssk/ssk117/Results_Journal_WithHeader_4.xml";

	public static final String MOCK_SSK117_CSV_MALFORMED_NO_HEADER = "test/ssk/ssk117/MalformedNoHeader.csv";

	public static final String RESPONSE_SSK117_XML_MALFORMED_NO_HEADER_1 = "test/ssk/ssk117/Results_MalformedNoHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_MALFORMED_NO_HEADER_2 = "test/ssk/ssk117/Results_MalformedNoHeader_2.xml";

	public static final String MOCK_SSK117_CSV_MALFORMED_WITH_HEADER = "test/ssk/ssk117/MalformedWithHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_ALL = "test/ssk/ssk117/Results_Malformed_WithHeader_0.xml";
	public static final String RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_1 = "test/ssk/ssk117/Results_Malformed_WithHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_2 = "test/ssk/ssk117/Results_Malformed_WithHeader_2.xml";
	public static final String RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_3 = "test/ssk/ssk117/Results_Malformed_WithHeader_3.xml";
	public static final String RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_4 = "test/ssk/ssk117/Results_Malformed_WithHeader_4.xml";
	public static final String RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_5 = "test/ssk/ssk117/Results_Malformed_WithHeader_5.xml";
	public static final String RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_6 = "test/ssk/ssk117/Results_Malformed_WithHeader_6.xml";
	
	public static final String MOCK_SSK117_CSV_ONE_ROW_NO_HEADER = "test/ssk/ssk117/OneRowNoHeader.csv";

	public static final String RESPONSE_SSK117_XML_ONE_ROW_NO_HEADER = "test/ssk/ssk117/Results_OneRow_NoHeader_1.xml";
	
	public static final String MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER = "test/ssk/ssk117/OneRowWithHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_ONE_ROW_WITH_HEADER = "test/ssk/ssk117/Results_OneRow_WithHeader_1.xml";

	public static final String MOCK_SSK117_CSV_SIMPLE_NO_HEADER = "test/ssk/ssk117/SimpleNoHeader.csv";

	public static final String RESPONSE_SSK117_XML_SIMPLE_NO_HEADER_1 = "test/ssk/ssk117/Results_SimpleNoHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_SIMPLE_NO_HEADER_2 = "test/ssk/ssk117/Results_SimpleNoHeader_2.xml";
	public static final String RESPONSE_SSK117_XML_SIMPLE_NO_HEADER_3 = "test/ssk/ssk117/Results_SimpleNoHeader_3.xml";

	public static final String MOCK_SSK117_CSV_SIMPLE_NO_EOL_EOF = "test/ssk/ssk117/SimpleNoEOLAtEOF.csv";
	
	public static final String RESPONSE_SSK117_XML_SIMPLE_EOL_EOF_1 = "test/ssk/ssk117/Results_SimpleNoEOLAtEOF_1.xml";
	public static final String RESPONSE_SSK117_XML_SIMPLE_EOL_EOF_2 = "test/ssk/ssk117/Results_SimpleNoEOLAtEOF_2.xml";
	public static final String RESPONSE_SSK117_XML_SIMPLE_EOL_EOF_3 = "test/ssk/ssk117/Results_SimpleNoEOLAtEOF_3.xml";
	
	public static final String MOCK_SSK117_CSV_SIMPLE_WITH_HEADER = "test/ssk/ssk117/SimpleWithHeader.csv";
	
	public static final String RESPONSE_SSK117_XML_SIMPLE_WITH_HEADER_1 = "test/ssk/ssk117/Results_SimpleWithHeader_1.xml";
	public static final String RESPONSE_SSK117_XML_SIMPLE_WITH_HEADER_2 = "test/ssk/ssk117/Results_SimpleWithHeader_2.xml";
	public static final String RESPONSE_SSK117_XML_SIMPLE_WITH_HEADER_3 = "test/ssk/ssk117/Results_SimpleWithHeader_3.xml";

	private Map<Integer, String> mapBlockToExpectedResult;

	@Override
	protected void setUp() throws Exception {
		super.setUp();
		
		super.setupGlobalInitialization();
		mockTracker.addComponentTracking("InitializeAndFinalize_XSLT_112");

		ctx.setProperty(PROP_PARAMETER_IN_ABORT_ON_ERROR, true);

		processEndpoint = null;

		//this is set just to satisfy the dependencies of using 108.  108 was chosen to make things simple for the test.
		ctx.setProperty("inProgressPercentage", "10");
		threadSpawnCounter = new AtomicInteger(0);
		blockCounts.clear();
		
		mapBlockToExpectedResult = new HashMap<Integer, String>();
	}
	
	private void initializeComplexNoHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_2);
		mapBlockToExpectedResult.put(3, RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_3);
		mapBlockToExpectedResult.put(4, RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_4);
		mapBlockToExpectedResult.put(5, RESPONSE_SSK117_XML_COMPLEX_NO_HEADER_5);
	}
	
	private void initializeComplexWithHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_2);
		mapBlockToExpectedResult.put(3, RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_3);
		mapBlockToExpectedResult.put(4, RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_4);
		mapBlockToExpectedResult.put(5, RESPONSE_SSK117_XML_COMPLEX_WITH_HEADER_5);
	}
	
	private void initializeJournalsNoHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_2);
		mapBlockToExpectedResult.put(3, RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_3);
		mapBlockToExpectedResult.put(4, RESPONSE_SSK117_XML_JOURNALS_NO_HEADER_4);
	}
	
	private void initializeJournalsWithHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_2);
		mapBlockToExpectedResult.put(3, RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_3);
		mapBlockToExpectedResult.put(4, RESPONSE_SSK117_XML_JOURNALS_WITH_HEADER_4);
	}
	
	private void initializeMalformedNoHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_MALFORMED_NO_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_MALFORMED_NO_HEADER_2);
	}
	
	private void initializeOneRowNoHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_ONE_ROW_NO_HEADER);
	}
	
	private void initializeOneRowWithHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_ONE_ROW_WITH_HEADER);
	}
	
	private void initializeSimpleNoHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_SIMPLE_NO_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_SIMPLE_NO_HEADER_2);
		mapBlockToExpectedResult.put(3, RESPONSE_SSK117_XML_SIMPLE_NO_HEADER_3);
	}
	
	private void initializeSimpleWithHeaderResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_SIMPLE_WITH_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_SIMPLE_WITH_HEADER_2);
		mapBlockToExpectedResult.put(3, RESPONSE_SSK117_XML_SIMPLE_WITH_HEADER_3);
	}
	
	private void initializeMalformedWithHeaderByKeyResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_1);
		mapBlockToExpectedResult.put(2, RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_2);
		mapBlockToExpectedResult.put(3, RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_3);
		mapBlockToExpectedResult.put(4, RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_4);
		mapBlockToExpectedResult.put(5, RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_5);
		mapBlockToExpectedResult.put(6, RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_6);
	}
	
	private void initializeMalformedWithHeaderByCountResultMap() {
		mapBlockToExpectedResult.put(1, RESPONSE_SSK117_XML_MALFORMED_WITH_HEADER_ALL);
	}
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col8");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col8");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col8");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col8");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexNoHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_NO_HEADER, CONTENT_TYPE_TEXT_CSV);

		initializeComplexNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvComplexWithHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_COMPLEX_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeComplexWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyNoHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvEmptyWithHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsNoHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvJournalsWithHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_JOURNALS_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeJournalsWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageCountPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageCountSecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableCountPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableCountSecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedNoHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "MF1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "MF1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "MF1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "MF1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageCountPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageCountSecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByKeyResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableCountPrimaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableCountSecondaryLogToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvMalformedWithHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_MALFORMED_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeMalformedWithHeaderByCountResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowNoHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "F2");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvOneRowWithHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_ONE_ROW_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeOneRowWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "col1");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleNoHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleNoHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderMessageCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	

		setMessagePart(0, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableGroupByPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableGroupByPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableGroupBySecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableGroupBySecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableCountPrimaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableCountPrimaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableCountSecondaryLogToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testCsvSimpleWithHeaderVariableCountSecondaryLogDebugToXml() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, VAR_DATA_LOCATION);
		ctx.setProperty(PROP_PARAMETER_IN_BLOCK_SIZE, 100);
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, false);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);

		setVariable(VAR_DATA_LOCATION, MOCK_SSK117_CSV_SIMPLE_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
		
		initializeSimpleWithHeaderResultMap();
	}
	

	
	
	
	
	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyNoHeaderMessagePrimaryLog() throws Exception {
		expectHandledException();

		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyNoHeaderMessagePrimaryLogDebug() throws Exception {
		expectHandledException();

		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyNoHeaderMessageSecondaryLog() throws Exception {
		expectHandledException();

		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyNoHeaderMessageSecondaryLogDebug() throws Exception {
		expectHandledException();

		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_NO_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyWithHeaderMessagePrimaryLog() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, "|");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyWithHeaderMessagePrimaryLogDebug() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyWithHeaderMessageSecondaryLog() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}

	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testErrorNoSplitCsvEmptyWithHeaderMessageSecondaryLogDebug() throws Exception {
		expectHandledException();
		
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, false);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);	
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, true);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_SECONDARY);	
		
		setMessagePart(0, MOCK_SSK117_CSV_EMPTY_WITH_HEADER, CONTENT_TYPE_TEXT_CSV);
	}


	
	
	
	
	@UnitTest(startComponent="Text2ParallelSplitter")
	public void testJournalWithHeaderCsvToXmlAtScale() throws Exception {
		ctx.setProperty(PROP_PARAMETER_IN_DATA_LOCATION, "message");
		ctx.setProperty(PROP_PARAMETER_IN_GROUPBY_COLUMN, "JournalKey");
		ctx.setProperty(PROP_PARAMETER_IN_IS_NO_BLOCK_SPLIT_AN_ERROR, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_FIRST_LINE_HEADER, true);
		ctx.setProperty(PROP_PARAMETER_IN_CSV_FIELD_SEPARATOR, ",");
		ctx.setProperty(PROP_PARAMETER_IN_TRANSFORMER, new XmlTransformer("root", "wd urn:com.workday/bsvc", "ns0 urn:namespace0 ns1 urn:namespace1", "data"));
		ctx.setProperty(PROP_PARAMETER_IN_PROCESS_ENDPOINT, processEndpoint = MOCK_SSK117_PROCESS_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_AGGREGATION_ENDPOINT, MOCK_SSK117_AGGREGATION_ENDPOINT);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_COUNT, 4);
		ctx.setProperty(PROP_PARAMETER_IN_THREAD_TIMEOUT, 600);
		ctx.setProperty(PROP_PARAMETER_IN_SPLITTER_TIMEOUT, 3600);
		ctx.setProperty(PROP_PARAMETER_IN_DEBUG_MODE, false);	
		ctx.setProperty(PROP_PARAMETER_IN_LOG_TARGET, VALUE_LOG_PRIMARY);	

		FileBackedManagedData fbmd = new FileBackedManagedData(CONTENT_TYPE_TEXT_CSV);
        ctx.addDisposable(fbmd);

        DataGenerator data = new DataGenerator(50000, ",");
        data.generateJournalLines(fbmd.getOutputStream());
        
        ctx.getMessage().setMessagePart(0, fbmd.getContentType(), fbmd.getDataSource());
		
		log.info("~~~~~~~~~~ SETUP COMPLETE ~~~~~~~~~~ BEGINNING TEST ~~~~~~~~~~");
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
		log.info("~~~~~~~~~~ TEST COMPLETE ~~~~~~~~~~ TEST COMPLETE ~~~~~~~~~~");

	}

	@AssertAfter(id="ChildThread_117")
	public void verifyWorkerThread() throws Exception {
		int threadCounter = threadSpawnCounter.incrementAndGet();
		
		MediationContext childContext = MediationTube.getCurrentMediationContext();
		
		log.info("Thread " + Thread.currentThread().getName() + " as number " + threadCounter + " with blockCount = " + childContext.getProperty((String)childContext.getProperty(PROP_PARAMETER_IN_THREAD_BLOCK_COUNT)) + " and blockLineCount = " + childContext.getProperty((String)childContext.getProperty(PROP_PARAMETER_IN_THREAD_BLOCK_LINE_COUNT)) + ((childContext.containsProperty(PROP_PARAMETER_IN_THREAD_GROUP_KEY_VALUE) ? " for group key = " + childContext.getProperty(PROP_PARAMETER_IN_THREAD_GROUP_KEY_VALUE) : "")));
		
		switch (getName()) {
			case "testCsvComplexNoHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderMessageCountPrimaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderMessageCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderMessageCountSecondaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderMessageCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableCountPrimaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableCountSecondaryLogToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexNoHeaderVariableCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageCountPrimaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageCountSecondaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderMessageCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableCountPrimaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableCountSecondaryLogToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvComplexWithHeaderVariableCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvComplexWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvEmptyNoHeaderMessageGroupByPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderMessageGroupByPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderMessageGroupBySecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderMessageGroupBySecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderMessageCountPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderMessageCountPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderMessageCountSecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderMessageCountSecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableGroupByPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableGroupByPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableGroupBySecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableGroupBySecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableCountPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableCountPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableCountSecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyNoHeaderVariableCountSecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageGroupByPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageGroupByPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageGroupBySecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageGroupBySecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageCountPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageCountPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageCountSecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderMessageCountSecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableGroupByPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableGroupByPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableGroupBySecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableGroupBySecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableCountPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableCountPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableCountSecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvEmptyWithHeaderVariableCountSecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvJournalsNoHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsNoHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsNoHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsNoHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsNoHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsNoHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsNoHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsNoHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvJournalsNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvJournalsWithHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvJournalsWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedNoHeaderMessageGroupByPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderMessageGroupByPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderMessageGroupBySecondaryLogToXml" :
				if (threadCounter > 2) {
					fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				}
				break;
	
			case "testCsvMalformedNoHeaderMessageGroupBySecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderMessageCountPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderMessageCountPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderMessageCountSecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderMessageCountSecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableGroupByPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableGroupByPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableGroupBySecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableGroupBySecondaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableCountPrimaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableCountPrimaryLogDebugToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableCountSecondaryLogToXml" :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
	
			case "testCsvMalformedNoHeaderVariableCountSecondaryLogDebugToXml" :
				if (threadCounter > 2) {
					fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				}
				break;
	
			case "testCsvMalformedWithHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderMessageCountPrimaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderMessageCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderMessageCountSecondaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderMessageCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableCountPrimaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableCountSecondaryLogToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvMalformedWithHeaderVariableCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvMalformedWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageCountPrimaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageCountSecondaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderMessageCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableCountPrimaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableCountSecondaryLogToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowNoHeaderVariableCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageCountPrimaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageCountSecondaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderMessageCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableCountPrimaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableCountSecondaryLogToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvOneRowWithHeaderVariableCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvOneRowWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageCountPrimaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageCountSecondaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderMessageCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableCountPrimaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableCountSecondaryLogToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleNoHeaderVariableCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleNoHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageGroupByPrimaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageGroupBySecondaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageCountPrimaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageCountSecondaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderMessageCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableGroupByPrimaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableGroupByPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableGroupBySecondaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableGroupBySecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderGroupByToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableCountPrimaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableCountPrimaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableCountSecondaryLogToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;
	
			case "testCsvSimpleWithHeaderVariableCountSecondaryLogDebugToXml" :
				validateThreadEntryCsvSimpleWithHeaderCountToXml(childContext, threadCounter);
				break;

			default :
				break;
		}
	}
	
	private void validateThreadEntryCsvComplexNoHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 4 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 5 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvComplexNoHeaderCountToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 4 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 5 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvComplexWithHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, "ComplexKey00");
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 4 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 5 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvComplexWithHeaderCountToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 4 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 5 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvJournalsNoHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 0, getJournalBlockLineCounts(), "Journal_", null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 4 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvJournalsWithHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 0, getJournalBlockLineCounts(), "Journal_", null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 4 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvMalformedWithHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 1, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 4 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 5 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 6 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvMalformedWithHeaderCountToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 6, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvOneRowNoHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 1, "Data 1.2");
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvOneRowNoHeaderCountToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 1, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvOneRowWithHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 1, null, "Data 1.2");
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvOneRowWithHeaderCountToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 1, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvSimpleNoHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvSimpleNoHeaderCountToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, null);
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);
		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvSimpleWithHeaderGroupByToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, "");
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}

	private void validateThreadEntryCsvSimpleWithHeaderCountToXml(MediationContext childContext, int threadCounter) throws Exception {
		Integer blockCounter = validateSplitterToThreadProperties(childContext, threadCounter, 100, "");
		String expectedResult = mapBlockToExpectedResult.get(blockCounter);

		switch (threadCounter) {
			case 1 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 2 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			case 3 :
				assertMessageContent(childContext, expectedResult, CONTENT_TYPE_TEXT_XML, Comparator.dom);
				break;
			default :
				fail(String.format(MESSAGE_UNEXPECTED_EXECUTION_PATH, getName() + " on threadCount = " + threadCounter));
				break;
		}
	}
	
	private void assertMessageContent(MediationContext childContext, String resourcePathForExpectedValue, String contentType, Comparator c) throws Exception {
		assertTrue(String.format(MESSAGE_ROOT_UNEXPECTED_VALUE, resourcePathForExpectedValue), 
				compareAgainstSource(getMessageInputStream(childContext), contentType, resourcePathForExpectedValue, contentType, c));
	}

	private Integer validateSplitterToThreadProperties(MediationContext childContext, int blocks, int lines, String keyPrefix, String keyLiteral) throws Exception {
		
		return validateSplitterToThreadProperties(childContext, blocks, lines, null, keyPrefix, keyLiteral);
	}

	private Integer validateSplitterToThreadProperties(MediationContext childContext, int blocks, int lines, String keyPrefix) throws Exception {
		
		return validateSplitterToThreadProperties(childContext, blocks, lines, null, keyPrefix, null);
	}

	private Integer validateSplitterToThreadProperties(MediationContext childContext, int blocks, int lines, int[] lineCountByBlock, String keyPrefix, String keyLiteral) throws Exception {
		Object blockCount = childContext.getProperty(VALUE_PROPERTY_NAME_BLOCK_COUNT);
		Object lineCount = childContext.getProperty(VALUE_PROPERTY_NAME_LINE_COUNT);

		assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, VALUE_PROPERTY_NAME_BLOCK_COUNT), blockCount);
		assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, VALUE_PROPERTY_NAME_LINE_COUNT), lineCount);

		Integer thisBlock = Integer.valueOf(String.valueOf(blockCount));
		
		assertFalse(String.format("Current thread received a block counter that has already been received by another thread [%1$s]", String.valueOf(blockCount)), blockCounts.contains(thisBlock));
		blockCounts.add(thisBlock);
		
		if (lineCountByBlock == null) {
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE, VALUE_PROPERTY_NAME_LINE_COUNT), lines, (int)lineCount);
		} else {
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE, VALUE_PROPERTY_NAME_LINE_COUNT), lineCountByBlock[thisBlock - 1], (int)lineCount);
		}
		
		if (keyPrefix != null || keyLiteral != null) {
			Object groupKey = childContext.getProperty(VALUE_PROPERTY_NAME_GROUP_KEY);
			
			assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, VALUE_PROPERTY_NAME_GROUP_KEY), groupKey);

			if (keyPrefix != null) {
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE, VALUE_PROPERTY_NAME_GROUP_KEY), keyPrefix + thisBlock, (String)groupKey);
			} else {
				assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE, VALUE_PROPERTY_NAME_GROUP_KEY), keyLiteral, (String)groupKey);
			}
		}
		
		return thisBlock;
	}
	
	private int[] getJournalBlockLineCounts() {
		int[] returnValue = new int[4];
		returnValue[0] = 112;
		returnValue[1] = 106;
		returnValue[2] = 112;
		returnValue[3] = 102;
		
		return returnValue;
	}

	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/

}
