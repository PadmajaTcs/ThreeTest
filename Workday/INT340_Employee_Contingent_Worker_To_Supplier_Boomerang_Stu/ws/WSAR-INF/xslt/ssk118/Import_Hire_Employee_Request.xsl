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
    <xsl:param name="localIsXsltUsesFlexLog118" as="xsd:boolean" static="yes" select="true()"/>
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
    <!-- This is the end of the SSK framework code.  The following code is specific to the Import WWS and the log message you wish to have logged. -->
    
    <xsl:template match="wd:Import_Hire_Employee_Request">
        <xsl:param name="messagesData" as="item()?"/>
        
        <wd:Messages>
            <!-- report any service-level errors that may have occurred -->
            <xsl:apply-templates select="key('messagesKey', '0', $messagesData)" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                <xsl:with-param name="lineNumber" select="0"/>
            </xsl:apply-templates>
            
            <!-- for each import data record in the original request... -->
            <xsl:iterate select="*">
                <xsl:param name="p" as="xsd:integer?" select="1"/>
                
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
                            <xsl:with-param name="requestRecord" select="$requestRecord"/>
                        </xsl:apply-templates>
                    </xsl:when>
                    <xsl:when test="$inIsLogSuccessfulRecords">
                        <!-- no error messages were returned but success audits were configured to be output... -->
                        
                        <!-- match to either the flexlog or cloudlog data templates providing the line number -->
                        <xsl:apply-templates select="./copy-of()" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                            <xsl:with-param name="lineNumber" select="$p"/>
                        </xsl:apply-templates>
                    </xsl:when>
                </xsl:choose>
                
                <!-- increment the position counter to the next request record -->
                <xsl:next-iteration>
                    <xsl:with-param name="p" select="$p + 1"/>
                </xsl:next-iteration>
            </xsl:iterate>
        </wd:Messages>
    </xsl:template>    
    
    <!-- 
        This template is used to create messages for successful records when using the built-in SSK Cloud Log service.
        
        It makes use of the XSLT function library in WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl.
        
        The SSK functions will properly escape the field values for log output.
    -->
    <xsl:template match="wd:Hire_Employee_Information_HV" mode="burst-cloudlog">
        <xsl:param name="lineNumber" as="xsd:integer"/>
        
        <xsl:message select="ssk:createMessage(
            'info', 
            concat(
                'Success - ', 
                $localRootNodeName118
            ), 
            concat(
                'No Errors were reported', 
                ssk:getIdsForMessageExcludeWID(./wd:Hire_Employee_Data/wd:Applicant_Reference | ./wd:Hire_Employee_Data/wd:Former_Worker_Reference | ./wd:Hire_Employee_Data/wd:Student_Reference | ./wd:Hire_Employee_Data/wd:Academic_Affiliate_Reference, '', ' for '),
                ssk:getMessageText(./wd:Hire_Employee_Data/wd:Applicant_Data/wd:Applicant_ID, '', ' for Applicant ID = '),
                ssk:getIdsForMessageExcludeWID(./wd:Hire_Employee_Data/wd:Hire_Employee_Event_Data/wd:Position_Details/wd:Job_Profile_Reference | ./wd:Hire_Employee_Data/wd:Hire_Employee_Event_Data/wd:Position_Details/wd:Location_Reference, '', ' ')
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
    <xsl:template match="wd:Hire_Employee_Information_HV" mode="burst-flexlog">
        <xsl:param name="lineNumber" as="xsd:integer"/>
        
        <xsl:sequence select="this:customFlexLogFunction(
            true(),
            $localRootNodeName118,
            $localFlexLogTarget118, 
            $inProcessWID,
            xsd:string($lineNumber),
            (), 
            (),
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
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:message select="ssk:createMessage(
            ./wd:Import_Process_Message_Data/wd:Severity/xsd:string(.), 
            concat(
                'Error - ',
                $localRootNodeName118,
                if (empty($requestRecord)) 
                    then ''
                    else concat(
                        ssk:getIdsForMessageExcludeWID($requestRecord/wd:Hire_Employee_Data/wd:Applicant_Reference | $requestRecord/wd:Hire_Employee_Data/wd:Former_Worker_Reference | $requestRecord/wd:Hire_Employee_Data/wd:Student_Reference | $requestRecord/wd:Hire_Employee_Data/wd:Academic_Affiliate_Reference, '', ' for '),
                        ssk:getMessageText($requestRecord/wd:Hire_Employee_Data/wd:Applicant_Data/wd:Applicant_ID, '', ' for Applicant ID = '),
                        ssk:getIdsForMessageExcludeWID($requestRecord/wd:Hire_Employee_Data/wd:Hire_Employee_Event_Data/wd:Position_Details/wd:Job_Profile_Reference | $requestRecord/wd:Hire_Employee_Data/wd:Hire_Employee_Event_Data/wd:Position_Details/wd:Location_Reference, '', ' ')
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
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:sequence select="this:customFlexLogFunction(
            false(),
            $localRootNodeName118,
            $localFlexLogTarget118, 
            $inProcessWID,
            xsd:string($lineNumber),
            ., 
            (),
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
