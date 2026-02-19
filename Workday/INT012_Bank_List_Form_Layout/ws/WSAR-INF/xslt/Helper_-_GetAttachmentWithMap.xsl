<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
   
    <xsl:param name="inAttachmentServiceName"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output omit-xml-declaration="yes"  media-type="text/plain"/>
   
    <xsl:template match="wd:Integration_Service_Data">
          <xsl:value-of select="copy-of()[wd:Integration_Service_Reference/wd:ID[@wd:type='Integration_Service_Name']=$inAttachmentServiceName]/wd:Integration_Attachment_Service_Data/wd:Attachment_Data/wd:File/text()" />
    </xsl:template>
   
  
</xsl:stylesheet>
