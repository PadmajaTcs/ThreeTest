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
    <xsl:mode name="burst" streamable="no" on-no-match="shallow-skip"/> 
    <xsl:mode name="burst-cloudlog" streamable="no" on-no-match="shallow-skip"/> 
    <xsl:mode name="burst-flexlog" streamable="no" on-no-match="shallow-skip"/> 
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibFlexLogMessages')" static="yes"/>
    <xsl:param name="localFlexLogCustomFunctionPath118" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'localFlexLogCustomFunctionPath118')" static="yes"/>
    <xsl:param name="localIsXsltUsesFlexLog118" as="xsd:boolean" select="ctx:getProperty(tube:getCurrentMediationContext(),'localIsXsltUsesFlexLog118')" static="yes"/>
    <!--
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibFlexLogMessages')" static="yes"/>
    <xsl:param name="localFlexLogCustomFunctionPath118" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'localFlexLogCustomFunctionPath118')" static="yes"/>
    <xsl:param name="localIsXsltUsesFlexLog118" as="xsd:boolean" select="ctx:getProperty(tube:getCurrentMediationContext(),'localIsXsltUsesFlexLog118')" static="yes"/>

        FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and then uncomment the one below.
		Update the file path to be accurate for your system and workspace.  The first one given below illustrates the file path format for a Windows-based PC, and the rest use MacOS format.	

    Windows Example:
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/C:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
    
    All parameters, defined in MacOS file path formats:
    
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="localFlexLogCustomFunctionPath118" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk118/Function_Placeholder_for_CloudLog.xsl'" static="yes"/>
    <xsl:param name="localIsXsltUsesFlexLog118" as="xsd:boolean" static="yes" select="true()"/>
	-->
    
    <xsl:include _href="{$sskXsltLibMessage}"/>
    <xsl:include _href="{$sskXsltLibFlexLogMessages}"/>
    <xsl:include _href="{$localFlexLogCustomFunctionPath118}"/>
    
    <xsl:key name="lookupKey" match="wd:Import_Process_Messages/wd:Import_Process_Message" use="wd:Import_Process_Message_Data/wd:Line_Number"/>
    
    <xsl:template match="Results">
        <xsl:iterate select="*">
            <xsl:param name="lookup" as="item()?"/>
            
            <xsl:choose>
                <xsl:when test="exists($lookup)">
                    <xsl:apply-templates select=".">
                        <xsl:with-param name="lookup" select="$lookup"/>
                    </xsl:apply-templates>
                    
                    <xsl:next-iteration>
                        <xsl:with-param name="lookup" select="$lookup"/>
                    </xsl:next-iteration>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:next-iteration>
                        <xsl:with-param name="lookup" select="snapshot()"/>
                    </xsl:next-iteration>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:iterate>        
    </xsl:template>
    <!-- This is the end of the SSK framework code.  The following code is specific to the Import WWS and the Cloud Log message you wish to have logged. -->
    
    <xsl:template match="wd:Import_Eligible_Earnings_Override_Request">
        <xsl:param name="lookup" as="item()?"/>
        
        <wd:Messages>
            <!-- Note that this iterate assumes an XML order in the request that has Eligible_Earnings_Override_Period_Reference occurring first followed then by only Eligible_Earnings elements. -->
            <xsl:iterate select="*">
                <xsl:param name="p" as="xsd:integer?"/>
                <xsl:param name="periodRecord" as="item()?"/>
                
                <xsl:choose>
                    <xsl:when test="exists($p)">
                        <xsl:variable name="messageRecord" as="item()*" select="key('lookupKey', xsd:string($p), $lookup)"/>
                        
                        <xsl:apply-templates select=".">
                            <xsl:with-param name="p" select="$p"/>
                            <xsl:with-param name="periodRecord" select="$periodRecord"/>
                            <xsl:with-param name="messageRecord" select="$messageRecord"/>
                        </xsl:apply-templates>
                        
                        <xsl:next-iteration>
                            <xsl:with-param name="p" select="$p + 1"/>
                        </xsl:next-iteration>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="pr" as="item()?" select="snapshot()"/>
                        <xsl:apply-templates select="key('lookupKey', '0', $lookup)" _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                            <xsl:with-param name="periodRecord" select="$pr"/>
                        </xsl:apply-templates>
                        <xsl:next-iteration>
                            <xsl:with-param name="p" select="1"/>
                            <xsl:with-param name="periodRecord" select="$pr"/>
                        </xsl:next-iteration>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:iterate>
        </wd:Messages>
    </xsl:template>    
    
    <xsl:template match="wd:Eligible_Earnings">
        <xsl:param name="p" as="xsd:integer"/>
        <xsl:param name="periodRecord" as="item()"/>
        <xsl:param name="messageRecord" as="item()*"/>
        
        <xsl:variable name="requestRecord" as="item()?" select="copy-of(.)"/>
        <xsl:variable name="messageCount" as="xsd:integer" select="count($messageRecord)"/>
        
        <xsl:choose>
            <xsl:when test="$messageCount = 0">
                <xsl:call-template _name="{if ($localIsXsltUsesFlexLog118) then 'successFlexLog' else 'successCloudLog'}">
                    <xsl:with-param name="p" select="$p"/>
                    <xsl:with-param name="periodRecord" select="$periodRecord"/>
                    <xsl:with-param name="requestRecord" select="$requestRecord"/>
                </xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
                <xsl:for-each select="$messageRecord">
                    <xsl:apply-templates select="." _mode="{if ($localIsXsltUsesFlexLog118) then 'burst-flexlog' else 'burst-cloudlog'}">
                        <xsl:with-param name="periodRecord" select="$periodRecord"/>
                        <xsl:with-param name="requestRecord" select="$requestRecord"/>
                    </xsl:apply-templates>
                </xsl:for-each>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <xsl:template name="successCloudLog">
        <xsl:context-item use="absent"/>
        <xsl:param name="p" as="xsd:integer"/>
        <xsl:param name="periodRecord" as="item()"/>
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:message select="ssk:createMessage(
            'info', 
            concat(
                'Successful Import - ', 
                $periodRecord/wd:ID[@wd:type='Eligible_Earnings_Period_ID']/xsd:string(.), 
                ' - ', 
                $requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID']/xsd:string(.)), 
            '', 
            '', 
            xsd:string($p), 
            'Call_CloudLogXSLTMessages_Dynamic_118', 
            '', 
            $requestRecord/wd:Eligible_Earnings_Data/wd:Test_Field/xsd:string(.)
        )"/>
    </xsl:template>
    
    <xsl:template name="successFlexLog">
        <xsl:context-item use="absent"/>
        <xsl:param name="p" as="xsd:integer"/>
        <xsl:param name="periodRecord" as="item()"/>
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:sequence select="ssk:flexLog(
            'Import_Eligible_Earnings_Override_Request',
            'info',
            (
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Test_Field/xsd:string(.)),
                xsd:string($p),
                ssk:getLogValue($periodRecord/wd:Invalid_Path_to_Make_Empty_Sequence/xsd:string(.)),
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID']/xsd:string(.)),
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID']/xsd:string(.)),
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Amount/xsd:string(.))
            )
        )"/>
    </xsl:template>
    
    <xsl:template match="wd:Import_Process_Message" mode="burst-cloudlog">
        <xsl:param name="periodRecord" as="item()"/>
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:message select="ssk:createMessage(
            ./wd:Import_Process_Message_Data/wd:Severity/xsd:string(.), 
            'Issue with Import WWS Data', 
            ./wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.), 
            '', 
            ./wd:Import_Process_Message_Data/wd:Line_Number/xsd:string(.), 
            'Call_CloudLogXSLTMessages_Dynamic_118', 
            '11802', 
            if (empty($requestRecord)) then '' else $requestRecord/wd:Eligible_Earnings_Data/wd:Test_Field/xsd:string(.)
        )"/>
    </xsl:template>
    
    <xsl:template match="wd:Import_Process_Message" mode="burst-flexlog">
        <xsl:param name="periodRecord" as="item()"/>
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:sequence select="ssk:flexLog(
            'Import_Eligible_Earnings_Override_Request',
            'error',
            (
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Test_Field/xsd:string(.)),
                wd:Import_Process_Message_Data/wd:Line_Number/xsd:string(.),
                ssk:getLogValue($periodRecord/wd:ID[@wd:type='Eligible_Earnings_Period_ID']/xsd:string(.)),
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID']/xsd:string(.)),
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID']/xsd:string(.)),
                ssk:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Amount/xsd:string(.))
            )
        )"/>
    </xsl:template>
</xsl:stylesheet>
