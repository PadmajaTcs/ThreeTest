<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="2.0">
    <xsl:output method="xml"/>	
    
    <xsl:param name="namespace.change.target.url"/>
    <xsl:param name="namespace.change.prefix" />
    
    <xsl:variable name="top.element.local.name" select="local-name(*)" />
    
    <xsl:template match="node()|@*">
        <xsl:copy>
            <xsl:apply-templates select="node()|@*">
            </xsl:apply-templates></xsl:copy>
    </xsl:template>
    
    <xsl:template match="@*">
        <xsl:attribute name="{$namespace.change.prefix}:{local-name()}" namespace="{$namespace.change.target.url}">
            <xsl:value-of select=".">
            </xsl:value-of></xsl:attribute>
    </xsl:template>
    
    <xsl:template match="*">               
        <xsl:element name="{$namespace.change.prefix}:{local-name()}" namespace="{$namespace.change.target.url}">
            <xsl:apply-templates select="node()|@*"/>        
        </xsl:element>        
    </xsl:template>
    
</xsl:stylesheet>