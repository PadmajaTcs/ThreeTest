<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="3.0">
    <xsl:mode streamable="yes"/>
    
    <xsl:template match="/">
        <mdto:Files xmlns:mdto="urn:com.workday/multiDocumentTransform/Output">
            <!-- 
		A cloud log with no name is used to control the configuration and/or put output into the same cloud-log as that used for XSLT messages and ETV/XTT messages
	 -->
            <mdto:CloudLog mdto:type="csv" mdto:level="error" mdto:description="Validation messages" mdto:filename="ValidationMessages.csv" mdto:retentionPeriod="P14D"
                mdto:targets="3rd_Party_UK" mdto:targetsType="Organization_Reference_ID"
                mdto:securedInstanceReferences="3rd_Party_UK" mdto:securedInstanceReferenceType="Organization_Reference_ID"
                mdto:owner="amackenzie" mdto:ownerType="System_User_ID"/>
            
            <mdto:File mdto:applyETV="no" mdto:applyXTT="no" mdto:filename="output.xml" mdto:deliverable="true"
                mdto:targets="3rd_Party_UK" mdto:targetsType="Organization_Reference_ID"
                mdto:securedInstanceReferences="3rd_Party_UK" mdto:securedInstanceReferenceType="Organization_Reference_ID">
                <Root>
                		<xsl:message terminate="no" select="'warn|This is a warning message'"/>
                    <!--
				You can embed a CloudLog element within your output XML.  It is processed and removed before further processing and/or storing your XML output
			 -->
                    <mdto:CloudLog mdto:level="info" mdto:message="Message1" mdto:detail="Detail1"/>
                    <mdto:CloudLog mdto:level="error" mdto:message="Message2" mdto:detail="Detail2"/>
                    <Test>Test Content</Test>
                </Root>
            </mdto:File>
            
        </mdto:Files>
    </xsl:template>
</xsl:stylesheet>