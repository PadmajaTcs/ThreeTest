<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">

<xsl:output method="xml" indent="yes"/>

<xsl:template match="/">
    <root>
        <ServiceLineDataCount>
            <xsl:value-of select="count(/env:Envelope/env:Body/wd:Get_Requisitions_Response/wd:Response_Data/wd:Requisition/wd:Requisition_data/wd:Service_Request_Line_Data)"/>
        </ServiceLineDataCount>
        <ItemLineDataCount>
            <xsl:value-of select="count(/env:Envelope/env:Body/wd:Get_Requisitions_Response/wd:Response_Data/wd:Requisition/wd:Requisition_data/wd:Item_Request_Line_Data)"/>
        </ItemLineDataCount>
    </root>
</xsl:template>

</xsl:stylesheet>