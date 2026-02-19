<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    version="1.0"
    xmlns:wd="urn:com.workday.report/CR_INT343_Purchase_Orders"
    exclude-result-prefixes="wd">
    
    <!-- Match the root element of the input XML -->
    <xsl:template match="/wd:Report_Data">
        <root>
            <!-- Select the PR_WID element within the Order_Requisitions_group and remove its namespace prefix -->
            <PR_WID>
                <xsl:value-of select="wd:Report_Entry/wd:PR_WID"/>
            </PR_WID>
            
            <PO>
            <xsl:for-each select="//wd:Purchase_Orders_group">
            	<PO_WID>
               	 <xsl:value-of select="wd:PO_WID"/>
            	</PO_WID>
            </xsl:for-each>
            </PO>
            
        </root>
    </xsl:template>
    
</xsl:stylesheet>