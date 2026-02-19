<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" version="3.0">
    
    <xsl:param name="p.web.service.version"/>
   
    <xsl:output method="xml" indent="no"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
 
    
    <xsl:template match="/">
      
                <wd:Get_PGP_Public_Keys_Request>
                   
                    <wd:Request_References>
                    	<xsl:apply-templates/>
                  
                    </wd:Request_References>
                    
                </wd:Get_PGP_Public_Keys_Request>
         
    </xsl:template>
    
    <xsl:template match="wd:PGP_Encryption_Settings_Data">
     <wd:PGP_Public_Key_Reference>
         <!--<xsl:apply-templates select="copy-of()" mode="in-memory"/>-->
         <xsl:copy-of select="copy-of()/wd:Certificate_Reference/wd:ID[@wd:type='Certificate_ID']"/>
     </wd:PGP_Public_Key_Reference>
    
    </xsl:template>
  
</xsl:stylesheet>
