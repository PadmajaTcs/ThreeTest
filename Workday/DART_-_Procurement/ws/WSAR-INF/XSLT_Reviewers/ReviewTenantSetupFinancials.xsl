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
        	
            <!-- Test Case ID = PRO-0027 -->
            <xsl:if test="$p.requisition.in.scope = '1'">
	            <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Requisitions_Sequence_Generator_Reference])">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Sequence ID for requisition transaction is not setup on the Tenant Setup - Financials page</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0027', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0028 -->
            <xsl:if test="$p.purchase.order.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Purchase_Orders_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Purchase Order transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0028', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>  
            
            <!-- Test Case ID = SC-0001 -->
            <xsl:if test="$p.supplier.contract.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Supplier_Contracts_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Supplier Contract transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('SC-0001', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>             

            <!-- Test Case ID = PRO-0030 -->
            <xsl:if test="$p.purchase.order.acknowledgement.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Purchase_Order_Acknowledgement_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Purchase Order Acknowledgement transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0030', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0031 -->
            <xsl:if test="$p.advanced.ship.notice.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Advanced_Ship_Notice_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Advanced Ship Notice transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0031', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>  

            <!-- Test Case ID = PRO-0032 -->
            <xsl:if test="$p.receipt.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Receipts_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Receipts transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0032', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if> 
            
            <!-- Test Case ID = PRO-0033 -->
            <xsl:if test="$p.receipt.accrual.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Receipt_Accruals_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Receipt Accruals transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0033', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0034 -->
            <xsl:if test="$p.procurement.card.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Procurement_Card_Transaction_Verification_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Procurement Card Transaction Verification transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0034', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>            
            
                                
 			<!-- Get_Tenant_Setup_Financials does not currently include the Returns sequence generator. Excluding this case for now. -->
            <!-- Test Case ID = PRO-0035 
            <xsl:if test="$p.returns.in.scope = '1'">
                <xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Returns_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Procurement Card Transaction Verification transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0035', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>                            
			-->
			
			<!-- Test Case ID = PRO-0036 -->
            <xsl:if test="$p.advanced.ship.notice.in.scope = '1'">
                <xsl:if test="/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data/wd:Enable_Advanced_Ship_Notices = 0">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Advanced Ship Notice transaction is not activated on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0036', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
			<!-- Test Case ID = PRO-0037 -->
            <xsl:if test="$p.purchase.order.acknowledgement.in.scope = '1'">
                <xsl:if test="/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data/wd:Enable_Purchase_Order_Acknowledgements = 0">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Purchase Order Acknowledgment transaction is not activated on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0037', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0056 -->
            <xsl:if test="$p.advanced.ship.notice.in.scope = '1'">
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Advanced Ship Notice')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Advanced Ship Notice transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0056', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
            
            
            <xsl:if test="$p.purchase.order.in.scope = '1'">
	            <!-- Test Case ID = PRO-0057 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Purchase Order [Singular]')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Purchase Order transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0057', $detailsMessage, '')"/>
	            </xsl:if>
	            
	            <!-- Test Case ID = PRO-0058 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Purchase Order Change Order')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Change Order transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0058', $detailsMessage, '')"/>
	            </xsl:if>    
	        </xsl:if>
	        
	        <xsl:if test="$p.receipt.in.scope = '1'">
	        	<!-- Test Case ID = PRO-0059 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Receipt')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Receipt transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0059', $detailsMessage, '')"/>
	            </xsl:if> 
	        </xsl:if>
	        
	        <xsl:if test="$p.request.for.quote.in.scope = '1'">
	        	<!-- Test Case ID = PRO-0060 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Request for Quote')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Request for Quote transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0060', $detailsMessage, '')"/>
	            </xsl:if>
	            
	            <!-- Test Case ID = PRO-0061 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Request for Quote Award')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Request for Quote Award transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0061', $detailsMessage, '')"/>
	            </xsl:if> 
	            
	            <!-- Test Case ID = PRO-0062 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Request for Quote Participant List')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Request for Quote Participant List transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0062', $detailsMessage, '')"/>
	            </xsl:if> 
	            
	            <!-- Test Case ID = PRO-0063 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Request for Quote Response')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Request for Quote Response transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0063', $detailsMessage, '')"/>
	            </xsl:if>  
	        </xsl:if>
            
            <xsl:if test="$p.requisition.in.scope = '1'">
	        	<!-- Test Case ID = PRO-0064 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Requisition Selected - Secured by Transaction')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Requisition transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0064', $detailsMessage, '')"/>
	            </xsl:if> 
	        </xsl:if>
	        
             <!-- Test Case ID = PRO-0065 -->
            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Supplier')">
                <xsl:variable name="detailsMessage">
                    <xsl:text>Activity Stream for Supplier transaction is not activated in the tenant activity stream setup.</xsl:text>
                </xsl:variable>
                
                <xsl:copy-of select="wd:addNode('PRO-0065', $detailsMessage, '')"/>
            </xsl:if>
                       
			<!-- Test Case ID = PRO-0083 -->
            <xsl:if test="$p.internal.service.delivery.in.scope = '1'">
  				<xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Service_Delivery_Sequence_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Internal Service Delivery transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0083', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
			<!-- Test Case ID = PRO-0087 
            <xsl:if test="$p.internal.service.delivery.in.scope = '1'">
  				<xsl:if test="empty(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data[wd:Purchase_Item_Generator_Reference])">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Sequence ID for Purchase Item transaction is not setup on the Tenant Setup - Financials page</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0087', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>-->
            
            <xsl:if test="$p.supplier.contract.in.scope = '1'">
	        	<!-- Test Case ID = SC-0008 -->
	            <xsl:if test="not(/root/wd:Response_Data/wd:Tenant_Setup_System/wd:Tenant_Setup_System_Data/wd:Tenant_Comment_Stream_Restriction_Data/wd:Enabled_Objects_Instance_Set_Reference/@wd:Descriptor = 'Supplier Contract Abstract')">
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Activity Stream for Supplier Contract Abstract transaction is not activated in the tenant activity stream setup.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('SC-0008', $detailsMessage, '')"/>
	            </xsl:if> 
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
