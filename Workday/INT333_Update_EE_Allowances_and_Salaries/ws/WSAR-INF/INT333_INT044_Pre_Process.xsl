<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="wd xs xsl xsd"
    version="3.0">
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>

    <xsl:output method="xml" indent="no"/>
    <xsl:param name="p.calculated.plan"/>
    <xsl:template match="@* | node()">
        <root>
            <xsl:for-each-group select="row" group-by="concat(wd:Compensation_Step_Reference, wd:Effective_Date)">
                <row>
                    <Effective_Date><xsl:value-of select="wd:Effective_Date"/></Effective_Date>
                    <Plan_Type><xsl:value-of select="wd:Plan_Type"/></Plan_Type>
                    <Compensation_Step><xsl:value-of select="wd:Compensation_Step_Reference"/></Compensation_Step>
                    
                    <xsl:variable name="plans">
                        <xsl:for-each-group select="current-group()/wd:Pay_Plan_Data/wd:Pay_Plan_Sub_Data/wd:Pay_Plan_Reference/wd:ID[@wd:type = 'Compensation_Plan_ID']/text()" group-by=".">
                            <xsl:variable name="plan.value" select="."/>
                            <xsl:value-of select="if (position()=last()) then ($plan.value) else (concat($plan.value,'!'))"/>
                        </xsl:for-each-group>
                    </xsl:variable>
                    
                    <Compensation_Plan><xsl:value-of select="$plans"/></Compensation_Plan>
                    <Currency><xsl:value-of select="wd:Pay_Plan_Data/wd:Pay_Plan_Sub_Data/wd:Currency_Reference/wd:ID[@wd:type = 'Currency_ID']"/></Currency>
                    <Amount><xsl:value-of select="wd:Pay_Plan_Data/wd:Pay_Plan_Sub_Data/wd:Amount"/></Amount>
                </row>
            </xsl:for-each-group>
        </root>
    </xsl:template>
</xsl:stylesheet>
