<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"    
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" exclude-result-prefixes="#all"
    version="3.0">
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:variable name="error.message.substring"  as="xs:string" select="'- '"/>
    
    <xsl:template match="env:Envelope/env:Body">
        <root>            
            <xsl:variable name="supplier.existed" as="xs:boolean" select="exists(wd:Submit_Supplier_Response/wd:Supplier_Reference/wd:ID[@wd:type='WID'])"/>
            <xsl:variable name="supplier.wid" select="wd:Submit_Supplier_Response/wd:Supplier_Reference/wd:ID[@wd:type='WID']"/>
            <xsl:variable name="supplier.ref.id" select="wd:Submit_Supplier_Response/wd:Supplier_Reference/wd:ID[@wd:type='Supplier_Reference_ID']"/>
            <xsl:variable name="supplier.id" select="wd:Submit_Supplier_Response/wd:Supplier_Reference/wd:ID[@wd:type='Supplier_ID']"/>
            <xsl:variable name="supplier.created" select="'Supplier has been created/updated.'"/>
            
            <xsl:if test="$supplier.existed">
                <xsl:message select="ssk:createMessage('info', concat('Supplier ID: ', $supplier.id), $supplier.created, $supplier.ref.id)" />
            </xsl:if>
            
            <xsl:for-each select="wd:Submit_Supplier_Response/wd:Exceptions_Response_Data/wd:Exceptions_Data/wd:Exception_Data[wd:Classification='Critical']">
                <xsl:message select="ssk:createMessage('error', substring-after(wd:Message, $error.message.substring), substring-after(wd:Message, $error.message.substring), '')" /> 
            </xsl:for-each>
            
            <supplier.wid><xsl:value-of select="$supplier.wid"/></supplier.wid>
            <supplier.ref.id><xsl:value-of select="$supplier.ref.id"/></supplier.ref.id>
            <supplier.id><xsl:value-of select="$supplier.id"/></supplier.id>
        </root>
    </xsl:template>
    
    <xsl:function name="ssk:createMessage">
        <xsl:param name="level" as="xs:string"/>
        <xsl:param name="message" as="xs:string"/>
        <xsl:param name="details" as="xs:string?"/>
        <xsl:param name="referenceId" as="xs:string"/>
        
        <xsl:message>
            <xsl:value-of select="concat(
                '&lt;lm&gt;',
                '&lt;l&gt;', lower-case($level), '&lt;/l&gt;', 
                '&lt;m&gt;', $message, '&lt;/m&gt;', 
                '&lt;d&gt;', $details, '&lt;/d&gt;', 
                '&lt;r&gt;', $referenceId, '&lt;/r&gt;',
                '&lt;/lm&gt;'
                )"/>
        </xsl:message>
    </xsl:function>
</xsl:stylesheet>
