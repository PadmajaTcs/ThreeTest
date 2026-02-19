<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc" version="3.0">
    
    <xsl:param name="p.web.service.version"/>
    <xsl:param name="getAllIntSys" select="false()"/>
    
    <xsl:output method="xml" indent="yes" />
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        
        <wd:Get_Integration_Service_Attachments_Request>
                  <wd:Request_References>
                    <xsl:apply-templates/>               
                </wd:Request_References>
        </wd:Get_Integration_Service_Attachments_Request>     
    </xsl:template>
    
  
    
    <xsl:template match="wd:Attachment_Data/wd:File_ID">
        <wd:Integration_Service_Attachment_Reference>
            <wd:ID wd:type="File_ID"><xsl:value-of select="."/></wd:ID>
        </wd:Integration_Service_Attachment_Reference>
    </xsl:template>
</xsl:stylesheet>
