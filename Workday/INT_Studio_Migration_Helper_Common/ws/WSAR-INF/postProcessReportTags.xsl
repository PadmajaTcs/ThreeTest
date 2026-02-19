<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">
    
    <xsl:param name="p.web.service.version"/>
    
    <xsl:output method="xml" indent="no"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        

                <wd:Get_Report_Tags_Request xmlns:wd="urn:com.workday/bsvc">
                    <wd:Request_References>
                    <xsl:apply-templates/>
                    <!-- 
                                            <xsl:for-each-group select="//wd:Tenanted_Report_Definition_Data" group-by="wd:Report_Tag_Reference/wd:ID[@wd:type = 'WID']">
                        <wd:Report_Tag_Request_Reference>
                            <wd:ID wd:type="WID"><xsl:value-of select="current-grouping-key()"/></wd:ID>
                        </wd:Report_Tag_Request_Reference>
                        </xsl:for-each-group>
                    -->
                    </wd:Request_References>
               
                </wd:Get_Report_Tags_Request>
     
    </xsl:template>
    
    <xsl:template match="wd:Report_Tag_Reference">
     <wd:Report_Tag_Request_Reference>
          <wd:ID wd:type="WID"><xsl:value-of select="wd:ID[@wd:type = 'WID']"/></wd:ID>
     </wd:Report_Tag_Request_Reference>
    </xsl:template>
    
</xsl:stylesheet>
