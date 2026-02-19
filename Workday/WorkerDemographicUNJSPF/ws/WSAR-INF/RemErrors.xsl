<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns="urn:com.workday/workersync" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:meta="metadata"
    xmlns:this="urn:this-stylesheet"
    xmlns:isxf="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:ws="urn:com.workday/workersync"
    exclude-result-prefixes="xs xsi this isxf tv meta" version="3.0">

    <xsl:output indent="no"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-copy"/>

    <xsl:template match="meta:Workers_Log">
        <meta:Worker_Log>
            <!-- Loop through xmls -->
            <xsl:iterate select="*">
                <xsl:param name="Worker" as="element()?"/>

                <xsl:choose>

                    <!-- Retrieve worker for dependents-->
                    <xsl:when test="self::meta:worker">
                        <xsl:next-iteration>
                            <xsl:with-param name="Worker">
                                <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>

                    <!-- Processing Soap Response from file, banks and summary -->
                    <xsl:when test="self::ws:Worker">
                        <xsl:apply-templates select="./copy-of()" mode="in-memory">
                            <xsl:with-param name="Worker" select="$Worker"/>
                            <!--<xsl:with-param name="p.MsgId" select="$p.MsgId"/>-->
                        </xsl:apply-templates>
                    </xsl:when>
                </xsl:choose>

            </xsl:iterate>
        </meta:Worker_Log>
    </xsl:template>

    <!-- Copy Worker -->
    <xsl:template match="meta:worker" mode="in-memory">
        <meta:worker>
            <xsl:copy-of select="*"/>
        </meta:worker>
    </xsl:template>

    <!-- Copy Worker -->
    <xsl:template match="ws:Worker" mode="in-memory">
        <xsl:param name="Worker"/>
        <xsl:param name="Valid" select="boolean($Worker/meta:worker/meta:MsgType = 'INFO')"/>

        <xsl:if test="$Valid">
            <ws:Worker>
                <xsl:copy-of select="$Worker"/>
                <!--<xsl:copy-of select="*"/>-->
            </ws:Worker>
        </xsl:if>
    </xsl:template>

</xsl:stylesheet>
