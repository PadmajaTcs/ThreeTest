<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xsd"
    version="3.0">
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" on-no-match="shallow-copy" name="replicate"/>
    
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>

    <xsl:param name="inNextChainEventLinkWID" as="xsd:string"/>
	<xsl:param name="localPrimaryLogAggregationTag" as="xsd:string?"/>
	<xsl:param name="inPrimaryLogAggregationTabName" as="xsd:string?"/>
	<xsl:param name="localSecondaryLogAggregationTag" as="xsd:string?"/>
    <xsl:param name="inSecondaryLogAggregationTabName" as="xsd:string?"/>
    <xsl:param name="localFlexLogAggregations" as="xsd:string?"/>
    <xsl:param name="inAggregateLogFilename" as="xsd:string?"/>
    
    <xsl:template match="/">
        <Chain origin="{$inNextChainEventLinkWID}" filename="{$inAggregateLogFilename}">
            <Event id="{$inNextChainEventLinkWID}">
                <xsl:if test="not(empty($localPrimaryLogAggregationTag)) and $localPrimaryLogAggregationTag ne ''">
                    <Log tab="{$inPrimaryLogAggregationTabName}" tag="{$localPrimaryLogAggregationTag}"/>
                </xsl:if>
                <xsl:if test="not(empty($localSecondaryLogAggregationTag)) and $localSecondaryLogAggregationTag ne ''">
                    <Log tab="{$inSecondaryLogAggregationTabName}" tag="{$localSecondaryLogAggregationTag}"/>
                </xsl:if>
                <xsl:variable name="flexlogs" as="xsd:string*" select="tokenize($localFlexLogAggregations, ',')"/>
                <xsl:for-each select="$flexlogs">
                    <xsl:variable name="configurations" as="xsd:string*" select="tokenize(., '\|')"/>
                    <Log tab="{$configurations[2]}" tag="{$configurations[3]}"/>
                </xsl:for-each>
            </Event>
        </Chain>
    </xsl:template>
</xsl:stylesheet>
