<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs"
    version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="BasepayPlan" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="CalculatedPlan" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:param name="CompensationChangeReason"/>
    
    <xsl:template match="Updates">
        <Plans>
            <HeaderPlan>
                <Employee>Employee</Employee>
                <EffectiveDate>Event Date</EffectiveDate>
                <Empty/>
                <ID>Plan ID</ID>
                <Status>Status</Status>
                <LookupTable>Lookup Table REF ID</LookupTable>
                <IncludeFilter>Include Filter</IncludeFilter>
                <ExcluedeFilter>Excluede Filter</ExcluedeFilter>
            </HeaderPlan>
            <xsl:apply-templates/>
        </Plans>
    </xsl:template>
    
    <xsl:template match="Worker">
        <xsl:variable name="Employee" select="Employee/Descriptor"/>
        <xsl:variable name="EffectiveDate" select="EffectiveDate"/>
        
        <xsl:apply-templates>
            <xsl:with-param name="Employee" select="$Employee" tunnel="yes"/>
            <xsl:with-param name="EffectiveDate" select="$EffectiveDate" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="Plan[Type eq 'BASEPAY']">
        <xsl:param name="Employee" tunnel="yes"/>
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        
        <xsl:variable name="PlanID" select="ID"/>
        <xsl:variable name="CompensationGradeID" select="CompensationGrade/CompensationGradeID"/>
        
        <xsl:variable name="NumberOfUpdates" select="count(CompensationGrade/UpdateDate)"/>
        
        <xsl:choose>
            <xsl:when test="$NumberOfUpdates eq 0">
                <Plan>
                    <Employee>{$Employee}</Employee>
                    <EffectiveDate>{$EffectiveDate}</EffectiveDate>
                    <Empty/>
                    <ID>{$PlanID}</ID>
                    <Status>No Update Needed</Status>
                    <LookupTable>{$CompensationGradeID}</LookupTable>
                </Plan>
            </xsl:when>
            <xsl:otherwise>
                <xsl:apply-templates mode="BasepayPlan">
                    <xsl:with-param name="PlanID" select="$PlanID" tunnel="yes"/>
                    <xsl:with-param name="CompensationGradeID" select="$CompensationGradeID" tunnel="yes"/>
                </xsl:apply-templates>
            </xsl:otherwise>
        </xsl:choose>
        
    </xsl:template>
    
    <xsl:template match="UpdateDate" mode="BasepayPlan">
        <xsl:param name="Employee" tunnel="yes"/>
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="PlanID" tunnel="yes"/>
        <xsl:param name="CompensationGradeID" tunnel="yes"/>
        
        <Plan>
            <Employee>{$Employee}</Employee>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>
            <Empty/>
            <ID>{$PlanID}</ID>
            <Status>Update: {.}</Status>
            <LookupTable>{$CompensationGradeID}</LookupTable>
        </Plan>
        
    </xsl:template>
    
    <xsl:template match="Plan[Type eq 'CALCULATED']">
        <xsl:param name="Employee" tunnel="yes"/>
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        
        <xsl:variable name="PlanID" select="ID"/>
        <xsl:variable name="IncludeFilter" select="IncludeFilter"/>
        <xsl:variable name="ExcluedeFilter" select="ExcluedeFilter"/>
        
        <xsl:variable name="NumberOfLookupTable" select="count(LookupTable)"/>
        
        <xsl:choose>
            <xsl:when test="$NumberOfLookupTable eq 0">
                <Plan>
                    <Employee>{$Employee}</Employee>
                    <EffectiveDate>{$EffectiveDate}</EffectiveDate>
                    <Empty/>
                    <ID>{$PlanID}</ID>
                    <Status>No Lookup Table found</Status>
                    <LookupTable/>
                    <IncludeFilter>{$IncludeFilter}</IncludeFilter>
                    <ExcluedeFilter>{$ExcluedeFilter}</ExcluedeFilter>
                </Plan>
            </xsl:when>
            <xsl:otherwise>
                <xsl:apply-templates mode="CalculatedPlan">
                    <xsl:with-param name="PlanID" select="$PlanID" tunnel="yes"/>
                    <xsl:with-param name="IncludeFilter" select="$IncludeFilter" tunnel="yes"/>
                    <xsl:with-param name="ExcluedeFilter" select="$ExcluedeFilter" tunnel="yes"/>
                </xsl:apply-templates>
            </xsl:otherwise>
        </xsl:choose>
        
    </xsl:template>
    
    <xsl:template match="LookupTable" mode="CalculatedPlan">
        <xsl:param name="Employee" tunnel="yes"/>
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="PlanID" tunnel="yes"/>
        <xsl:param name="IncludeFilter" tunnel="yes"/>
        <xsl:param name="ExcluedeFilter" tunnel="yes"/>
        
        <xsl:variable name="NumberOfUpdates" select="count(UpdateDate)"/>
        <xsl:variable name="LookupTable" select="ID"/>
        
        <xsl:choose>
            <xsl:when test="$NumberOfUpdates eq 0">
                <Plan>
                    <Employee>{$Employee}</Employee>
                    <EffectiveDate>{$EffectiveDate}</EffectiveDate>
                    <Empty/>
                    <ID>{$PlanID}</ID>
                    <Status>No Update Needed</Status>
                    <LookupTable>{$LookupTable}</LookupTable>
                    <IncludeFilter>{$IncludeFilter}</IncludeFilter>
                    <ExcluedeFilter>{$ExcluedeFilter}</ExcluedeFilter>
                </Plan>
            </xsl:when>
            <xsl:otherwise>
                <xsl:apply-templates mode="CalculatedPlan">
                    <xsl:with-param name="LookupTable" select="$LookupTable" tunnel="yes"/>
                </xsl:apply-templates>
            </xsl:otherwise>
        </xsl:choose>
        
    </xsl:template>
    
    <xsl:template match="UpdateDate" mode="CalculatedPlan">
        <xsl:param name="Employee" tunnel="yes"/>
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="PlanID" tunnel="yes"/>
        <xsl:param name="LookupTable" tunnel="yes"/>
        <xsl:param name="IncludeFilter" tunnel="yes"/>
        <xsl:param name="ExcluedeFilter" tunnel="yes"/>
        
        <Plan>
            <Employee>{$Employee}</Employee>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>
            <Empty/>
            <ID>{$PlanID}</ID>
            <Status>Update: {.}</Status>
            <LookupTable>{$LookupTable}</LookupTable>
            <IncludeFilter>{$IncludeFilter}</IncludeFilter>
            <ExcluedeFilter>{$ExcluedeFilter}</ExcluedeFilter>
        </Plan>
        
    </xsl:template>
    
</xsl:stylesheet>
