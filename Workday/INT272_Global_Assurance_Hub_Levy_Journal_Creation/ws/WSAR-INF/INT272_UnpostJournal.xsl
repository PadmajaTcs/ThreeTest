<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
    
    <xsl:output indent="yes" method="xml"/>
    
    <xsl:param name="attr.ws.version"/>
   
  
    
    
    <xsl:template match="/">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
               <wd:Unpost-Reverse_Accounting_Journal_Request
            xmlns:wd="urn:com.workday/bsvc"
            wd:version="{$attr.ws.version}">
            <wd:Accounting_Journal_Reference>
                <wd:ID wd:type="Accounting_Journal_ID"><xsl:value-of select="/wd:Report_Data/wd:Report_Entry[1]/wd:GAH_Journal_ID_to_be_reversed[1]"/></wd:ID>
            </wd:Accounting_Journal_Reference>
            <wd:Financials_Business_Process_Parameters>
                <wd:Auto_Complete>true</wd:Auto_Complete>
            </wd:Financials_Business_Process_Parameters>
        </wd:Unpost-Reverse_Accounting_Journal_Request>
            </env:Body>
        </env:Envelope>
        
    </xsl:template>
</xsl:stylesheet>
