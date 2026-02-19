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
        	
        	<!-- Test Case ID = PRO-0090 -->
	        <xsl:if test="empty(/root/wd:Response_Data/wd:Shipping_Terms)">
	            <xsl:variable name="detailsMessage">
	                <xsl:text>Shipping Terms have not been defined on the 'Maintain Shipping Information' page. Shipping Terms are included on a purchase order to provide the Supplier with transfer of ownership for the shipment and/or delivery of the goods ordered.</xsl:text>
	            </xsl:variable>
	            
	        	   <xsl:copy-of select="wd:addNode('PRO-0090', $detailsMessage, '')"/>
	        </xsl:if>
	        
	        <!-- Test Case ID = PRO-0091 --> 
	        <xsl:if test="empty(/root/wd:Response_Data/wd:Shipping_Method)">
	            <xsl:variable name="detailsMessage">
	                <xsl:text>Shipping Methods have not been defined on the 'Maintain Shipping Information' configuration page. Shipping Methods are included on a purchase order to provide the Supplier with the expected method for the shipment and/or delivery of the goods ordered.</xsl:text>
	            </xsl:variable>
	            
	            <xsl:copy-of select="wd:addNode('PRO-0091', $detailsMessage, '')"/>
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
