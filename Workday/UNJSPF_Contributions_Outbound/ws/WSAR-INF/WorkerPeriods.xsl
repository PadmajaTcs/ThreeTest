<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:pr1="urn:com.WorkerPeriods"
    xmlns:r1="urn:com.workday.report/INT145_Pay_Calculation_Results_for_Worker"
    exclude-result-prefixes="xs r1" version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:output indent="yes"/>
    
    <!-- ********************************************************************** -->
    <!-- WorkerPeriods.xsl                                                      -->
    <!-- Expected payload: Payroll and Retro lines and summary lines            -->
    <!--    based on worker and period/subperiod                                -->
    <!-- Expected behavior:                                                     -->
    <!-- Aggregates payroll and retro lines based on worker and subperiods      -->
    <!--    and assigns the currency, exchange rate, salary info                -->
    <!--    based on a line with the same dates where such info is present      -->
    <!-- ********************************************************************** -->
    
    <xsl:template match="r1:Rpt">
        <pr1:RptData>
            <xsl:apply-templates select="r1:Report_Entry/copy-of()" mode="in-memory"/>
        </pr1:RptData>
    </xsl:template>
    
    <xsl:template match="r1:Report_Entry" mode="in-memory">
        <xsl:param name="Worker" select="r1:staffMemberHeader/r1:orgStaffID"/>
        <pr1:Worker>
            <pr1:orgStaffID>
                <xsl:value-of select="$Worker"/>
            </pr1:orgStaffID>
            <pr1:pensionNumber>
                <xsl:value-of select="r1:staffMemberHeader/r1:pensionNumber"/>
            </pr1:pensionNumber>
            <pr1:firstName>
                <xsl:value-of select="r1:staffMemberHeader/r1:firstName"/>
            </pr1:firstName>
            <pr1:lastName>
                <xsl:value-of select="r1:staffMemberHeader/r1:lastName"/>
            </pr1:lastName>
            <pr1:birthDate>
                <xsl:value-of select="format-date(r1:staffMemberHeader/r1:birthDate, '[Y0001]-[M01]-[D01]')"/>
            </pr1:birthDate>
            
            <xsl:for-each-group select="r1:pay_Result_Line" group-by="r1:effectiveStartDate">
                <xsl:for-each-group select="current-group()" group-by="r1:effectiveEndDate">
                    <pr1:Pay>
                        <pr1:payStart>
                            <xsl:value-of select="r1:effectiveStartDate"/>
                        </pr1:payStart>
                        <pr1:payEnd>
                            <xsl:value-of select="r1:effectiveEndDate"/>
                        </pr1:payEnd>
                        <pr1:category>
                            <xsl:value-of select="current-group()[1]/r1:category"/>
                        </pr1:category>
                        <pr1:grade>
                            <xsl:value-of select="current-group()[1]/r1:grade"/>
                        </pr1:grade>
                        <pr1:step>
                            <xsl:value-of select="current-group()[1]/r1:step"/>
                        </pr1:step>
                        <pr1:partTimePct>
                            <xsl:value-of select="abs(current-group()[1]/r1:partTimePct)"/>
                        </pr1:partTimePct>
                        <pr1:CurCode>
                            <xsl:value-of select="abs(current-group()[r1:Currency_Code!=''][1]/r1:Currency_Code)"/>
                        </pr1:CurCode>
                        <pr1:XRate>
                            <xsl:value-of select="abs(current-group()[r1:exchangeRate!=''][1]/r1:exchangeRate)"/>
                        </pr1:XRate>
                    </pr1:Pay>
                </xsl:for-each-group>
            </xsl:for-each-group>
            
            <!-- need example -->
            <xsl:for-each-group select="r1:retro_Result_Line" group-by="r1:effectiveStartDate">
                <xsl:for-each-group select="current-group()" group-by="r1:effectiveEndDate">
                    <pr1:Retro>
                        <!-- This is necessary because subperiods fully reverse in payroll result lines and show the sub periods automatically therefore there's no need to look at retro lines. -->
                        <pr1:FullReversal>
                            <xsl:value-of select="r1:ret_IsSubPeriod"/>
                        </pr1:FullReversal>
                        <pr1:retroStart>
                            <xsl:value-of select="r1:effectiveStartDate"/>
                        </pr1:retroStart>
                        <pr1:retroEnd>
                            <xsl:value-of select="r1:effectiveEndDate"/>
                        </pr1:retroEnd>
                        <pr1:ret_category>
                            <xsl:value-of select="current-group()[1]/r1:category"/>
                        </pr1:ret_category>
                        <pr1:ret_grade>
                            <xsl:value-of select="current-group()[1]/r1:grade"/>
                        </pr1:ret_grade>
                        <pr1:ret_step>
                            <xsl:value-of select="current-group()[1]/r1:step"/>
                        </pr1:ret_step>
                        <pr1:ret_partTimePct>
                            <xsl:value-of select="current-group()[1]/r1:partTimePct"/>
                        </pr1:ret_partTimePct>
                        <pr1:ret_CurCode>
                            <xsl:value-of select="abs(current-group()[r1:Currency_Code!=''][1]/r1:Currency_Code)"/>
                        </pr1:ret_CurCode>
                        <pr1:ret_XRate>
                            <xsl:value-of select="abs(current-group()[r1:exchangeRate!=''][1]/r1:exchangeRate)"/>
                        </pr1:ret_XRate>
                    </pr1:Retro>
                </xsl:for-each-group>
            </xsl:for-each-group>
        </pr1:Worker>
    </xsl:template>
    
    
</xsl:stylesheet>
