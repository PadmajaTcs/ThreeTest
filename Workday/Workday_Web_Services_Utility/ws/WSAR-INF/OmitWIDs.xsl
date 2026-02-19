<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:jc="urn:com.workday/JournalConnector" xmlns:this="urn:this"
    exclude-result-prefixes="xs map this wd" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>

    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    <xsl:param name="p.SubmitOperation"/>

    <!-- Ship to address only returns the WID on the Get_Purchase_Orders response in the get when omitting WIDs should exclude this node entirely -->
    <xsl:template
        match="wd:Ship_To_Address_Data[$p.SubmitOperation = 'Submit_Purchase_Order_Request']"/>
    
    <xsl:template match="wd:Ship-To_Address_Reference [$p.SubmitOperation='Submit_Requisition_Request']">
        <xsl:copy-of select="."/>
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type = 'WID']"/>

</xsl:stylesheet>
