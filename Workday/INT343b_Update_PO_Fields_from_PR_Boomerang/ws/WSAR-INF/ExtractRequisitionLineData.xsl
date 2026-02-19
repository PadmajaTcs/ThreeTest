<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">

<xsl:output method="xml" indent="yes"/>

<xsl:template match="/">
    <root>
        <requisition_line_reference_count>
            <xsl:value-of select="count(/env:Envelope/env:Body/wd:Get_Purchase_Orders_Response/wd:Response_Data/wd:Purchase_Order/wd:Purchase_Order_Data/wd:Service_Line_Data/wd:Requisition_Line_Reference)"/>
        </requisition_line_reference_count>

    	<details>
        	<xsl:apply-templates select="/env:Envelope/env:Body/wd:Get_Purchase_Orders_Response/wd:Response_Data/wd:Purchase_Order/wd:Purchase_Order_Data/wd:Service_Line_Data"/>
        </details>
        
    </root>
</xsl:template>

<xsl:template match="wd:Service_Line_Data">
        <xsl:copy-of select="wd:Requisition_Line_Reference"/>
</xsl:template>


</xsl:stylesheet>
