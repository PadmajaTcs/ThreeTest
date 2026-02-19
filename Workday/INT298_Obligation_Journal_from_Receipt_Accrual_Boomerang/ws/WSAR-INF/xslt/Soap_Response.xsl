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
            <xsl:variable name="journal.id.existed" as="xs:boolean" select="exists(wd:Submit_Accounting_Journal_Response/wd:Accounting_Journal_Reference/wd:ID[@wd:type='WID'])"/>
            <xsl:variable name="is.validation.error.existed" as="xs:boolean" select="exists(wd:Submit_Accounting_Journal_Response/wd:Exceptions_Response_Data/wd:Exceptions_Data/wd:Exception_Data[wd:Classification='Critical'])"/>
            <xsl:variable name="journal.created.header" select="'Obligation journal has been created but not posted'"/>
            <xsl:variable name="journal.created.detail" select="'Obligation journal has been created but not posted, with following error'"/>
            <xsl:variable name="journal.created.posted" select="'Obligation journal has been created and posted'"/>
            
            <xsl:choose>
                <xsl:when test="$journal.id.existed and $is.validation.error.existed">
                    <xsl:message select="ssk:createMessage('error', $journal.created.header, $journal.created.detail, wd:Submit_Accounting_Journal_Response/wd:Accounting_Journal_Reference/wd:ID[@wd:type='WID'])" /> 
                </xsl:when>
                <xsl:when test="$journal.id.existed and ($is.validation.error.existed = false())">
                    <xsl:message select="ssk:createMessage('info', $journal.created.posted, $journal.created.posted, wd:Submit_Accounting_Journal_Response/wd:Accounting_Journal_Reference/wd:ID[@wd:type='WID'])" /> 
                </xsl:when>
            </xsl:choose>
            
            <xsl:for-each select="wd:Submit_Accounting_Journal_Response/wd:Exceptions_Response_Data/wd:Exceptions_Data/wd:Exception_Data[wd:Classification='Critical']">
                <xsl:message select="ssk:createMessage('error', substring-after(wd:Message, $error.message.substring), substring-after(wd:Message, $error.message.substring), '')" /> 
            </xsl:for-each>
            
            <journal.id><xsl:value-of select="wd:Submit_Accounting_Journal_Response/wd:Accounting_Journal_Reference/wd:ID[@wd:type='WID']"/></journal.id>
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
