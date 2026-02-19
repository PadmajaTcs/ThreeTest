<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">

	<xsl:param name="p.web.service.version"/>
	 <xsl:param name="getAllIntSys"/>

    <xsl:output method="xml" indent="no"/>

<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

    <xsl:template match="/">
     
                <wd:Get_Template_Models_iLoad_Request>
                <xsl:if test="xsd:boolean($getAllIntSys)=false()">
                    <wd:Request_References>
                         <xsl:apply-templates/>
                    </wd:Request_References>
               </xsl:if>
                </wd:Get_Template_Models_iLoad_Request>
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Template_Model_ID']">
        <wd:Template_Model_Reference>
            <xsl:copy-of select="."/>
        </wd:Template_Model_Reference>
    </xsl:template>
</xsl:stylesheet>
