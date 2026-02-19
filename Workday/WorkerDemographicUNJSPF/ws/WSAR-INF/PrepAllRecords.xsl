<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
    xmlns:ws="urn:com.workday/workersync"
    xmlns:etv="urn:com.workday/etv"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue"
    xmlns:hr='http://datacollection.unjspf.org/hr-common-orcl-1.0'
    exclude-result-prefixes="xs xd ws etv is tv" version="2.0">
    
    <xsl:output omit-xml-declaration="yes" indent="yes" method="xml" />
    
    <xsl:param name="attr_Reporting_Code" />
    <xsl:param name="attr_Org_Header_Reference" />
    <xsl:param name="dataMarshalled" />
    
    <xsl:template match="/">
        
        <hr:Payload>
            <hr:payloadHeader>
                <hr:orgReportingCode><xsl:value-of select="$attr_Reporting_Code"/></hr:orgReportingCode>
                <hr:dataMarshalled><xsl:value-of select="$dataMarshalled"/></hr:dataMarshalled>
                <hr:reportingOrgHeaderReferenceNum><xsl:value-of select="$attr_Org_Header_Reference"/></hr:reportingOrgHeaderReferenceNum>
            </hr:payloadHeader>            
            <xsl:for-each select="root/hr:insertNewStaffMember">
            	<xsl:copy-of select="." />
            </xsl:for-each> 
            <xsl:for-each select="root/hr:updateExistingStaffMember">
            	<xsl:copy-of select="." />
            </xsl:for-each>
        </hr:Payload>                     
        
    </xsl:template>
    
</xsl:stylesheet>



