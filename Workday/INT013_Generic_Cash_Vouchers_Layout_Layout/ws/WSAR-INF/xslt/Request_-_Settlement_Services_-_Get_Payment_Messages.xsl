<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="2.0">

    <xsl:output indent="yes"/>

    <xsl:param name="PaymentMessageID"/>

    <xsl:template match="/">

        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
            <env:Body>
                <wd:Get_Payment_Messages_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v39.0">
                    <wd:Request_References>
                        <wd:Payment_Message_Reference>
                            <wd:ID wd:type="Payment_Message_ID">
                                <xsl:value-of select="$PaymentMessageID"/>
                            </wd:ID>
                        </wd:Payment_Message_Reference>
                    </wd:Request_References>
                    <wd:Response_Filter>
                        <wd:Page>1</wd:Page>
                        <wd:Count>1</wd:Count>
                    </wd:Response_Filter>
                    <wd:Response_Group>
                        <wd:Include_Reference>true</wd:Include_Reference>
                        <wd:Include_Payment_Data>true</wd:Include_Payment_Data>
                        <wd:Include_Payroll_Remittance_Data>true</wd:Include_Payroll_Remittance_Data>
                    </wd:Response_Group>
                </wd:Get_Payment_Messages_Request>
            </env:Body>
        </env:Envelope>

    </xsl:template>
</xsl:stylesheet>
