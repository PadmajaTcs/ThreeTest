<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xsd="http://www.w3.org/2001/XMLSchema"
 xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">
    
    <xsl:param name="p.web.service.version"/>  

    
    <xsl:output method="xml" indent="yes" />
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
              
    
                <wd:Get_Tenanted_Report_Defintions_Base_Request wd:version="{$p.web.service.version}">
             
                    <wd:Request_References>
                        <xsl:apply-templates/>
                       <!-- <xsl:for-each-group select="$data/reports" group-by="$data/reports/wid">
                            <wd:Tenanted_Report_Definition_Base_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="current-grouping-key()" />
                                </wd:ID>
                            </wd:Tenanted_Report_Definition_Base_Reference>
                        </xsl:for-each-group>-->
                    </wd:Request_References>
	
                </wd:Get_Tenanted_Report_Defintions_Base_Request>
  
    </xsl:template>
    
    <xsl:template match="wd:Request_References/wd:Tenanted_Report_Definition_Reference/wd:ID[@wd:type='Custom_Report_ID']">
        <wd:Tenanted_Report_Definition_Base_Reference>
           <xsl:copy-of select="."/>
        </wd:Tenanted_Report_Definition_Base_Reference>
        
    
           </xsl:template>
    
    <xsl:template match="wd:Tenanted_Report_Definition_Reference">
        <wd:Tenanted_Report_Definition_Base_Reference>
            <xsl:copy-of select="wd:ID[@wd:type='Custom_Report_ID']"/>
        </wd:Tenanted_Report_Definition_Base_Reference>
    </xsl:template>
    
</xsl:stylesheet>
