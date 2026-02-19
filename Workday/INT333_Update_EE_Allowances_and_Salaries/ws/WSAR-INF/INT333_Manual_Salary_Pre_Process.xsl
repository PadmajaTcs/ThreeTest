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
            <xsl:for-each select="row[Plan_Type!=$p.calculated.plan]">
                <row>
                    <Effective_Date><xsl:value-of select="Effective_Date"/></Effective_Date>
                    <Plan_Type><xsl:value-of select="Plan_Type"/></Plan_Type>
                    <Compensation_Step><xsl:value-of select="Compensation_Step_Reference"/></Compensation_Step>
                    <Compensation_Plan><xsl:value-of select="Compensation_Plan_ID"/></Compensation_Plan>
                    <Currency><xsl:value-of select="Currency_ID"/></Currency>
                    <Amount><xsl:value-of select="Amount"/></Amount>
                    <EmployeeID><xsl:value-of select="Employee_ID"/></EmployeeID>
                </row>
            </xsl:for-each>
            <xsl:for-each-group select="row[Plan_Type=$p.calculated.plan]" group-by="concat(Plan_Type, Compensation_Step_Reference, Effective_Date)">
                <row>
                    <Effective_Date><xsl:value-of select="Effective_Date"/></Effective_Date>
                    <Plan_Type><xsl:value-of select="Plan_Type"/></Plan_Type>
                    <Compensation_Step><xsl:value-of select="Compensation_Step_Reference"/></Compensation_Step>
                    <Compensation_Plan><xsl:value-of select="Compensation_Plan_ID"/></Compensation_Plan>
                    <Currency><xsl:value-of select="Currency_ID"/></Currency>
                    <Amount><xsl:value-of select="Amount"/></Amount>
                    <EmployeeID><xsl:value-of select="Employee_ID"/></EmployeeID>
                </row>
            </xsl:for-each-group>
        </root>
    </xsl:template>
</xsl:stylesheet>
