<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="2.0">
    
    
    <xsl:param name="p.SpendAuth.scope" as="xs:boolean"/>
    <xsl:param name="p.TravelBoking.scope" as="xs:boolean"/>
    <xsl:template match="node() | @*">
        <xsl:copy>
            <xsl:apply-templates select="node() | @*"/>
        </xsl:copy>
    </xsl:template>
    <xsl:template match="node">
        
        <xsl:choose>
            <xsl:when test="./code='EX-0007' and $p.SpendAuth.scope=false()">
                
            </xsl:when>
            <xsl:when test="./code='EX-0008' and $p.SpendAuth.scope=false()">
                
            </xsl:when>
            <xsl:when test="./code='EX-0009' and $p.SpendAuth.scope=false()">
                
            </xsl:when>
            <xsl:when test="./code='EX-0010' and $p.SpendAuth.scope=false()">
                
            </xsl:when>
            <xsl:when test="./code='EX-0011' and $p.SpendAuth.scope=false()">
                
            </xsl:when>
            <xsl:when test="./code='EX-0012' and $p.SpendAuth.scope=true()">
                
            </xsl:when>
            
            <xsl:when test="./code='EX-0034' and $p.SpendAuth.scope=false()">
                
            </xsl:when>
            <xsl:when test="./code='EX-0046' and $p.TravelBoking.scope=true()">
                
            </xsl:when>
            <xsl:when test="./code='EX-0047' and $p.SpendAuth.scope=true()">
                
            </xsl:when>
            <xsl:otherwise>
               <xsl:copy-of select="."></xsl:copy-of>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>