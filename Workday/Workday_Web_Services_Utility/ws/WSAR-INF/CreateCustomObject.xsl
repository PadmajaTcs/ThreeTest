<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="3.0">

    <xsl:output indent="yes"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>

    <xsl:param name="p.Parameter2"/>

    <!-- Custom Objects -->
    <xsl:template match="CustomObject">
        <CustomObject>
            <xsl:apply-templates select="data/copy-of()" mode="in-memory"/>
        </CustomObject>
    </xsl:template>

    <!-- Process Lines -->
    <xsl:template match="data" mode="in-memory">
        <data>
            <xsl:element name="{$p.Parameter2}">
                <xsl:copy-of select="*[local-name() = $p.Parameter2]/id"/>
            </xsl:element>
            <xsl:copy-of select="*[local-name() != $p.Parameter2 and local-name() !='id']"/>
        </data>
    </xsl:template>

</xsl:stylesheet>
