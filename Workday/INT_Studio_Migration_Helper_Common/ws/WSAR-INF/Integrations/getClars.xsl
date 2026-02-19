<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
       <xsl:param name="getAllIntSys" select="false()"/>
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    
    <xsl:template match="/">
    
   <wd:Get_Cloud_Collections_Request>
       
        <xsl:if test="$getAllIntSys=false()">
            <wd:Request_References>
                   <xsl:apply-templates/>
            </wd:Request_References>
        </xsl:if>
         </wd:Get_Cloud_Collections_Request>
        
    
        
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_ID">
        <xsl:variable name="id" select="copy-of()"/>
     
        <xsl:if test="contains($id,'/')">
        <wd:Cloud_Collection_Reference>
            <wd:ID wd:type="Cloud_Collection_ID"><xsl:value-of select="substring-before($id,'/')"/></wd:ID>
        </wd:Cloud_Collection_Reference>
        </xsl:if>
       
    </xsl:template>
    
</xsl:stylesheet>