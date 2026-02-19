<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:math="http://exslt.org/math" exclude-result-prefixes="env wd math"
    version="2.0">
    
    <xsl:output method="xml" indent="yes" omit-xml-declaration="yes"/>
    
    <xsl:template match="/">
        <MetaData>
            
            <xsl:copy-of select="/Files/File/Grade_WWS_Request/wd:Put_Compensation_Grade_Request/wd:Compensation_Grade_Data/wd:Compensation_Grade_Profile/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/MetaData/*" />
            
            
            
        </MetaData>
        
    </xsl:template>
    
</xsl:stylesheet>