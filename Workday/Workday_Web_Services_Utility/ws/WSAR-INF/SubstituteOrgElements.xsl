<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>

    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>
    <xsl:param name="p.Parameter3"/>
    <xsl:param name="p.Parameter4"/>

    <xsl:template match="wd:Organization_Type_Reference">
        <wd:Organization_Type_Reference>
            <wd:Organization_Type_Name>
                <xsl:value-of select="$p.Parameter1"/>
            </wd:Organization_Type_Name>
        </wd:Organization_Type_Reference>
    </xsl:template>

    <xsl:template match="wd:Organization_Subtype_Reference">
        <wd:Organization_Subtype_Reference>
            <wd:Organization_Subtype_Name>
                <xsl:value-of select="$p.Parameter2"/>
            </wd:Organization_Subtype_Name>
        </wd:Organization_Subtype_Reference>
    </xsl:template>

    <xsl:template match="wd:Organization_Visibility_Reference">
        <wd:Organization_Visibility_Reference>
            <wd:Organization_Visibility_Name>
                <xsl:value-of select="$p.Parameter3"/>
            </wd:Organization_Visibility_Name>
        </wd:Organization_Visibility_Reference>
    </xsl:template>

    <xsl:template match="wd:Hierarchy_Data">
        <xsl:for-each select="wd:Superior_Organization_Reference">
            <wd:Superior_Organization_Reference>
                <xsl:copy-of select="*"/>
            </wd:Superior_Organization_Reference>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
