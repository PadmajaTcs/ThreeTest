<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs"
    version="3.0" expand-text="yes">

    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>

    <xsl:param name="CompensationChangeReason"/>

    <xsl:template match="Updates">
        <Requests>
            <xsl:apply-templates/>
        </Requests>
    </xsl:template>

    <xsl:template match="Worker">
        <xsl:variable name="WorkerID" select="Employee/ID"/>
        <xsl:variable name="PositionID" select="Position/ID"/>

        <xsl:for-each-group select="Plan/*/UpdateDate" group-by=".">
            <Request>

                        <wd:Request_Compensation_Change_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v42.0">
                            <wd:Business_Process_Parameters>
                                <wd:Auto_Complete>true</wd:Auto_Complete>
                                <wd:Run_Now>true</wd:Run_Now>
                                <wd:Discard_On_Exit_Validation_Error>true</wd:Discard_On_Exit_Validation_Error>
                            </wd:Business_Process_Parameters>
                            <wd:Request_Compensation_Change_Data>
                                <wd:Employee_Reference>
                                    <wd:ID wd:type="Employee_ID">{$WorkerID}</wd:ID>
                                </wd:Employee_Reference>
                                <wd:Position_Reference>
                                    <wd:ID wd:type="WID">{$PositionID}</wd:ID>
                                </wd:Position_Reference>
                                <wd:Compensation_Change_Date>{current-grouping-key()}</wd:Compensation_Change_Date>
                                <wd:Compensation_Change_Data>
                                    <wd:Reason_Reference>
                                        <wd:ID wd:type="General_Event_Subcategory_ID">{$CompensationChangeReason}</wd:ID>
                                    </wd:Reason_Reference>
                                </wd:Compensation_Change_Data>
                            </wd:Request_Compensation_Change_Data>
                        </wd:Request_Compensation_Change_Request>


            </Request>
        </xsl:for-each-group>

    </xsl:template>

</xsl:stylesheet>
