<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:bsvc="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    
    <xsl:mode streamable="no" on-no-match="shallow-copy"/>
  
  
    
    <xsl:template match="*[ends-with(local-name(),'_Request')]">
        <xsl:element name="{name()}">
        <xsl:for-each select="child::*">
            <xsl:choose>
                <xsl:when test="local-name()='Response_Filter'">
                    <wd:Response_Filter>
                        <wd:Page><xsl:value-of select="if (wd:Page) then wd:Page else '1'"/></wd:Page>
                        <wd:Count><xsl:value-of select="if (wd:Count) then wd:Count else '250'"/></wd:Count>
                        <wd:As_Of_Effective_Date><xsl:value-of select="if (wd:As_Of_Effective_Date) then wd:As_Of_Effective_Date else current-date()"/></wd:As_Of_Effective_Date>
                        <wd:As_Of_Entry_DateTime><xsl:value-of select="if (wd:As_Of_Entry_DateTime) then wd:As_Of_Entry_DateTime else current-dateTime()"/></wd:As_Of_Entry_DateTime>           
                    </wd:Response_Filter>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:copy-of select="."/>
                </xsl:otherwise>
            </xsl:choose>
            
        </xsl:for-each>
        
        <xsl:if test="not(wd:Response_Filter)">
            <wd:Response_Filter>
                <wd:Page><xsl:value-of select="'1'"/></wd:Page>
                <wd:Count><xsl:value-of select="'250'"/></wd:Count>
          <wd:As_Of_Effective_Date><xsl:value-of select="current-date()"/></wd:As_Of_Effective_Date>
               
                <wd:As_Of_Entry_DateTime><xsl:value-of select="current-dateTime()"/></wd:As_Of_Entry_DateTime>             
            </wd:Response_Filter>
        </xsl:if>
        </xsl:element>
    </xsl:template>
    
 
    
</xsl:stylesheet>