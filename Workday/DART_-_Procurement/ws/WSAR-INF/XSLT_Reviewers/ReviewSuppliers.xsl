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
         
            <xsl:if test="$p.punchout.catalog.in.scope = '1'">
            	<!-- Iterate through all supplier links to identify the Punchout suppliers, then cross-reference those suppliers for the test cases -->
                <xsl:for-each select="/root/wd:Response_Data/wd:Supplier_Link[wd:Supplier_Link_Data/wd:Supplier_Link_Type_Reference/@wd:Descriptor = 'Punchout']">
                    <xsl:variable name="wid" select="wd:Supplier_Link_Data/wd:Supplier_Reference/wd:ID[@wd:type='WID']" />
                    <xsl:variable name="supplierLinkName" select="wd:Supplier_Link_Data/wd:Supplier_Link_Name" />
                    <xsl:variable name="supplierId" select="wd:Supplier_Link_Data/wd:Supplier_Reference/wd:ID[@wd:type='Supplier_ID']" />
                    <xsl:variable name="supplier" select="/root/wd:Response_Data/wd:Supplier[wd:Supplier_Data/wd:Supplier_ID = $supplierId]" />
                    <xsl:variable name="supplierName" select="$supplier/wd:Supplier_Data/wd:Supplier_Name" />                    

                    <!-- Test Case ID = PRO-0040 --> 
                    <xsl:if test="empty($supplier/wd:Supplier_Data/wd:Purchase_Order_Issue_Option_Reference[wd:ID[@wd:type='Purchase_Order_Issue_Option_ID'] = 'XML AUTO'])">
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('Punchout Supplier Link ''', $supplierLinkName, ''' has not been setup for XML Auto PO issue. It is recommended that punchout purchase orders to be transmitted automatically to the suppliers after the requisition is fully sourced.')" />
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0040', $detailsMessage, $wid)"/>
                    </xsl:if>
                    
                    <!-- Test Case ID = PRO-0041 -->
                    <xsl:if test="$supplier/wd:Supplier_Data/wd:Disable_Change_Order = 0">
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('Punchout Supplier Link ''', $supplierLinkName, ''' disable change order has not been activated. It is recommended that change order is disabled for punchout suppliers as there is no delivered integration for change order transaction.')" />
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0041', $detailsMessage, $wid)"/>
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
