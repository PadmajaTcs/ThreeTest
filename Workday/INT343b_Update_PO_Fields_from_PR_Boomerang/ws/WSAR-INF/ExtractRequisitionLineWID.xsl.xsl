<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
                version="1.0"
                xmlns:wd="urn:com.workday.report/CR_INT343_Purchase_Order"
                exclude-result-prefixes="wd">

    <xsl:template match="/">
        <root>
            <xsl:for-each select="//wd:Purchase_Order_Line_group">
            <row>
	            <PR_Line_WID>
	                <xsl:value-of select="wd:PR_Line_WID/wd:ID[@wd:type='WID']"/>
	            </PR_Line_WID>
	            <PO_Line_WID>
	                <xsl:value-of select="wd:PO_Line_WID/wd:ID[@wd:type='WID']"/>
	            </PO_Line_WID>
	            <PO_Line_Number>
	                <xsl:value-of select="wd:PO_Line_Number"/>
	            </PO_Line_Number>
	        </row>
            </xsl:for-each>
        </root>
    </xsl:template>

</xsl:stylesheet>
