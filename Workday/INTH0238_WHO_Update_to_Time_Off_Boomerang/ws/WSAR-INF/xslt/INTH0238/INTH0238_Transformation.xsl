<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:ns1="urn:the.namespace.of.your.lookup.data"
    xmlns:ns2="urn:the.namespace.of.your.transformation.data"
    exclude-result-prefixes="xsd tube ctx ssk"
    version="3.0">
    
   
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
  
    
    <!--
		FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and then uncomment the one below.
		Update the file path to be accurate for your system and workspace.  The one given illustrates a Windows-based PC.	
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/C:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
	-->
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="in-memory"/>
    
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:key name="mergeKey" match="wd:Report_Data/wd:Report_Entry/wd:Calendar_Events_group" use="normalize-space(wd:Start_Date)"/>
    
    <xsl:template match="Results">
        <xsl:iterate select="*">
            <xsl:param name="mergeData" as="item()?"/>
            
            <xsl:choose>
                <xsl:when test="exists($mergeData)">
                    <xsl:apply-templates select=".">
                        <xsl:with-param name="mergeData" select="$mergeData"/>
                    </xsl:apply-templates>
                    
                    <xsl:next-iteration>
                        <xsl:with-param name="mergeData" select="$mergeData"/>
                    </xsl:next-iteration>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:next-iteration>
                        <xsl:with-param name="mergeData" select="snapshot()"/>
                    </xsl:next-iteration>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:iterate>        
    </xsl:template>
    
    <xsl:template match="wd:Report_Data">
        <xsl:param name="mergeData" as="item()?"/>
        <Root>
            <xsl:for-each select="wd:Report_Entry/copy-of()">
                <xsl:variable name="vMapLookup" select="key('mergeKey', normalize-space(wd:date), $mergeData)"/>
                
                <xsl:choose>
                    <xsl:when test="exists($vMapLookup)">
                        <env:Envelope
                            xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
                            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
                            <env:Body>
                                <wd:Adjust_Time_Off_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v41.0">
                                    <wd:Business_Process_Parameters>
                                        <wd:Auto_Complete>true</wd:Auto_Complete>
                                        <wd:Run_Now>true</wd:Run_Now>
                                        <wd:Discard_On_Exit_Validation_Error>true</wd:Discard_On_Exit_Validation_Error>
                                    </wd:Business_Process_Parameters>
                                    <wd:Adjust_Time_Off_Data>
                                        <wd:Run_Time_Off_Validations>false</wd:Run_Time_Off_Validations>
                                        <wd:Worker_Reference>
                                            <wd:ID wd:type="WID"><xsl:value-of select="wd:employee_group/wd:workdayID"/></wd:ID>
                                        </wd:Worker_Reference>
                                        <wd:Adjust_Time_Off_Entry_Data>
                                            <wd:Time_Off_Entry_Reference>
                                                <wd:ID wd:type="Time_Off_Entry_ID"><xsl:value-of select="wd:referenceID"/></wd:ID>
                                            </wd:Time_Off_Entry_Reference>
                                            <wd:Adjustment_to_Requested><xsl:value-of select="concat('-',wd:Total_Units)"/></wd:Adjustment_to_Requested>
                                            <wd:Comment>Removed by Integration INT238 due to holiday schedule conflict.</wd:Comment>
                                        </wd:Adjust_Time_Off_Entry_Data>
                                    </wd:Adjust_Time_Off_Data>
                                </wd:Adjust_Time_Off_Request>
                            </env:Body>
                        </env:Envelope>
                    </xsl:when>
                </xsl:choose>
               
                
                
            </xsl:for-each>
        </Root>
        
        <!-- 
			Write your XSLT here to both transform to the new schema as well as lookup/merge to the additional data in $mergeData.
			Use the key() function for lookup/matching with the mergeKey defined above.
		 -->
        
        
    </xsl:template>
    
    
    
    <!-- 
    	This is essential and do not remove the following line of code.  
    	
    	The XSLT library of message-logging functions is included based on the static param above.
    	The param contains the path to the library file, and it is evaluated before the stylesheet is compiled so it can be set dynamically.
    -->
    
    
    <xsl:include _href="{$sskXsltLibMessage}"/>
   
   
</xsl:stylesheet>
