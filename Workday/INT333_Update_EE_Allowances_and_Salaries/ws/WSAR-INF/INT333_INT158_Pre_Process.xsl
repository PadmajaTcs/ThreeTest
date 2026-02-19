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
            <xsl:for-each select="row/Allowance_Plan_Data[Plan_Type!=$p.calculated.plan]">
                <xsl:variable name="country.code" select="Country"/>
                <row>
                    <Effective_Date><xsl:value-of select="../Effective_Date"/></Effective_Date>
                    <Plan_Type><xsl:value-of select="Plan_Type"/></Plan_Type>
                    <Compensation_Plan><xsl:value-of select="Allowance_Plan_Reference"/></Compensation_Plan>
                    <Currency><xsl:value-of select="Currency_Reference"/></Currency>
                    <Amount><xsl:value-of select="Amounts/Default"/></Amount>
                    <Percent><xsl:value-of select="Percent"/></Percent>
                    <Country><xsl:value-of select="$p.duty.station.mapped/wd:Report_Data/wd:Report_Entry[wd:code=$country.code]/wd:ReferenceID"/></Country>
                    
                    <xsl:variable name="duty.station.id" select="tokenize(Duty_Stations, ',')"/>
                    <xsl:variable name="duty.stations">
                        <xsl:for-each select="$duty.station.id">
                            <xsl:variable name="duty.station" select="."/>
                            <xsl:variable name="duty.station.concat" select="concat($country.code, '_', $duty.station)"/>
                            <xsl:value-of select="if (position()=last()) then ($duty.station.concat) else (concat($duty.station.concat,'!'))"/>
                        </xsl:for-each>
                    </xsl:variable>
                    <DutyStation><xsl:value-of select="$duty.stations"/></DutyStation>
                </row>
            </xsl:for-each>
            <xsl:for-each-group select="row/Allowance_Plan_Data[Plan_Type=$p.calculated.plan]" group-by="concat(Plan_Type, Country, Duty_Stations, ../Effective_Date)">
                <xsl:variable name="country.code" select="Country"/>
                <row>
                    <Effective_Date><xsl:value-of select="../Effective_Date"/></Effective_Date>
                    <Plan_Type><xsl:value-of select="Plan_Type"/></Plan_Type>
                    <Currency><xsl:value-of select="Currency_Reference"/></Currency>
                    <Amount><xsl:value-of select="Amounts/Default"/></Amount>
                    <Percent><xsl:value-of select="Percent"/></Percent>
                    <Country><xsl:value-of select="$p.duty.station.mapped/wd:Report_Data/wd:Report_Entry[wd:code=$country.code]/wd:ReferenceID"/></Country>
                    
                    <xsl:variable name="plans">
                        <xsl:for-each-group select="current-group()/Allowance_Plan_Reference" group-by=".">
                            <xsl:variable name="plan.value" select="."/>
                            <xsl:value-of select="if (position()=last()) then ($plan.value) else (concat($plan.value,'!'))"/>
                        </xsl:for-each-group>
                    </xsl:variable>
                    <!-- <Compensation_Plan><xsl:value-of select="string-join(current-group()/Allowance_Plan_Reference/text(),'!')"/></Compensation_Plan> -->
                    <Compensation_Plan><xsl:value-of select="$plans"/></Compensation_Plan>
                    
                    <xsl:variable name="duty.station.id" select="tokenize(Duty_Stations, ',')"/>
                    <xsl:variable name="duty.stations">
                        <xsl:for-each select="$duty.station.id">
                            <xsl:variable name="duty.station" select="."/>
                            <xsl:variable name="duty.station.concat" select="concat($country.code, '_', $duty.station)"/>
                            <xsl:value-of select="if (position()=last()) then ($duty.station.concat) else (concat($duty.station.concat,'!'))"/>
                        </xsl:for-each>
                    </xsl:variable>
                    <DutyStation><xsl:value-of select="$duty.stations"/></DutyStation>
                </row>
            </xsl:for-each-group>
        </root>
    </xsl:template>
</xsl:stylesheet>
