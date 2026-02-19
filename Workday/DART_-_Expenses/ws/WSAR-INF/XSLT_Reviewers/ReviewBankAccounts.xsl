<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" version="2.0"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:dv="urn:com.workday/dart/hcm/validation/msg"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="wd">

    <xsl:variable name="quote">
        <xsl:text>'</xsl:text>
    </xsl:variable>
    <xsl:variable name="doublequote">
        <xsl:text>"</xsl:text>
    </xsl:variable>
    <xsl:variable name="NEWLINE" select="'&#xA;'"/>



    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="/">
        <note>


            <xsl:if test="not(/root/wd:Response_Data/wd:Bank_Account/wd:Bank_Account_Data/wd:Used_by_Expense_Payments=1)">                    
<!--                    <xsl:variable name="AccountList">
                        <xsl:value-of select="string-join(/root/wd:Response_Data/wd:Bank_Account/wd:Bank_Account_Data[wd:Used_by_Expense_Payments=1]/wd:Account_Name,'|')"/>
                    </xsl:variable>-->
                    <xsl:variable name="wid">
                       
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Bank Account(s) do not exist with Expense Payment Usage.  This configuration is required to successfully settle expense report payments.</xsl:text>

                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0013', $detailsMessage, $widString)"/>
                </xsl:if>
        </note>
    </xsl:template>

    <xsl:function name="wd:doubleQuote">
        <xsl:param name="input"/>
        <xsl:choose>
            <xsl:when test="contains($input, ',')">
                <xsl:value-of select="concat($doublequote, replace($input, $doublequote, $quote), $doublequote)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$input"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <!-- <xsl:variable name="ValidationMessages"
        select="document('sample_validation.xml')//Validation_Messages"/> -->
    <xsl:variable name="ValidationMessages" select="document('mctx:vars/ValidationMessages')//Validation_Messages"/>
    <xsl:function name="wd:addNode">
        <xsl:param name="ValidationCode"/>
        <xsl:param name="MessageDetails"/>
        <xsl:param name="WIDString"/>
        <xsl:variable name="ThisValidationMessage" select="$ValidationMessages/node[code = $ValidationCode]"/>
        <xsl:variable name="NodeOutput">
            <node>
                <xsl:copy-of select="$ThisValidationMessage/code"/>
                <xsl:copy-of select="$ThisValidationMessage/name"/>
                <xsl:copy-of select="$ThisValidationMessage/subcat"/>
                <xsl:copy-of select="$ThisValidationMessage/severity"/>
                <xsl:copy-of select="$ThisValidationMessage/message"/>
                <details>
                    <xsl:value-of select="wd:doubleQuote($MessageDetails)"/>
                </details>
                <wid>
                    <xsl:value-of select="$WIDString"/>
                </wid>
            </node>
        </xsl:variable>
        <xsl:copy-of select="$NodeOutput"/>
    </xsl:function>
</xsl:stylesheet>
