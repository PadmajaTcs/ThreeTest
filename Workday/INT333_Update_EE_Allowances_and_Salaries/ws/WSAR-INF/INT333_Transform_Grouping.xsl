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
    
    <xsl:template match="root">
        <root>
            <xsl:variable name="record" select="row/copy-of()"/>
            <xsl:for-each-group select="$record[In_Progress_Eff_Date='']" group-by="concat(Worker_ID, New_Effective_Date)">
                <row>
                    <Worker_WID><xsl:value-of select="current-group()[position()=last()]/Worker_WID"/></Worker_WID>
                    <Worker_ID><xsl:value-of select="current-group()[position()=last()]/Worker_ID"/></Worker_ID>
                    <Worker_Name><xsl:value-of select="current-group()[position()=last()]/Worker_Name"/></Worker_Name>
                    <Terminated><xsl:value-of select="current-group()[position()=last()]/Terminated"/></Terminated>
                    <Region><xsl:value-of select="current-group()[position()=last()]/Region"/></Region>
                    <Contract_Type><xsl:value-of select="current-group()[position()=last()]/Contract_Type"/></Contract_Type>
                    <Contract_Start_Date><xsl:value-of select="current-group()[position()=last()]/Contract_Start_Date"/></Contract_Start_Date>
                    <Contract_End_Date><xsl:value-of select="current-group()[position()=last()]/Contract_End_Date"/></Contract_End_Date>
                    <PayRate><xsl:value-of select="current-group()[position()=last()]/PayRate"/></PayRate>
                    <Position><xsl:value-of select="current-group()[position()=last()]/Position"/></Position>
                    <Effective_Date><xsl:value-of select="current-group()[position()=last()]/Effective_Date"/></Effective_Date>
                    <New_Effective_Date><xsl:value-of select="current-group()[position()=last()]/New_Effective_Date"/></New_Effective_Date>
                    <Comp_Step_Ref><xsl:value-of select="current-group()[position()=last()]/Comp_Step_Ref"/></Comp_Step_Ref>
                    <Grade><xsl:value-of select="current-group()[position()=last()]/Grade"/></Grade>
                    <Step><xsl:value-of select="current-group()[position()=last()]/Step"/></Step>
                    <Duty_Station><xsl:value-of select="current-group()[position()=last()]/Duty_Station"/></Duty_Station>
                    <Duty_Station_ID><xsl:value-of select="current-group()[position()=last()]/Duty_Station_ID"/></Duty_Station_ID>
                    <Duty_Station_Country><xsl:value-of select="current-group()[position()=last()]/Duty_Station_Country"/></Duty_Station_Country>
                    <Comp_Plan_ID><xsl:value-of select="current-group()[position()=last()]/Comp_Plan_ID"/></Comp_Plan_ID>
                    <Comp_Plan_Name><xsl:value-of select="current-group()[position()=last()]/Comp_Plan_Name"/></Comp_Plan_Name>
                    <Last_Duty_Station><xsl:value-of select="current-group()[position()=last()]/Last_Duty_Station"/></Last_Duty_Station>                    
                    <Last_Comp_Step><xsl:value-of select="current-group()[position()=last()]/Last_Comp_Step"/></Last_Comp_Step>
                    <Last_Comp_Event_Eff_Date><xsl:value-of select="current-group()[position()=last()]/Last_Comp_Event_Eff_Date"/></Last_Comp_Event_Eff_Date>
                    <In_Progress><xsl:value-of select="current-group()[position()=last()]/In_Progress"/></In_Progress>
                    <In_Progress_Eff_Date><xsl:value-of select="current-group()[position()=last()]/In_Progress_Eff_Date"/></In_Progress_Eff_Date>
                </row>
            </xsl:for-each-group>
            <xsl:for-each-group select="$record[In_Progress_Eff_Date!='']" group-by="concat(Worker_ID, In_Progress_Eff_Date)">
                <row>
                    <Worker_WID><xsl:value-of select="current-group()[position()=last()]/Worker_WID"/></Worker_WID>
                    <Worker_ID><xsl:value-of select="current-group()[position()=last()]/Worker_ID"/></Worker_ID>
                    <Worker_Name><xsl:value-of select="current-group()[position()=last()]/Worker_Name"/></Worker_Name>
                    <Terminated><xsl:value-of select="current-group()[position()=last()]/Terminated"/></Terminated>
                    <Region><xsl:value-of select="current-group()[position()=last()]/Region"/></Region>
                    <Contract_Type><xsl:value-of select="current-group()[position()=last()]/Contract_Type"/></Contract_Type>
                    <Contract_Start_Date><xsl:value-of select="current-group()[position()=last()]/Contract_Start_Date"/></Contract_Start_Date>
                    <Contract_End_Date><xsl:value-of select="current-group()[position()=last()]/Contract_End_Date"/></Contract_End_Date>
                    <PayRate><xsl:value-of select="current-group()[position()=last()]/PayRate"/></PayRate>
                    <Position><xsl:value-of select="current-group()[position()=last()]/Position"/></Position>
                    <Effective_Date><xsl:value-of select="current-group()[position()=last()]/Effective_Date"/></Effective_Date>
                    <New_Effective_Date><xsl:value-of select="current-group()[position()=last()]/New_Effective_Date"/></New_Effective_Date>
                    <Comp_Step_Ref><xsl:value-of select="current-group()[position()=last()]/Comp_Step_Ref"/></Comp_Step_Ref>
                    <Grade><xsl:value-of select="current-group()[position()=last()]/Grade"/></Grade>
                    <Step><xsl:value-of select="current-group()[position()=last()]/Step"/></Step>
                    <Duty_Station><xsl:value-of select="current-group()[position()=last()]/Duty_Station"/></Duty_Station>
                    <Duty_Station_ID><xsl:value-of select="current-group()[position()=last()]/Duty_Station_ID"/></Duty_Station_ID>
                    <Duty_Station_Country><xsl:value-of select="current-group()[position()=last()]/Duty_Station_Country"/></Duty_Station_Country>
                    <Comp_Plan_ID><xsl:value-of select="current-group()[position()=last()]/Comp_Plan_ID"/></Comp_Plan_ID>
                    <Comp_Plan_Name><xsl:value-of select="current-group()[position()=last()]/Comp_Plan_Name"/></Comp_Plan_Name>
                    <Last_Duty_Station><xsl:value-of select="current-group()[position()=last()]/Last_Duty_Station"/></Last_Duty_Station>                    
                    <Last_Comp_Step><xsl:value-of select="current-group()[position()=last()]/Last_Comp_Step"/></Last_Comp_Step>
                    <Last_Comp_Event_Eff_Date><xsl:value-of select="current-group()[position()=last()]/Last_Comp_Event_Eff_Date"/></Last_Comp_Event_Eff_Date>
                    <In_Progress><xsl:value-of select="current-group()[position()=last()]/In_Progress"/></In_Progress>
                    <In_Progress_Eff_Date><xsl:value-of select="current-group()[position()=last()]/In_Progress_Eff_Date"/></In_Progress_Eff_Date>
                </row>
            </xsl:for-each-group>
        </root>
    </xsl:template>
</xsl:stylesheet>
