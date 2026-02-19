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





            <xsl:for-each
                select="/root/wd:Response_Data/wd:Corporate_Credit_Card_Account[wd:Corporate_Credit_Card_Account_Data/wd:Usage_Reference/wd:ID[@wd:type = 'Credit_Card_Account_Usage_ID'] = 'Expenses']">

                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Corporate_Credit_Card_Account_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                <xsl:if
                    test="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Payment_Responsibility_Reference/wd:ID[@wd:type = 'Corporate_Payment_Responsibility_Type'] = 'Corporate'">

                    <xsl:variable name="AccountName">
                        <xsl:value-of select="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name"/>
                    </xsl:variable>
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of
                            select="concat('Corporate Credit Card Account for Expense usage with Corporate Payment Responsibility exists: ', $AccountName)"
                        />
                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0014', $detailsMessage, $widString)"/>
                </xsl:if>

                <xsl:if
                    test="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Payment_Responsibility_Reference/wd:ID[@wd:type = 'Corporate_Payment_Responsibility_Type'] = 'Shared'">

                    <xsl:variable name="AccountName">
                        <xsl:value-of select="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name"/>
                    </xsl:variable>
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of
                            select="concat('Corporate Credit Card Account for Expense usage with Shared Payment Responsibility exists: ', $AccountName)"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0015', $detailsMessage, $widString)"/>
                </xsl:if>

                <xsl:if
                    test="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Payment_Responsibility_Reference/wd:ID[@wd:type = 'Corporate_Payment_Responsibility_Type'] = 'Individual'">

                    <xsl:variable name="AccountName">
                        <xsl:value-of select="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name"/>
                    </xsl:variable>
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of
                            select="concat('Corporate Credit Card Account for Expense usage with Individual Payment Responsibility exists: ', $AccountName)"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0016', $detailsMessage, $widString)"/>
                </xsl:if>

                <xsl:if
                    test="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Payment_Responsibility_Reference/wd:ID[@wd:type = 'Corporate_Payment_Responsibility_Type'] != 'Individual'">

                    <xsl:if test="not(wd:Corporate_Credit_Card_Account_Data/wd:Payment_Type_Reference)">

                        <xsl:variable name="detailsMessage">
                            <xsl:value-of
                                select="concat('Corporate Credit Card Account ', $doublequote, wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name, $doublequote, ' for Expense Usage does not include Default Payment Type.')"/>

                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0017', $detailsMessage, $widString)"/>
                    </xsl:if>
                    
                     <xsl:if test="exists(wd:Corporate_Credit_Card_Account_Data/wd:Self-service_Users_Can_t_Close_Transactions) and xs:boolean(wd:Corporate_Credit_Card_Account_Data/wd:Self-service_Users_Can_t_Close_Transactions)">
                       
                        <xsl:variable name="wid">
                            <xsl:value-of select="wd:Corporate_Credit_Card_Account_Reference/wd:ID[@wd:type = 'WID']"/>
                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of
                                select="concat('Corporate Credit Card Account ', $doublequote, wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name, $doublequote, ' for Expense Usage allows Self-Service Users to Close Transactions')"/>
                            
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('EX-0019', $detailsMessage, $widString)"/>
                    </xsl:if>
                    
                </xsl:if>


                <xsl:if
                    test="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Payment_Responsibility_Reference/wd:ID[@wd:type = 'Corporate_Payment_Responsibility_Type'] = 'Shared'">
<!--                    <!-\-Validated message-\->
                    <xsl:if test="wd:Corporate_Credit_Card_Account_Data/wd:Integration_System_Reference">

                        <xsl:variable name="detailsMessage">
                            <xsl:value-of
                                select="concat('Corporate Credit Card Account ', $doublequote, wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name, $doublequote, ' for Expense Usage with Shared Payment Responsibility does include Remittance Integration system: ', wd:Corporate_Credit_Card_Account_Data/wd:Integration_System_Reference/wd:ID[@wd:type = 'Integration_System_ID'])"
                            />
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0018', $detailsMessage, $widString)"/>
                    </xsl:if>-->
                    <xsl:if test="not(wd:Corporate_Credit_Card_Account_Data/wd:Integration_System_Reference)">

                        <xsl:variable name="detailsMessage">
                            <xsl:value-of
                                select="concat('Corporate Credit Card Account ', $doublequote, wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name, $doublequote, ' for Expense Usage with Shared Payment Responsibility does not include Remittance Integration System.')"
                            />
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0018', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:if>
                
                

            </xsl:for-each>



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
