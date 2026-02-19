<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xsd"
    version="3.0">
    
   <xsl:template match="wd:Accounting_Journal_Data">
        <xsl:param name="lookup" as="item()?"/>
        
        <wd:Messages>
             <xsl:apply-templates select="key('lookupKey', '0', $lookup)"/>
              
          <xsl:apply-templates select="wd:Journal_Entry_Line_Replacement_Data">
              <xsl:with-param name="lookup" select="$lookup"/>
          </xsl:apply-templates>
              
        </wd:Messages>
    </xsl:template>
    
    
    <xsl:template match="wd:Journal_Entry_Line_Replacement_Data">
        <xsl:param name="lookup" as="item()?"/>
        <xsl:if test="$lookup">
            <xsl:apply-templates select="key('lookupKey', xsd:string(position()), $lookup)">
                <xsl:with-param name="requestRecord" select="copy-of()"/>
            </xsl:apply-templates>
        </xsl:if>
    </xsl:template>
    
    <xsl:template match="wd:Import_Process_Message_Data">
        <xsl:param name="requestRecord" as="item()?"/>
        
        <wd:Message>
            <xsl:copy-of select="*" copy-namespaces="no"/>
            <wd:Request_Data>
                <xsl:copy-of select="$requestRecord"/>
            </wd:Request_Data>
        </wd:Message>
    </xsl:template>
   
</xsl:stylesheet>
