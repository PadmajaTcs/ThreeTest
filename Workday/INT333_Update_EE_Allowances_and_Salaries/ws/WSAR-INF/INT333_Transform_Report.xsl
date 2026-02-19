<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="http://this.com"
    exclude-result-prefixes="xs math this"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:param name="p.file.effective.date"/>
    
    <xsl:template match="wd:Report_Data">
        <root>
            <xsl:apply-templates select="wd:Report_Entry/copy-of()" mode="in-memory"/>
        </root>
    </xsl:template>
    
    <xsl:template match="wd:Report_Entry" mode="in-memory">
        <xsl:variable name="effective.date" select="format-date(wd:Effective_Date,'[Y0001]-[M01]-[D01]')"/>
        <row>
            <Worker_WID><xsl:value-of select="wd:Worker/wd:ID[@wd:type='WID']"/></Worker_WID>
            <Worker_ID><xsl:value-of select="wd:Worker/wd:ID[@wd:type='Employee_ID' or @wd:type='Contingent_Worker_ID']"/></Worker_ID>
            <Worker_Name><xsl:value-of select="normalize-space(substring-before(wd:Worker/@wd:Descriptor, '('))"/></Worker_Name>
            <Terminated><xsl:value-of select="if (exists(wd:Worker_group/wd:Termination_Date)) then ('Ex-Emp') else ('Emp')"/></Terminated>
            <Region><xsl:value-of select="wd:Worker_group/wd:Region"/></Region>
            <Contract_Type><xsl:value-of select="wd:Worker_group/wd:Contract_Type/@wd:Descriptor"/></Contract_Type>
            <Contract_Start_Date><xsl:value-of select="format-date(wd:Worker_group/wd:Contract_Start_Date,'[Y0001]-[M01]-[D01]')"/></Contract_Start_Date>
            <Contract_End_Date><xsl:value-of select="format-date(wd:Worker_group/wd:Contract_End_Date,'[Y0001]-[M01]-[D01]')"/></Contract_End_Date>
            <PayRate><xsl:value-of select="wd:Worker_group/wd:Pay_Rate/@wd:Descriptor"/></PayRate>
            <Position><xsl:value-of select="wd:Position_Group/wd:Position_ID"/></Position>
            <Effective_Date><xsl:value-of select="$effective.date"/></Effective_Date>
            <New_Effective_Date><xsl:value-of select="if ($p.file.effective.date &lt;= $effective.date) then ($effective.date) else ($p.file.effective.date)" /></New_Effective_Date>
            <Comp_Step_Ref><xsl:value-of select="wd:Comp_Step/wd:ID[@wd:type='Compensation_Step_ID']"/></Comp_Step_Ref>
            <Grade><xsl:value-of select="substring-before(substring-before(wd:Comp_Step/@wd:Descriptor, ' -'),'.')"/></Grade>
            <Step><xsl:value-of select="substring-after(substring-before(wd:Comp_Step/@wd:Descriptor, ' -'),'.')"/></Step>
            <Duty_Station><xsl:value-of select="wd:Duty_Station/@wd:Descriptor"/></Duty_Station>
            <Duty_Station_ID><xsl:value-of select="wd:Duty_Station/wd:ID[@wd:type='Organization_Reference_ID']"/></Duty_Station_ID>
            <Duty_Station_Country><xsl:value-of select="wd:Duty_Station_Country/@wd:Descriptor"/></Duty_Station_Country>            
            <Comp_Plan_ID><xsl:value-of select="wd:Compensation_Plans_Group/wd:Compensation_Plan/wd:ID[@wd:type='Compensation_Plan_ID']"/></Comp_Plan_ID>
            <Comp_Plan_Name><xsl:value-of select="wd:Compensation_Plans_Group/wd:Compensation_Plan/@wd:Descriptor"/></Comp_Plan_Name>
            <Last_Duty_Station><xsl:value-of select="wd:Worker_group/wd:Last_Duty_Station/wd:ID[@wd:type='Organization_Reference_ID']"/></Last_Duty_Station>            
            <Last_Comp_Step><xsl:value-of select="wd:Worker_group/wd:Last_Comp_Step/wd:ID[@wd:type='Compensation_Step_ID']"/></Last_Comp_Step>
            <Last_Comp_Event_Eff_Date><xsl:value-of select="format-date(wd:Worker_group/wd:Last_Comp_Event_Eff_Date,'[Y0001]-[M01]-[D01]')"/></Last_Comp_Event_Eff_Date>
            <In_Progress><xsl:value-of select="wd:Worker_group/wd:Comp_Change_In_Progress/@wd:Descriptor"/></In_Progress>
            <In_Progress_Eff_Date><xsl:value-of select="format-date(wd:Worker_group/wd:In_Progress_Effective_Date,'[Y0001]-[M01]-[D01]')"/></In_Progress_Eff_Date>
        </row>
    </xsl:template>
</xsl:stylesheet>
