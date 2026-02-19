<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">
    
    <xsl:param name="p.web.service.version"/>
       <xsl:param name="getAllIntSys" select="false()"/>
       
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        
       
                <wd:Get_Integration_Enumeration_Definitions_Request wd:version="{$p.web.service.version}">
                <xsl:if test="$getAllIntSys=false()">
                    <wd:Request_References>
                        <xsl:apply-templates/>
                      <!--  <xsl:for-each-group select="//wd:Integration_System_Data/wd:Custom_Launch_Parameter_Data" group-by="wd:Data_Type_Enumeration_Definition_Reference/wd:ID[@wd:type = 'Integration_Enumeration_Definition_ID']">
                            <wd:Integration_Enumeration_Definition_Reference>
                                <wd:ID wd:type="Integration_Enumeration_Definition_ID"><xsl:value-of select="current-grouping-key()"/></wd:ID>
                            </wd:Integration_Enumeration_Definition_Reference>
                        </xsl:for-each-group>
                        <xsl:for-each-group select="//wd:Integration_System_Data/wd:Custom_Attribute_Data" group-by="wd:Data_Type_Enumeration_Definition_Reference/wd:ID[@wd:type = 'Integration_Enumeration_Definition_ID']">
                            <wd:Integration_Enumeration_Definition_Reference>
                                <wd:ID wd:type="Integration_Enumeration_Definition_ID"><xsl:value-of select="current-grouping-key()"/></wd:ID>
                            </wd:Integration_Enumeration_Definition_Reference>
                        </xsl:for-each-group>-->
                    </wd:Request_References>
                    </xsl:if>
             
                </wd:Get_Integration_Enumeration_Definitions_Request>
         
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Integration_Enumeration_Definition_ID']">
        <wd:Integration_Enumeration_Definition_Reference>
            <xsl:copy-of select="."/>
        </wd:Integration_Enumeration_Definition_Reference>
    </xsl:template>
</xsl:stylesheet>
