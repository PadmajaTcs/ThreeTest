<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:output method = "xml" indent="no"/>
    
    <xsl:param name="error.count"/>
    <xsl:param name="error.summary"/>
    <xsl:param name="error.message"/>
   <xsl:param name="rp.Reqnumber"/>
   
   
        
    
    <xsl:template match = "/">
        
            <Record>
                <ReqNumber>
                    <xsl:value-of select="$rp.Reqnumber"/>
                </ReqNumber>
                 <errorsummary>
                    <xsl:value-of select="$error.summary"/>
                </errorsummary>
                <status>
                    <xsl:choose>
                        <xsl:when test="number($error.count) != 0">
                            <xsl:value-of select="'Error'"/>
                        </xsl:when>
                        <xsl:otherwise>
                            <xsl:value-of select="'Success'"/>
                        </xsl:otherwise>
                    </xsl:choose>
                </status>
                <errormessage>
                    <xsl:value-of select="$error.message"/>
                </errormessage>
                
            </Record>
           
       
    </xsl:template>
</xsl:stylesheet>