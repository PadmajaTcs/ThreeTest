<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:saxon ="http://saxon.sf.net/" 
    extension-element-prefixes="saxon"
    exclude-result-prefixes="xs saxon" xmlns:wd="urn:com.workday.report/bsvc"
    version="2.0">
    <xsl:variable name="counter" as="xs:integer" select="0" saxon:assignable="yes"/>
    <xsl:output indent="yes"/>
    <xsl:template match="wd:Report_Entry">
        <wd:Payroll_Payments>
             
                <wd:Payroll_Payment>
                    <xsl:copy-of select="node()"></xsl:copy-of>
                </wd:Payroll_Payment>
             
        </wd:Payroll_Payments>
    </xsl:template>
</xsl:stylesheet>