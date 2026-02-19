<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:wd="urn:com.workday.report/CR_INT343_Purchase_Order">
    
    <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
    
    <!-- Match the root element -->
    <xsl:template match="/">
        <!-- Create the root element of the output XML -->
        <root>
            <!-- Iterate over all PR_Line_WID elements -->
            <xsl:for-each select="//wd:PR_Line_WID">
                <!-- Create a PR_Line_WID element in the output XML -->
                <PR_Line_WID>
                    <xsl:value-of select="."/>
                </PR_Line_WID>
            </xsl:for-each>
        </root>
    </xsl:template>

</xsl:stylesheet>
