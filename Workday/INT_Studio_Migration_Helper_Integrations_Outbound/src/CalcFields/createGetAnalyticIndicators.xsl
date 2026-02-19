<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="env" version="3.0">

	<xsl:param name="p.web.service.version"/>
	

<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

    <xsl:output method="xml" indent="no"/>

    <xsl:template match="/">

     
                <wd:Get_Analytic_Indicators_Request wd:version="{$p.web.service.version}">
            
                    <wd:Request_References>
                    <xsl:apply-templates/>
                       
                        
                    </wd:Request_References>  
              
					
                </wd:Get_Analytic_Indicators_Request>
        
    </xsl:template>
    
  <!--  <xsl:template match="wd:Tenanted_Composite_Analytic_Indicators">
       <wd:Analytic_Indicator_Reference>
           <wd:ID wd:type="Analytic_Indicator_ID"><xsl:value-of select="wd:ID"/></wd:ID>
       </wd:Analytic_Indicator_Reference>
    </xsl:template>    -->
    
    <xsl:template match="wd:ID[@wd:type='Analytic_Indicator_ID']">
        <wd:Analytic_Indicator_Reference>
            <xsl:copy-of select="."/>
        </wd:Analytic_Indicator_Reference>
    </xsl:template>
</xsl:stylesheet>
