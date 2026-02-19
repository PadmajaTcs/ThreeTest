<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
				xmlns:wd="urn:com.workday/bsvc" version="2.0"
    			exclude-result-prefixes="wd">

    <xsl:variable name="quote">
        <xsl:text>'</xsl:text>
    </xsl:variable>
    <xsl:variable name="doublequote">
        <xsl:text>"</xsl:text>
    </xsl:variable>
    <xsl:variable name="NEWLINE" select="'&#xA;'"/>
    <xsl:param name="p.advanced.ship.notice.in.scope" />
    <xsl:param name="p.returns.in.scope" />
    <xsl:param name="p.requisition.in.scope" />
	<xsl:param name="p.purchase.order.in.scope" />
	<xsl:param name="p.purchase.order.acknowledgement.in.scope" />
	<xsl:param name="p.supplier.contract.in.scope" />
	<xsl:param name="p.request.for.quote.in.scope" />
	<xsl:param name="p.receipt.in.scope" />
	<xsl:param name="p.receipt.accrual.in.scope" />
	<xsl:param name="p.return.to.supplier.in.scope" />
	<xsl:param name="p.contingent.worker.contract.in.scope" />
	<xsl:param name="p.procurement.card.in.scope" />
	<xsl:param name="p.punchout.catalog.in.scope" />
	<xsl:param name="p.internal.service.delivery.in.scope" />

    <xsl:output method="xml" indent="no"/>

    <xsl:template match="/">
        <note>

			<xsl:if test="$p.procurement.card.in.scope = '1'">
                <xsl:for-each select="/root/wd:Response_Data/wd:Corporate_Credit_Card_Account">
                    <xsl:variable name="corpAccountName" select="wd:Corporate_Credit_Card_Account_Data/wd:Corporate_Credit_Card_Account_Name" />
                    <xsl:variable name="wid" select="wd:Corporate_Credit_Card_Account_Reference/wd:ID[@wd:type='WID']" />
                    
                    <!-- Test Case ID = PRO-0015 -->                    
                    <xsl:if test="empty(wd:Corporate_Credit_Card_Account_Data/wd:Payment_Type_Reference)">
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('Default payment type for corporate card provider ''', $corpAccountName, ''' has not been configured. Consider assigning a default payment type to automate future settlement process.')" />
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0015', $detailsMessage, $wid)"/>
                    </xsl:if>
                    
                    <!-- Test Case ID = PRO-0016 -->
                    <xsl:variable name="hasCheckingDefault" select="wd:Corporate_Credit_Card_Account_Data/wd:Payment_Type_Reference[wd:ID[@wd:type='Payment_Type_ID'] = 'CHECK']" />
                    <xsl:variable name="missingRemitAddress" select="empty(wd:Corporate_Credit_Card_Account_Data/wd:Contact_Data/wd:Address_Data/wd:Usage_Data[wd:Type_Data[@wd:Primary = 1]]/wd:Use_For_Reference[wd:ID[@wd:type='Communication_Usage_Behavior_ID'] = 'REMIT'])" /> 
                    <xsl:if test="$hasCheckingDefault and $missingRemitAddress">
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('Primary Remit-to address for corporate card provider ''', $corpAccountName, ''' has not been configured. Address should be configured if the provider is to be paid by check.')" />
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0016', $detailsMessage, $wid)"/>
                    </xsl:if>
                    
	                <!-- Test Case ID = PRO-0017 -->
	                <xsl:variable name="hasIntSys" select="exists(wd:Corporate_Credit_Card_Account_Data/wd:Integration_System_Reference)" />
	                <xsl:variable name="hasETForWire" select="exists(wd:Corporate_Credit_Card_Account_Data/wd:Payment_Type_Reference[wd:ID[@wd:type='Payment_Type_ID'] = ('EFT', 'WIRE')])" />  
	                <xsl:variable name="missingEmail" select="empty(wd:Corporate_Credit_Card_Account_Data/wd:Contact_Data/wd:Email_Address_Data[wd:Usage_Data/wd:Type_Data/@wd:Primary = 1])" />  
	                <xsl:if test="$hasIntSys and $hasETForWire and $missingEmail">
	                    <xsl:variable name="detailsMessage">
	                        <xsl:value-of select="concat('Primary email address for corporate card provider ''', $corpAccountName, ''' has not been configured. If remittance advice is to be sent to the provider, primary email address needs to be configured.')" />
	                    </xsl:variable>
	                    
	                    <xsl:copy-of select="wd:addNode('PRO-0017', $detailsMessage, $wid)"/>
	                </xsl:if>
	        	</xsl:for-each>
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
