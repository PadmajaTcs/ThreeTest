<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" exclude-result-prefixes="xs" version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    
    <xsl:param name="effectiveDate"/>
    
    <xsl:param name="postAdjustmentPlansList"/>
    <xsl:param name="testPostAdjustmentPlansList"/>
    
    <xsl:template match="/">
        <env:Envelope
            xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Get_Compensation_Plans_Request
                    xmlns:wd="urn:com.workday/bsvc"
                    wd:version="v41.0">
                    <wd:Response_Filter>
		                <wd:As_Of_Effective_Date>{$effectiveDate}</wd:As_Of_Effective_Date>
		            </wd:Response_Filter>
                    <wd:Request_References>

                        <xsl:for-each select="tokenize($postAdjustmentPlansList, ',')">
                            <wd:Compensation_Plan_Reference>
                                <wd:ID wd:type="Compensation_Plan_ID">{.}</wd:ID>
                            </wd:Compensation_Plan_Reference>
                        </xsl:for-each>
                        
                        <xsl:for-each select="tokenize($testPostAdjustmentPlansList, ',')">
                            <wd:Compensation_Plan_Reference>
                                <wd:ID wd:type="Compensation_Plan_ID">{.}</wd:ID>
                            </wd:Compensation_Plan_Reference>
                        </xsl:for-each>
                    </wd:Request_References>
                    <wd:Response_Group>
                        <wd:Include_Reference>true</wd:Include_Reference>
                    </wd:Response_Group>
                </wd:Get_Compensation_Plans_Request>
            </env:Body>
        </env:Envelope>
        
    </xsl:template>
</xsl:stylesheet>
