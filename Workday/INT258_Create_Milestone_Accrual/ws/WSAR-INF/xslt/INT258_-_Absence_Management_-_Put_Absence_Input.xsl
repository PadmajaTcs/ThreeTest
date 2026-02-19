<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="2.0">

    <xsl:output indent="yes"/>
    
    <xsl:param name="EmployeeID" />
    <xsl:param name="AccrualType" />
	<xsl:param name="NextMilestoneDate" />

    <xsl:template match="/">

        <xsl:variable name="currentDate" select="format-date(current-date(), '[Y0001]-[M01]-[D01]')"/>
        <xsl:variable name="startPeriodDate"
            select="format-date(current-date(), '[Y0001]-[M01]-01')"/>
        <xsl:variable name="endPeriodDate"
            select="xs:date($startPeriodDate) + xs:yearMonthDuration('P1M') - xs:dayTimeDuration('P1D')
            "/>

        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Put_Absence_Input_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v39.0">
                    <wd:Absence_Input_Data>
                        <wd:Worker_Reference>
                            <wd:ID wd:type="Employee_ID">
                            	<xsl:value-of select="$EmployeeID"/>
                            </wd:ID>
                        </wd:Worker_Reference>

                        <wd:Absence_Component_Reference>
                            <wd:ID wd:type="Accrual_Code">
                                <xsl:value-of select="$AccrualType"/>
                            </wd:ID>
                        </wd:Absence_Component_Reference>

                        <wd:Start_Date>
                            <xsl:value-of select="$startPeriodDate"/>
                        </wd:Start_Date>
                        <wd:End_Date>
                            <xsl:value-of select="$endPeriodDate"/>
                        </wd:End_Date>
                        <wd:Reference_Date>
                            <xsl:value-of select="$currentDate"/>
                        </wd:Reference_Date>
                        
                        <wd:Hours>1</wd:Hours>
                        <wd:Adjustment>true</wd:Adjustment>
                        
                        <wd:Comment>
                            <xsl:value-of
                                select="concat('NSA Date = ', $NextMilestoneDate)"
                            />
                        </wd:Comment>
                    </wd:Absence_Input_Data>
                </wd:Put_Absence_Input_Request>
            </env:Body>
        </env:Envelope>

    </xsl:template>
</xsl:stylesheet>
