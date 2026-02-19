<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
    exclude-result-prefixes="xsd ssk"
    version="3.0">

    <xsl:function name="ssk:jsonFieldAsString">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="value" as="xsd:string?"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: &quot;'"/>
        <xsl:value-of select="$value"/>
        <xsl:value-of select="'&quot;'"/>
    </xsl:function>
    
    <xsl:function name="ssk:jsonFieldAsNumber">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="value" as="xsd:string?"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: '"/>
        <xsl:value-of select="$value"/>
    </xsl:function>
    
    <xsl:function name="ssk:jsonFieldAsObjectId">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="value" as="node()?"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: {'"/>
        <xsl:value-of select="ssk:jsonFieldAsString('id', $value)"/>
        <xsl:value-of select="'}'"/>
    </xsl:function>
    
    <xsl:function name="ssk:jsonFieldAsObjectReferenceId">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="type" as="xsd:string"/>
        <xsl:param name="value" as="node()?"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: {'"/>
        <xsl:value-of select="ssk:jsonFieldAsString('id', concat($type, '=', $value))"/>
        <xsl:value-of select="'}'"/>
    </xsl:function>
    
    <xsl:function name="ssk:jsonFieldAsObjectReferenceIdValue">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="type" as="xsd:string"/>
        <xsl:param name="value" as="xsd:string?"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: {'"/>
        <xsl:value-of select="ssk:jsonFieldAsString('id', concat($type, '=', $value))"/>
        <xsl:value-of select="'}'"/>
    </xsl:function>
    
    <xsl:function name="ssk:jsonFieldAsCurrency">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="value" as="node()?"/>
        <xsl:param name="currency" as="xsd:string"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: {'"/>
        <xsl:value-of select="ssk:jsonFieldAsValue('value', $value)"/><xsl:text>,</xsl:text>
        <xsl:value-of select="ssk:jsonFieldAsString('currency', $currency)"/>
        <xsl:value-of select="'}'"/>
    </xsl:function>
    
    <xsl:function name="ssk:jsonFieldAsBoolean">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="value" as="xsd:string?"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: '"/>
        <xsl:value-of select="xsd:boolean($value)"/>
    </xsl:function>
    
    <xsl:function name="ssk:jsonFieldAsValue">
        <xsl:param name="key" as="xsd:string"/>
        <xsl:param name="value" as="xsd:string?"/>
        
        <xsl:value-of select="'&quot;'"/>
        <xsl:value-of select="$key"/>
        <xsl:value-of select="'&quot;: '"/>
        <xsl:value-of select="$value"/>
    </xsl:function>
</xsl:stylesheet>
    
