<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        <wd:Get_x509_Public_Keys_Request>
            <wd:Request_References>
                <xsl:apply-templates/>
            </wd:Request_References>
            <wd:Response_Group>
                <wd:Include_Reference>1</wd:Include_Reference>
                <wd:Include_x509_Public_Key_Data>1</wd:Include_x509_Public_Key_Data>
            </wd:Response_Group>
        </wd:Get_x509_Public_Keys_Request>
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Certificate_ID']">
        <wd:x509_Public_Key_Reference>
           <xsl:copy-of select="."/>
        </wd:x509_Public_Key_Reference>
    </xsl:template>
</xsl:stylesheet>