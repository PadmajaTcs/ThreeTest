<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:meta="metadata" xmlns:r1="urn:com.workday.report/INT291_-_Currency_Rates"
    xmlns:r2="urn:com.workday.report/INT291_-_Unmatched_Purchase_Orders"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is wd meta r1 r2" version="3.0">

    <xsl:output indent="yes"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>

    <xsl:param name="ia.Version"/>
    <xsl:param name="ia.JournalSource"/>

    <xsl:template match="File">
        <File>
            <!-- Loop through xmls -->
            <xsl:iterate select="*">
                <xsl:param name="Rates" as="element()?"/>

                <xsl:choose>

                    <!-- Processing getting Exchange Rates-->
                    <xsl:when test="self::r1:Report_Data">
                        <xsl:next-iteration>
                            <xsl:with-param name="Rates">
                                <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>

                    <!-- Processing CCW response with dependents variable -->
                    <xsl:when test="self::r2:Report_Data">
                        <xsl:apply-templates select="*/copy-of()" mode="in-memory">
                            <xsl:with-param name="Rates" select="$Rates"/>
                        </xsl:apply-templates>
                    </xsl:when>

                </xsl:choose>

            </xsl:iterate>
        </File>
    </xsl:template>

    <!-- Saving Exchange Rates in variable -->
    <xsl:template match="r1:Report_Data" mode="in-memory">
        <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
    </xsl:template>

    <!-- Saving Exchange rate for above Templates -->
    <xsl:template match="r1:Report_Entry" mode="in-memory">
        <r1:Report_Entry>
            <r1:Source_Currency>
                <xsl:value-of select="r1:Source_Currency/r1:ID[@r1:type = 'Currency_ID']"/>
            </r1:Source_Currency>
            <r1:Target_Currency>
                <xsl:value-of select="r1:Target_Currency/r1:ID[@r1:type = 'Currency_ID']"/>
            </r1:Target_Currency>
            <r1:Currency_Rate>
                <xsl:value-of select="r1:Currency_Rate"/>
            </r1:Currency_Rate>
        </r1:Report_Entry>
    </xsl:template>

    <!-- Saving Exchange rates in variable -->
    <xsl:template match="r2:Report_Entry" mode="in-memory">
        <xsl:param name="Rates"/>

        <xsl:param name="LineTransCur" select="r2:Currency/r2:ID[@r2:type = 'Currency_ID']"/>
        <xsl:param name="LineBaseCur" select="r2:Company_Currency/r2:ID[@r2:type = 'Currency_ID']"/>
        <xsl:param name="LineRate"
            select="xs:decimal(r2:Obligation_Amount_Remaining div r2:Remaining_Uninvoiced)"/>

        <xsl:param name="RateForLine"
            select="$Rates/r1:Report_Entry[r1:Source_Currency = $LineTransCur and r1:Target_Currency = $LineBaseCur]"/>

        <meta:ProcessJournals>

            <wd:Unpost-Reverse_Accounting_Journal_Request xmlns:wd="urn:com.workday/bsvc"
                wd:version="{$ia.Version}">
                <wd:Accounting_Journal_Reference>
                    <wd:ID wd:type="WID">string</wd:ID>
                </wd:Accounting_Journal_Reference>
            </wd:Unpost-Reverse_Accounting_Journal_Request>

            <meta:JournalID>
                <!-- journal to unpost -->
            </meta:JournalID>

            <wd:Submit_Accounting_Journal_Request xmlns:wd="urn:com.workday/bsvc"
                wd:Add_Only="false" wd:version="{$ia.Version}">
                <wd:Business_Process_Parameters>
                    <wd:Auto_Complete>true</wd:Auto_Complete>
                    <!--<wd:Comment_Data>
                        <wd:Comment>string</wd:Comment>
                    </wd:Comment_Data>-->
                </wd:Business_Process_Parameters>
                <wd:Accounting_Journal_Data>
                    <wd:Submit>true</wd:Submit>
                    <wd:Journal_Source_Reference>
                        <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.JournalSource"/>
                        </wd:ID>
                    </wd:Journal_Source_Reference>
                    <SomePayload/>
                </wd:Accounting_Journal_Data>
            </wd:Submit_Accounting_Journal_Request>

            <!-- Put your transformed submit journal web service -->

            <meta:LineTransCur>
                <xsl:value-of select="$LineTransCur"/>
            </meta:LineTransCur>
            <meta:LineBaseCur>
                <xsl:value-of select="$LineBaseCur"/>
            </meta:LineBaseCur>
            <meta:LineRate>
                <xsl:value-of select="$LineRate"/>
            </meta:LineRate>
            <meta:Currency_Rate>
                <xsl:value-of select="$RateForLine/r1:Currency_Rate"/>
            </meta:Currency_Rate>
            <meta:ExchangeDifference>
                <xsl:value-of select="boolean($LineRate != $RateForLine/r1:Currency_Rate)"/>
            </meta:ExchangeDifference>

        </meta:ProcessJournals>

    </xsl:template>


</xsl:stylesheet>
