<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">

    <xsl:param name="p.web.service.version"/>

    <xsl:output method="xml" indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        <wd:Get_Custom_Objects_for_OX_Request>
            <wd:Request_References>
                <xsl:apply-templates/>
            </wd:Request_References>
        </wd:Get_Custom_Objects_for_OX_Request>
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type = 'Custom_Object_ID']">
             <wd:Custom_Object_Reference>
                        <xsl:copy-of select="."/>
         </wd:Custom_Object_Reference>       
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Custom_Field_ID']" >
           <wd:Custom_Object_Reference>
            <wd:ID wd:type="Custom_Object_ID"><xsl:value-of select="substring-before(.,'_')"/></wd:ID>
        </wd:Custom_Object_Reference>
    </xsl:template>
    
</xsl:stylesheet>
