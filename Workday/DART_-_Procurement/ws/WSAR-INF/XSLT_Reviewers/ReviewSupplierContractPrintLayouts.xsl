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

			<xsl:for-each select="/root/wd:Response_Data/wd:Supplier_Contract_Print_Layout">
                <xsl:variable name="refId" select="wd:Supplier_Contract_Print_Layout_Data/wd:Supplier_Contract_Print_Layout_ID" />
                <xsl:variable name="wid" select="wd:Supplier_Contract_Print_Layout_Reference/wd:ID[@wd:type='WID']" />
                
                <!-- Test Case ID = SC-0003 -->
                <xsl:if test="empty(wd:Supplier_Contract_Print_Layout_Data/wd:Supplier_Contract_Print_Layout_Message_Replacement_Data/wd:Financial_Message_Reference)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of select="concat('Financial messages for supplier contract print layout ''', $refId, ''' have not been configured. Additional PO instructions (example: terms and conditions) typically need to be included with the PO layout.')" />
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('SC-0003', $detailsMessage, $wid)"/>
                </xsl:if>
                
                <!-- Test Case ID = SC-0004 -->
                <xsl:if test="wd:Supplier_Contract_Print_Layout_Data/wd:Include_Company_Logo = 0">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of select="concat('Company logo for supplier contract print layout ''', $refId, ''' is not activated')" />
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('SC-0004', $detailsMessage, $wid)"/>
                </xsl:if>
               
                <!-- Test Case ID = SC-0005 -->
                <xsl:if test="wd:Supplier_Contract_Print_Layout_Data/wd:Include_Signature = 0">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of select="concat('Signature for supplier contract print layout ''', $refId, ''' is not activated.')" />
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('SC-0005', $detailsMessage, $wid)"/>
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
