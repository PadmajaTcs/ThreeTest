<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
                version="1.0"
                xmlns:wd="urn:com.workday.report/CR_INT343_Purchase_Order"
                exclude-result-prefixes="wd">

    <!-- Match the root element of the input XML -->
    <xsl:template match="/wd:Report_Data">
        <root>
            <!-- Select the PR_WID element within the Order_Requisitions_group and remove its namespace prefix -->
            <PR_WID>
                <xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:PR_WID/wd:ID[@wd:type='WID']"/>
            </PR_WID>


        </root>
    </xsl:template>

</xsl:stylesheet>
