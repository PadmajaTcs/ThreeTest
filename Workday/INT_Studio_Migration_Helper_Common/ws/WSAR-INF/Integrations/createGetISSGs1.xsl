<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc">
    
    <xsl:param name="p.web.service.version"/>
    
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    
    <xsl:template match="/">
        
        <wd:Get_Integration_System_Security_Groups__Unconstrained__Request>
            
            <wd:Request_References>
                <xsl:apply-templates/>
                
            </wd:Request_References>
            
        </wd:Get_Integration_System_Security_Groups__Unconstrained__Request>
        
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Tenant_Security_Group_ID']">
        <wd:Integration_System_Security_Group__Unconstrained__Reference>
          <xsl:copy-of select="."/>
        </wd:Integration_System_Security_Group__Unconstrained__Reference>
    </xsl:template>
</xsl:stylesheet>