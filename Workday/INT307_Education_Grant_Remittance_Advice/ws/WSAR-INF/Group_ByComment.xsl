<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday.report/bsvc"
    exclude-result-prefixes="xs"
    version="2.0">
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:template match="wd:Report_Data">
        <wd:Report_Data>
            <xsl:for-each-group select="wd:Report_Entry" group-by="wd:Comment">
          
                <xsl:copy-of select="(.)"></xsl:copy-of>
                <!--<wd:Report_Entry> <wd:Comment>
        <xsl:value-of select="wd:Comment"/>
    </wd:Comment>     
                 <wd:Payment_Date>2023-10-31-07:00</wd:Payment_Date>
           -->  <!--</wd:Report_Entry>-->
        </xsl:for-each-group>
        </wd:Report_Data>
    </xsl:template>
</xsl:stylesheet>