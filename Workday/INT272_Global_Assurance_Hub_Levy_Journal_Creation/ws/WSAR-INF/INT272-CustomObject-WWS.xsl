<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
	xmlns:wd="urn:com.workday/bsvc" version="2.0">

	<xsl:output method="xml" indent="yes" />

	<xsl:param name="attr.ws.version" />
	
	


	<xsl:template match="/wd:Report_Entry">

		<env:Envelope
			xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
			xmlns:xs="http://www.w3.org/2001/XMLSchema"
			xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">

			<env:Body>

				 <wd:Put_Requisition_Line_Additional_Data_Request
            xmlns:wd="urn:com.workday/bsvc"
            wd:version="{$attr.ws.version}">
         
            	<xsl:variable name = "seq.no">
				<xsl:value-of select="wd:GAH_Record_Sequence"/>
				</xsl:variable>
					<xsl:variable name = "currency">
					<xsl:value-of select="wd:Currency/wd:ID[@wd:type='Currency_ID']"/>
					</xsl:variable>

 <xsl:variable name="amount" select="wd:GAH_Base_Amount"/>
        <xsl:variable name="percentage" select="wd:GAH__"/>
        <xsl:variable name="result" select="($amount * $percentage) div 100"/>
        <xsl:variable name="formattedResult" select="format-number($result, '0.00')"/>
        <xsl:variable name="date" select="wd:GAH_Accounting_Date"/>
<xsl:variable name="formatteddate" select="format-date($date,'[Y0001]-[M01]-[D01]')"/>
            <wd:Requisition_Line_Additional_Data>
                <wd:Requisition_Line_Reference>
                    <wd:ID wd:type="Requisition_Line_ID"><xsl:value-of select="wd:Requisition_Line/wd:ID[@wd:type='Requisition_Line_ID']"/></wd:ID>
                </wd:Requisition_Line_Reference>
                <wd:Business_Object_Additional_Data>
                <custom:GAH_Record
                            xmlns:custom="urn:com.workday/tenants/who9/data/custom"
                            wd:Descriptor="{$seq.no}">
                            <custom:GAH_Amount_Change_Event><xsl:value-of select="wd:GAH_Amount_Change_Event"/></custom:GAH_Amount_Change_Event>
                            <custom:GAH_Levy_Amount custom:Currency_ID="{$currency}"><xsl:value-of select="$formattedResult"/></custom:GAH_Levy_Amount>
                            <custom:GAH_Levy_Percentage><xsl:value-of select="$percentage"/></custom:GAH_Levy_Percentage>
                            <custom:Requisition_Line_Amount custom:Currency_ID="{$currency}"><xsl:value-of select="$amount"/></custom:Requisition_Line_Amount>
                            <custom:GAH_Journal_ID><xsl:value-of select="wd:GAH_Journal_ID"/></custom:GAH_Journal_ID>
                            <custom:GAH_Accounting_Date><xsl:value-of select="$formatteddate"/></custom:GAH_Accounting_Date>
                            <custom:GAH_Record_Sequence><xsl:value-of select="$seq.no"/></custom:GAH_Record_Sequence>
                        </custom:GAH_Record></wd:Business_Object_Additional_Data>
            </wd:Requisition_Line_Additional_Data>
          
        </wd:Put_Requisition_Line_Additional_Data_Request>

			</env:Body>

		</env:Envelope>

	</xsl:template>
</xsl:stylesheet>
