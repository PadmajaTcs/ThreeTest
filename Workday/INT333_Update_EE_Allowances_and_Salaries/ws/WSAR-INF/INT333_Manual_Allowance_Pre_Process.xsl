<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="wd xs xsl xsd"
    version="3.0">
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:output method="xml" indent="no"/>
    <xsl:param name="p.calculated.plan"/>
    <xsl:variable name="p.duty.station.mapped" select="document('mctx:vars/p.raas.duty.station')"/>
    
    <xsl:template match="@* | node()">
        <root>
            <xsl:for-each select="row[Plan_Type!=$p.calculated.plan]">
                <xsl:variable name="country.code" select="Country_ISO"/>
                <row>
                    <Effective_Date><xsl:value-of select="Effective_Date"/></Effective_Date>
                    <Plan_Type><xsl:value-of select="Plan_Type"/></Plan_Type>
                    <Compensation_Plan><xsl:value-of select="Compensation_Plan_ID"/></Compensation_Plan>
                    <Currency><xsl:value-of select="Currency_ID"/></Currency>
                    <Amount><xsl:value-of select="Amount"/></Amount>
                    <Percent><xsl:value-of select="Percent"/></Percent>
                    <Country><xsl:value-of select="$p.duty.station.mapped/wd:Report_Data/wd:Report_Entry[wd:code=$country.code]/wd:ReferenceID"/></Country>
                    
                    <xsl:variable name="duty.station.id" select="tokenize(Duty_Station_ID, ',')"/>
                    <xsl:variable name="duty.stations">
                        <xsl:for-each select="$duty.station.id">
                            <xsl:variable name="duty.station" select="."/>
                            <xsl:variable name="duty.station.mappped.value" select="$p.duty.station.mapped/wd:Report_Data/wd:Report_Entry[wd:code=$duty.station]/wd:ReferenceID"/>
                            <xsl:value-of select="if (position()=last()) then ($duty.station.mappped.value) else (concat($duty.station.mappped.value,'!'))"/>
                        </xsl:for-each>
                    </xsl:variable>
                    <DutyStation><xsl:value-of select="$duty.stations"/></DutyStation>
                    <EmployeeID><xsl:value-of select="Employee_ID"/></EmployeeID>
                </row>
            </xsl:for-each>
            <xsl:for-each-group select="row[Plan_Type=$p.calculated.plan]" group-by="concat(Plan_Type, Country_ISO, Duty_Station_ID, Effective_Date)">
                <xsl:variable name="country.code" select="Country_ISO"/>
                <row>
                    <Effective_Date><xsl:value-of select="Effective_Date"/></Effective_Date>
                    <Plan_Type><xsl:value-of select="Plan_Type"/></Plan_Type>
                    <Compensation_Plan><xsl:value-of select="Compensation_Plan_ID"/></Compensation_Plan>
                    <Currency><xsl:value-of select="Currency_ID"/></Currency>
                    <Amount><xsl:value-of select="Amount"/></Amount>
                    <Percent><xsl:value-of select="Percent"/></Percent>
                    <Country><xsl:value-of select="$p.duty.station.mapped/wd:Report_Data/wd:Report_Entry[wd:code=$country.code]/wd:ReferenceID"/></Country>
                    
                    <xsl:variable name="duty.station.id" select="tokenize(Duty_Station_ID, ',')"/>
                    <xsl:variable name="duty.stations">
                        <xsl:for-each select="$duty.station.id">
                            <xsl:variable name="duty.station" select="."/>
                            <xsl:variable name="duty.station.mappped.value" select="$p.duty.station.mapped/wd:Report_Data/wd:Report_Entry[wd:code=$duty.station]/wd:ReferenceID"/>
                            <xsl:value-of select="if (position()=last()) then ($duty.station.mappped.value) else (concat($duty.station.mappped.value,'!'))"/>
                        </xsl:for-each>
                    </xsl:variable>
                    <DutyStation><xsl:value-of select="$duty.stations"/></DutyStation>
                    <EmployeeID><xsl:value-of select="Employee_ID"/></EmployeeID>
                </row>
            </xsl:for-each-group>
        </root>
    </xsl:template>
</xsl:stylesheet>
