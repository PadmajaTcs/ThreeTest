<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:ws="urn:com.workday/workersync"
    xmlns:meta="metadata" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" version="3.0">

    <xsl:output indent="no"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>

    <xsl:param name="ia.Version"/>
    <xsl:param name="p.EffDate"/>
    <xsl:param name="p.EntMoment"/>
    <xsl:param name="p.IntSystemWID"/>

    <xsl:template match="meta:Workers_Log">

        <wd:Get_Workers_Request xmlns:wd="urn:com.workday/bsvc" wd:version="{$ia.Version}">
            <wd:Request_References wd:Skip_Non_Existing_Instances="true">

                <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>

            </wd:Request_References>
            <wd:Request_Criteria>
                <wd:Field_And_Parameter_Criteria_Data>
                    <wd:Provider_Reference>
                        <wd:ID wd:type="WID">
                            <xsl:value-of select="$p.IntSystemWID"/>
                        </wd:ID>
                    </wd:Provider_Reference>
                </wd:Field_And_Parameter_Criteria_Data>
            </wd:Request_Criteria>
            <wd:Response_Filter>
                <wd:As_Of_Effective_Date>
                    <xsl:value-of select="$p.EffDate"/>
                </wd:As_Of_Effective_Date>
                <wd:As_Of_Entry_DateTime>
                    <xsl:value-of select="$p.EntMoment"/>
                </wd:As_Of_Entry_DateTime>
                <wd:Page>1</wd:Page>
            </wd:Response_Filter>
            <wd:Response_Group>
                <wd:Include_Reference>true</wd:Include_Reference>
                <wd:Include_Compensation>true</wd:Include_Compensation>
                <wd:Include_Organizations>true</wd:Include_Organizations>
                <wd:Include_Related_Persons>true</wd:Include_Related_Persons>
            </wd:Response_Group>
        </wd:Get_Workers_Request>

    </xsl:template>


    <xsl:template match="meta:worker[meta:MsgType = 'INFO']" mode="in-memory">

        <xsl:variable name="EmplType" select="meta:EmplType"/>

        <wd:Worker_Reference>
            <wd:ID wd:type="{$EmplType}">
                <xsl:value-of select="ws:Worker/ws:Summary/ws:Employee_ID"/>
            </wd:ID>
        </wd:Worker_Reference>

    </xsl:template>


</xsl:stylesheet>
