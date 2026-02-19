<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs"
     xmlns:wd="urn:com.workday.report/bsvc"
    version="2.0">
   <xsl:output method="xml" indent="yes"/>
    
    
    <!-- template for the document element -->
    <xsl:template match="root">
        
        <wd:Report_Data>
            <xsl:copy-of select="node()"/>
            
        </wd:Report_Data> 
         
    </xsl:template>
</xsl:stylesheet>