<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:output method = "xml" indent="no"/>
    
    <xsl:param name="error.count"/>
    <xsl:param name="error.message"/>
    <xsl:param name="ee.id"/>
     <xsl:param name="rp.Country"/>
      <xsl:param name="rp.Currency"/>
       <xsl:param name="rp.Bank"/>
        <xsl:param name="rp.PaymentRule"/>
        
    
    <xsl:template match = "/">
        <Audit>
            <Record>
                <eeid>
                    <xsl:value-of select="$ee.id"/>
                </eeid>
                <Country>
                    <xsl:value-of select="$rp.Country"/>
                </Country>
                <Currency>
                	<xsl:value-of select="$rp.Currency"/>
                </Currency>
                <Bank>
                    <xsl:value-of select="$rp.Bank"/>
                </Bank>
                <PaymentRule>
                    <xsl:value-of select="$rp.PaymentRule"/>
                </PaymentRule>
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
                <error>
                    <xsl:value-of select="$error.message"/>
                </error>
            </Record>
           
        </Audit>
    </xsl:template>
</xsl:stylesheet>