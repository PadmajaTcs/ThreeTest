<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">

    <xsl:param name="p.web.service.version"/>

    <xsl:output method="xml" indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
    
                
                 <wd:Get_Text_Blocks_Request>
                
                    <wd:Request_References>
                        <xsl:apply-templates/>
                            
                    </wd:Request_References>
                </wd:Get_Text_Blocks_Request>
        
    </xsl:template>
    
    <xsl:template match="wd:Text_Block_Reference">
        
            <wd:Text_Block_Reference>
                        <wd:ID wd:type="Text_Block_ID"><xsl:value-of select="wd:ID[@wd:type = 'Text_Block_ID']"/></wd:ID>
            </wd:Text_Block_Reference>
        
    </xsl:template>
    
</xsl:stylesheet>
