<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:wd="urn:com.workday.report/bsvc"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <!-- Define a key to group items by the group element -->
    <xsl:key name="group-key" match="wd:Report_Entry" use="wd:ceilingGroup"/>
    
    <!-- Template to match the root element -->
    <xsl:template match="/wd:Report_Data">
        <xsl:copy>
            <!-- Iterate over each unique group -->
            <xsl:for-each select="wd:Report_Entry[generate-id() = generate-id(key('group-key', wd:ceilingGroup)[1])]">
                <!-- Sort groups by the latest date in descending order -->
                <xsl:sort select="key('group-key', wd:ceilingGroup)/wd:effectiveDate[not(following-sibling::wd:effectiveDate)]" order="descending"/>
                <!-- Process only the first group -->
                <xsl:if test="position() = 1">
                    <!-- Sort the items within the group by date in descending order -->
                    <xsl:for-each select="key('group-key', wd:ceilingGroup)">
                        <xsl:sort select="wd:effectiveDate" data-type="text" order="descending"/>
                        <xsl:copy-of select="."/>
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:copy>
    </xsl:template>
</xsl:stylesheet>