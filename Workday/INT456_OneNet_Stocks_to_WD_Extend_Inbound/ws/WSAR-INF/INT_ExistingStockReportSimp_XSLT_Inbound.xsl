<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:wd="urn:com.workday.report/INT001_RPT_XTND_Get_LocationsExisting_Stock_Inbound"
    version="3.0">
    <xsl:output method="xml" encoding="UTF-8"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
   
    
    <xsl:template match="wd:Report_Data">
        <wd:Report_Data>
            <xsl:apply-templates select="wd:Report_Entry/copy-of()" mode="in-memory"/>
        </wd:Report_Data>
    </xsl:template>    
    <xsl:template match="wd:Report_Entry" mode="in-memory">  
        
            <wd:Report_Entry>
                <wd:wid><xsl:value-of select="wd:WID"/></wd:wid>
                <wd:wl><xsl:value-of select="substring-after(wd:wl,'&#xA;')"/></wd:wl>
                <wd:uom><xsl:value-of select="wd:uom"/></wd:uom>
                <wd:price><xsl:value-of select="wd:price"/></wd:price>
                <wd:ohs><xsl:value-of select="wd:ohs"/></wd:ohs>
                <wd:cur><xsl:value-of select="wd:price/@wd:Currency_Code"/></wd:cur>
                <wd:pid><xsl:value-of select="wd:pi/wd:id"/></wd:pid>                
            </wd:Report_Entry>                    
    </xsl:template>
</xsl:stylesheet>
