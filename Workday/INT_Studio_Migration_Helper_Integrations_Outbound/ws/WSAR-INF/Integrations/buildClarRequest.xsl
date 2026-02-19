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
    <root>
   
       <xsl:choose>
        <xsl:when test="$getAllIntSys=false()">
            
                   <xsl:apply-templates/>
            
         </xsl:when>
         <xsl:otherwise>
         <wd:Get_Cloud_Collections_Request/>
         </xsl:otherwise>
       </xsl:choose>
        
    </root>
        
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_ID">
     <wd:Get_Cloud_Collections_Request>
        <wd:Request_Criteria>
        <wd:Integration_System_Reference>
            <wd:ID wd:type="Integration_System_ID"><xsl:value-of select="."/></wd:ID>
        </wd:Integration_System_Reference>
        </wd:Request_Criteria>
        </wd:Get_Cloud_Collections_Request>
    </xsl:template>
    
</xsl:stylesheet>