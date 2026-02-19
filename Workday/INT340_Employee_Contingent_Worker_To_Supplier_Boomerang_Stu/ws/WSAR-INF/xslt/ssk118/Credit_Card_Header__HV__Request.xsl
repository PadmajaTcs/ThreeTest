<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:ssk="urn:com.workday.custom.ssk.common"
    xmlns:this="localhost"
    exclude-result-prefixes="xsd tube ctx ssk this"
    version="3.0">

    <!-- The following code is SSK framework code.  It is designed to work with the flow of SSK113 and SSK118 and should not be altered unless you are fundamentally re-writing the whole component. -->   
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="burst-cloudlog" streamable="no" on-no-match="shallow-skip"/> 
    <xsl:mode name="burst-flexlog" streamable="no" on-no-match="shallow-skip"/> 
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibFlexLogMessages')" static="yes"/>
    <xsl:param name="localFlexLogCustomFunctionPath118" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'localFlexLogCustomFunctionPath118')" static="yes"/>
    <xsl:param name="localIsXsltUsesFlexLog118" as="xsd:boolean" select="ctx:getProperty(tube:getCurrentMediationContext(),'localIsXsltUsesFlexLog118')" static="yes"/>
    <xsl:param name="inProcessWID" as="xsd:string"/>
    <xsl:param name="inIsLogSuccessfulRecords" as="xsd:boolean"/>
    <xsl:param name="localFlexLogTarget118" as="xsd:string?"/>
    <xsl:param name="localRootNodeName118" as="xsd:string"/>
    <!--
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibFlexLogMessages')" static="yes"/>
    <xsl:param name="localFlexLogCustomFunctionPath118" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'localFlexLogCustomFunctionPath118')" static="yes"/>
    <xsl:param name="localIsXsltUsesFlexLog118" as="xsd:boolean" select="ctx:getProperty(tube:getCurrentMediationContext(),'localIsXsltUsesFlexLog118')" static="yes"/>
    <xsl:param name="inProcessWID" as="xsd:string"/>
    <xsl:param name="inIsLogSuccessfulRecords" as="xsd:boolean"/>
    <xsl:param name="localFlexLogTarget118" as="xsd:string?"/>
    <xsl:param name="localRootNodeName118" as="xsd:string"/>
    

        FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and then uncomment the one below.
		Update the file path to be accurate for your system and workspace.  The first one given below illustrates the file path format for a Windows-based PC, and the rest use MacOS format.	

    Windows Example:
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/C:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
    
    All parameters, defined in MacOS file path formats:
    
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="localFlexLogCustomFunctionPath118" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/test/ssk/ssk118/SSK118_FlexLog_customLogFunction.xsl'" static="yes"/>
    <xsl:param name="localIsXsltUsesFlexLog118" as="xsd:boolean" static="yes" select="false()"/>
    <xsl:param name="inProcessWID" as="xsd:string"/>
    <xsl:param name="inIsLogSuccessfulRecords" as="xsd:boolean"/>
    <xsl:param name="localFlexLogTarget118" as="xsd:string?"/>
    <xsl:param name="localRootNodeName118" as="xsd:string"/>
	-->
    
    <xsl:include _href="{$sskXsltLibMessage}"/>
    <xsl:include _href="{$sskXsltLibFlexLogMessages}"/>
    <xsl:include _href="{$localFlexLogCustomFunctionPath118}"/>
    
    <xsl:key name="messagesKey" match="wd:Import_Process_Messages/wd:Import_Process_Message" use="wd:Import_Process_Message_Data/wd:Line_Number"/>

    <xsl:template match="Results">
        <xsl:iterate select="*">
            <xsl:param name="messagesData" as="item()?"/>
            
            <xsl:choose>
                <xsl:when test="exists($messagesData)">
                    <xsl:apply-templates select=".">
                        <xsl:with-param name="messagesData" select="$messagesData"/>
                    </xsl:apply-templates>
                    
                    <xsl:next-iteration>
                        <xsl:with-param name="messagesData" select="$messagesData"/>
                    </xsl:next-iteration>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:next-iteration>
                        <xsl:with-param name="messagesData" select="snapshot()"/>
                    </xsl:next-iteration>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:iterate>        
    </xsl:template>
    <!-- This is the end of the SSK framework code.  The following code is specific to the Import WWS and the Cloud Log message you wish to have logged. -->
    
    <xsl:template match="wd:Credit_Card_Header__HV__Request">
        <xsl:param name="messagesData" as="item()?"/>
        
        <!-- capture the node attributes to be available to summary reporting -->
        <xsl:variable name="rootNode" as="node()">
            <xsl:element name="wd:Credit_Card_Header__HV__Request" namespace="urn:com.workday/bsvc">
                <xsl:for-each select="@*/copy-of()">
                    <xsl:copy select="."/>
                </xsl:for-each>
            </xsl:element>
        </xsl:variable>
        
        <wd:Messages>
            <!-- for each child of the main import request... (we don't know if we've gotten into data elements yet or not) -->
            <xsl:iterate select="*">
                <xsl:param name="requestContext" as="item()*" select="$rootNode"/>
                
                <!-- test to see if this is the node that contains data elements or not -->
                <!-- Note:
                    Use of the local-name function at high-volume adversely affects performance.  However, since
                    there are only a few nodes that are descendents of the root request, this usage does not
                    represent a performance concern or constitute an anti-pattern.
                -->
                <xsl:choose>
                    <xsl:when test="local-name() = 'Card_Holder_Listing_File_Data'">
                        <!-- delegate to a streaming template to handle further summary data and the high-volume request data passing along already-accumulated summary data -->
                        <xsl:apply-templates select=".">
                            <xsl:with-param name="messagesData" select="$messagesData"/>
                            <xsl:with-param name="requestContext" select="$requestContext"/>
                        </xsl:apply-templates>
                        <xsl:next-iteration>
                            <xsl:with-param name="requestContext" select="$requestContext"/>
                        </xsl:next-iteration>
                    </xsl:when>
                    <xsl:otherwise>
                        <!-- this is summary data potentially desireable for logging, accumulate a copy for later access during stream processing -->
                        <xsl:next-iteration>
                            <xsl:with-param name="requestContext">
                                <xsl:sequence>
                                    <xsl:copy-of select="."/>
                                    <xsl:for-each select="$requestContext">
                                        <xsl:sequence select="."/>
                                    </xsl:for-each>
                                </xsl:sequence>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:iterate>
        </wd:Messages>
    </xsl:template>    
    
    <xsl:template match="wd:Card_Holder_Listing_File_Data">
        <xsl:param name="messagesData" as="item()?"/>
        <xsl:param name="requestContext" as="item()*"/>

        <!-- capture the node attributes to be available to summary reporting -->
        <xsl:variable name="rootNode" as="node()">
            <xsl:element name="wd:Resource_Forecast_Data" namespace="urn:com.workday/bsvc">
                <xsl:for-each select="@*/copy-of()">
                    <xsl:copy select="."/>
                </xsl:for-each>
            </xsl:element>
        </xsl:variable>
        
        <!-- for each descendent... (we don't know if we've gotten into the high-volume request data elements yet or not) -->
        <xsl:iterate select="*">
            <xsl:param name="p" as="xsd:integer?" select="1"/>
            <xsl:param name="isEnteredLineData" as="xsd:boolean" select="false()"/>
            <xsl:param name="summaryRecords" as="item()*" select="fold-left($requestContext, $rootNode, function($next, $accum){$next | $accum})"/>

            <!-- test to see if high-volume data element processing has begun yet or not -->
            <xsl:choose>
                <xsl:when test="$isEnteredLineData">
                    <!-- high-volume data element processing has begun -->

                    <!-- match and retrieve any error messages that may have been reported for this record using its position ($p) to match to the Import Process Message's Line Number... -->
                    <xsl:variable name="messageRecord" as="item()*" select="key('messagesKey', xsd:string($p), $messagesData)"/>
                    
                    <xsl:choose>
                        <xsl:when test="exists($messageRecord)">
                            <!-- error messages were returned for reporting... -->
                            
                            <!-- copy the current record from the stream... -->                        
                            <xsl:variable name="requestRecord" as="item()?" select="./copy-of()"/>
                            <!-- match to either the flexlog or cloudlog error reporting templates on each  Import Process Message providing the line number and original data -->
                            <xsl:apply-templates select="$messageRecord" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                                <xsl:with-param name="lineNumber" select="$p"/>
                                <xsl:with-param name="summaryRecords" select="$summaryRecords"/>                                    
                                <xsl:with-param name="requestRecord" select="$requestRecord"/>
                            </xsl:apply-templates>
                        </xsl:when>
                        <xsl:when test="$inIsLogSuccessfulRecords">
                            <!-- no error messages were returned but success audits were configured to be output... -->
                            
                            <!-- match to either the flexlog or cloudlog data templates providing the line number -->
                            <xsl:apply-templates select="./copy-of()" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                                <xsl:with-param name="lineNumber" select="$p"/>
                                <xsl:with-param name="summaryRecords" select="$summaryRecords"/>                                    
                            </xsl:apply-templates>
                        </xsl:when>
                    </xsl:choose>
                    
                    <!-- increment the position counter to the next request record -->
                    <xsl:next-iteration>
                        <xsl:with-param name="p" select="$p + 1"/>
                        <xsl:with-param name="isEnteredLineData" select="$isEnteredLineData"/>
                        <xsl:with-param name="summaryRecords" select="$summaryRecords"/>                                    
                    </xsl:next-iteration>
                </xsl:when>
                <xsl:otherwise>
                    <!-- test to see if this is the node that contains data elements or not -->
                    <!-- Note:
                        Use of the local-name function at high-volume adversely affects performance.  At this level,
                        usage DOES represent a performance concern and would constitute an anti-pattern.  To avoid that
                        impact, a boolean flag is used to limit the necessary invocations.  It is safe to assume that
                        summary information will precede the high-volume data and will not be significant in number of
                        nodes.  Once the first high-volume element is encountered, the flag will replace need for use of
                        the local-name() function.
                    -->
                    <xsl:variable name="isFirstLineData" as="xsd:boolean" select="local-name() = 'Credit_Card_Data'"/>
                    
                    <xsl:choose>
                        <xsl:when test="$isFirstLineData">
                            <!-- the stream has transitioned out of the summary elements into the first high-volume data element -->

                            <!-- report any service-level errors that may have occurred -->
                            <xsl:apply-templates select="key('messagesKey', '0', $messagesData)" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                                <xsl:with-param name="lineNumber" select="0"/>
                                <xsl:with-param name="summaryRecords" select="$summaryRecords"/>
                            </xsl:apply-templates>
                            
                            <!-- match and retrieve any error messages that may have been reported for this record using its position ($p), which will be "1" at this point, to match to the Import Process Message's Line Number... -->
                            <xsl:variable name="messageRecord" as="item()*" select="key('messagesKey', xsd:string($p), $messagesData)"/>
                            
                            <xsl:choose>
                                <xsl:when test="exists($messageRecord)">
                                    <!-- error messages were returned for reporting... -->
                                    
                                    <!-- copy the current record from the stream... -->                        
                                    <xsl:variable name="requestRecord" as="item()?" select="./copy-of()"/>
                                    <!-- match to either the flexlog or cloudlog error reporting templates on each  Import Process Message providing the line number and original data -->
                                    <xsl:apply-templates select="$messageRecord" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                                        <xsl:with-param name="lineNumber" select="$p"/>
                                        <xsl:with-param name="summaryRecords" select="$summaryRecords"/>
                                        <xsl:with-param name="requestRecord" select="$requestRecord"/>
                                    </xsl:apply-templates>
                                </xsl:when>
                                <xsl:when test="$inIsLogSuccessfulRecords">
                                    <!-- no error messages were returned but success audits were configured to be output... -->
                                    
                                    <!-- match to either the flexlog or cloudlog data templates providing the line number -->
                                    <xsl:apply-templates select="./copy-of()" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                                        <xsl:with-param name="lineNumber" select="$p"/>
                                        <xsl:with-param name="summaryRecords" select="$summaryRecords"/>                                    
                                    </xsl:apply-templates>
                                </xsl:when>
                            </xsl:choose>
                            
                            <!-- increment the position counter to the next high-volume data record and indicate that we've moved into high-volume data processing -->
                            <xsl:next-iteration>
                                <xsl:with-param name="p" select="$p + 1"/>
                                <xsl:with-param name="isEnteredLineData" select="true()"/>
                                <xsl:with-param name="summaryRecords" select="$summaryRecords"/>                                    
                            </xsl:next-iteration>
                        </xsl:when>
                        <xsl:otherwise>
                            <!-- this is summary data potentially desireable for logging, accumulate a copy for later access during stream processing - do not increment the position counter since we haven't hit high-volume data yet -->
                            <xsl:next-iteration>
                                <xsl:with-param name="p" select="$p"/>
                                <xsl:with-param name="isEnteredLineData" select="$isEnteredLineData"/>
                                <xsl:with-param name="summaryRecords">
                                    <xsl:sequence>
                                        <xsl:copy-of select="."/>
                                        <xsl:for-each select="$summaryRecords">
                                            <xsl:sequence select="."/>
                                        </xsl:for-each>
                                    </xsl:sequence>
                                </xsl:with-param>
                            </xsl:next-iteration>
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:iterate>
    </xsl:template>
    
    <!-- 
        This template is used to create messages for successful records when using the built-in SSK Cloud Log service.
        
        It makes use of the XSLT function library in WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl.
        
        The SSK functions will properly escape the field values for log output.
    -->
    <xsl:template match="wd:Credit_Card_Data" mode="burst-cloudlog">
        <xsl:param name="lineNumber" as="xsd:integer"/>
        <xsl:param name="summaryRecords" as="item()*"/>
        
        <xsl:message select="ssk:createMessage(
            'info', 
            concat(
                'Success - ', 
                $localRootNodeName118
            ), 
            concat(
                'No Errors were reported', 
                ssk:getIdForMessageExcludeWID($summaryRecords/wd:Card_Holder_Listing_File_Reference, '', ' '),
                ssk:getMessagesText($summaryRecords/wd:Card_Holder_Listing_File_Number | $summaryRecords/wd:Card_Holder_Listing_File_Name | $summaryRecords/wd:Card_Holder_Listing_File_Date, '', ' '),
                ssk:getIdForMessageExcludeWID(./wd:Corporate_Credit_Card_Account_Reference, '', ' '),
                ssk:getMessageText(./wd:Cardholder_ID, '', ' Cardholder ID = '),
                ssk:getIdForMessageExcludeWID(./wd:Cardholder_Reference, '', ' '),
                ssk:getIdForMessageExcludeWID(./wd:Document_Status_Reference, '', ' ')
            ), 
            $inProcessWID, 
            xsd:string($lineNumber), 
            'Call_CloudLogXSLTMessages_Dynamic_118', 
            '', 
            ''
        )"/>
    </xsl:template>
    
    <!-- 
        This template is used to create messages for successful records when using the SSK FlexLog.
        
        It makes use of the XSLT function library in WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl.
        It also requires a developer-provided function library file, the template for which can be found
        in WSAR-INF/xslt/ssk118/SSK118_StarterTemplate_CustomFunctions.xsl.  Further instructions are 
        provided therein.  The same function library is used for the wd:Import_Process_Message match
        template in burst-flexlog mode.
        
        The SSK functions will properly escape the field values for log output.
    -->
    <xsl:template match="wd:Credit_Card_Data" mode="burst-flexlog">
        <xsl:param name="lineNumber" as="xsd:integer"/>
        <xsl:param name="summaryRecords" as="item()*"/>
        
        <xsl:sequence select="this:customFlexLogFunction(
            true(),
            $localRootNodeName118,
            $localFlexLogTarget118, 
            $inProcessWID,
            xsd:string($lineNumber),
            (), 
            $summaryRecords,
            .,
            $flexLogEmptyField,
            function($log, $severity, $fields){
                concat(
                    $log,
                    $flexLogSeparator,
                    current-dateTime(), 
                    $flexLogSeparator,
                    lower-case(ssk:getLogValue($severity)), 
                    fold-right(
                        $fields, 
                        '', 
                        function($next, $accum){
                            concat($flexLogSeparator, ssk:getLogValue($next), $accum)
                        }
                    )
                )
            }
        )"/>
    </xsl:template>
    
    <!-- 
        This template is used to create messages for error records when using the built-in SSK Cloud Log service.
        
        It makes use of the XSLT function library in WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl.
        
        The SSK functions will properly escape the field values for log output.
    -->
    <xsl:template match="wd:Import_Process_Message" mode="burst-cloudlog">
        <xsl:param name="lineNumber" as="xsd:integer"/>
        <xsl:param name="summaryRecords" as="item()*"/>
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:message select="ssk:createMessage(
            ./wd:Import_Process_Message_Data/wd:Severity/xsd:string(.), 
            concat(
                'Error - ',
                $localRootNodeName118,
                if (empty($requestRecord)) 
                    then ''
                    else concat(
                        ssk:getIdForMessageExcludeWID($summaryRecords/wd:Card_Holder_Listing_File_Reference, '', ' '),
                        ssk:getMessagesText($summaryRecords/wd:Card_Holder_Listing_File_Number | $summaryRecords/wd:Card_Holder_Listing_File_Name | $summaryRecords/wd:Card_Holder_Listing_File_Date, '', ' '),
                        ssk:getIdForMessageExcludeWID($requestRecord/wd:Corporate_Credit_Card_Account_Reference, '', ' '),
                        ssk:getMessageText($requestRecord/wd:Cardholder_ID, '', ' Cardholder ID = '),
                        ssk:getIdForMessageExcludeWID($requestRecord/wd:Cardholder_Reference, '', ' '),
                        ssk:getIdForMessageExcludeWID($requestRecord/wd:Document_Status_Reference, '', ' ')
                    )
            ), 
            ./wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.), 
            $inProcessWID, 
            xsd:string($lineNumber), 
            'Call_CloudLogXSLTMessages_Dynamic_118', 
            '11802', 
            if (empty($requestRecord)) 
                then ''
                else concat(
                        'The original import request data was: ',
                        normalize-space(serialize($requestRecord))
                     )
        )"/>
    </xsl:template>
    
    <!-- 
        This template is used to create messages for error records when using the SSK FlexLog.
        
        It makes use of the XSLT function library in WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl.
        It also requires a developer-provided function library file, the template for which can be found
        in WSAR-INF/xslt/ssk118/SSK118_StarterTemplate_CustomFunctions.xsl.  Further instructions are 
        provided therein.  The same function library is used for the above match template in burst-flexlog
        mode.
        
        The SSK functions will properly escape the field values for log output.
    -->
    <xsl:template match="wd:Import_Process_Message" mode="burst-flexlog">
        <xsl:param name="lineNumber" as="xsd:integer"/>
        <xsl:param name="summaryRecords" as="item()*"/>
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:sequence select="this:customFlexLogFunction(
            false(),
            $localRootNodeName118,
            $localFlexLogTarget118, 
            $inProcessWID,
            xsd:string($lineNumber),
            ., 
            $summaryRecords,
            $requestRecord,
            $flexLogEmptyField,
            function($log, $severity, $fields){
                concat(
                    $log,
                    $flexLogSeparator,
                    current-dateTime(), 
                    $flexLogSeparator,
                    lower-case(ssk:getLogValue($severity)), 
                    fold-right(
                        $fields, 
                        '', 
                        function($next, $accum){
                            concat($flexLogSeparator, ssk:getLogValue($next), $accum)
                        }
                    )
                )
            }
        )"/>
    </xsl:template>
</xsl:stylesheet>
