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
    <xsl:param name="p.business.assets.in.scope" />
  	<xsl:param name="p.advanced.ship.notice.in.scope" />
    <xsl:param name="p.returns.in.scope" />
    <xsl:param name="p.requisition.in.scope" />
	<xsl:param name="p.purchase.order.in.scope" />
	<xsl:param name="p.purchase.order.acknowledgement.in.scope" />
	<xsl:param name="p.supplier.contract.in.scope" />
	<xsl:param name="p.supplier.invoices.in.scope" />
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
        	<xsl:if test="$p.return.to.supplier.in.scope = '1'">
                <!-- Test Case ID = PRO-0022 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Return to Supplier Event']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Create Supplier Invoice Adjustment from Return'])" />

                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Return to Supplier Event BP ''', $refId, ''' is missing the action step ''Create Supplier Invoice Adjustment from Return''.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0022', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
            <xsl:if test="$p.requisition.in.scope = '1'">
                <!-- Test Case ID = PRO-0038 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Requisition Event']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Source Goods and Services Requisition'])" />
                    
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Requisition Event BP ''', $refId, ''' is missing the action step for manual sourcing of goods and services. ')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0038', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
            <xsl:if test="$p.receipt.in.scope = '1' and $p.business.assets.in.scope = '1'">
                <!-- Test Case ID = PRO-0044 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Receipt']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Review Trackable Receipt Lines'])" />
                    
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Receipt Event BP ''', $refId, ''' is missing the ''Review Trackable Receipt Lines'' asset registration step. Verify if the client needs to have the ability to review potential trackable items.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0044', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
            <xsl:if test="$p.receipt.in.scope = '1' and $p.business.assets.in.scope = '1'">
                <!-- Test Case ID = PRO-0045 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Receipt']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Event_Service_Reference/@wd:Descriptor = 'Initiate Asset Registration Events from Receipt for Purchase Order'])" />
                    
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Receipt Event BP ''', $refId, ''' is missing the ''Initiate Asset Registration Events from Receipt for Purchase Order'' asset registration step. Verify if the client needs to have the ability to register an asset from receipt transaction.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0045', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
           <xsl:if test="$p.receipt.in.scope = '1' and $p.business.assets.in.scope = '1'">
                <!-- Test Case ID = PRO-0046 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Receipt']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Event_Service_Reference/@wd:Descriptor = 'Initiate Asset Registration Events from Receipt for Supplier Contracts'])" />
                    
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Receipt Event BP ''', $refId, ''' is missing the ''Initiate Asset Registration Events from Receipt for Supplier Contracts'' asset registration step. Verify if the client needs to have the ability to register an asset from receipt transaction.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0046', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
        	<xsl:if test="$p.purchase.order.in.scope = '1' and $p.receipt.in.scope = '1' and $p.supplier.invoices.in.scope = '1'">
                <!-- Test Case ID = PRO-0047 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Receipt']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data/wd:Event_Service_Reference[wd:ID[@wd:type='Event_Service_Name'] = 'Initiate Supplier Accounts Match Event for related Supplier Invoices'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Receipt Event BP ''', $refId, ''' is missing the matching action step. This step should be configured if 3-way matching is in scope.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0047', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
                
                <!-- Test Case ID = PRO-0048 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Change Order']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data/wd:Event_Service_Reference[wd:ID[@wd:type='Event_Service_Name'] = 'Initiate Supplier Accounts Match Event for related Supplier Invoices'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Change Order Event BP ''', $refId, ''' is missing the matching action step. This step should be configured if 3-way matching is in scope.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0048', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
			</xsl:if>
			
			<xsl:if test="$p.contingent.worker.contract.in.scope = '1'">
                <!-- Test Case ID = PRO-0051 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Contract Contingent Worker']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Create Purchase Order from Contract Contingent Worker'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Contract Contingent Worker Event BP ''', $refId, ''' is missing the Create Purchase Order from Contract Contingent Worker action step. Purchase Orders can only be created from this event, so it is highly recommended that this action step is configured.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0051', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
                
                <!-- Test Case ID = PRO-0052 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Edit Position']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Create Change Order from Contract Contingent Worker'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Edit Position Event BP ''', $refId, ''' is missing the Create Purchase Order from Contract Contingent Worker action step. This configuration ensures that any changes to the position that affect the purchase order initiate a change order after the position edit is complete.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0052', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
                
                <!-- Test Case ID = PRO-0053 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Change Job']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Create Change Order from Contract Contingent Worker'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Change Job Event BP ''', $refId, ''' is missing the Create Purchase Order from Contract Contingent Worker action step. This configuration ensures that any changes to the position that affect the purchase order initiate a change order after the job change is complete.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0053', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
                
                <!-- Test Case ID = PRO-0054 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'End Contingent Worker Contract']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Create Change Order from Contract Contingent Worker'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The End Contingent Worker Contract Event BP ''', $refId, ''' is missing the Create Purchase Order from Contract Contingent Worker action step. This configuration ensures that any changes to the position that affect the purchase order initiate a change order after the contract is ended.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0054', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>    
            
             <xsl:if test="$p.return.to.supplier.in.scope = '1'">
                <!-- Test Case ID = PRO-0055 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Return to Supplier Event']" />
                <xsl:variable name="createInvoiceAdjustmentEnabled" select="exists(/root/wd:Response_Data/wd:Return_Reason/wd:Return_Reason_Data[wd:Create_Invoice_Adjustment = 1])" />
                
                <xsl:if test="$createInvoiceAdjustmentEnabled">
                    <xsl:for-each select="$bp">
                        <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                        <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Task_Reference/@wd:Descriptor = 'Create Supplier Invoice Adjustment from Return'])"/>
                        <xsl:if test="$missingStep">                    
                            <xsl:variable name="detailsMessage">
                                <xsl:value-of select="concat('There are one or more Return Reasons configured with ''Create Invoice Adjustment'' option enabled, but the Return to Supplier Event BP ''', $refId, ''' is missing the ''Create Supplier Invoice Adjustment from Return'' action step.')"/>
                            </xsl:variable>
                            
                            <xsl:copy-of select="wd:addNode('PRO-0055', $detailsMessage, '')"/>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:if>
            </xsl:if>
        	
        	<xsl:if test="$p.receipt.accrual.in.scope = '1'">
                <!-- Test Case ID = PRO-0066 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Receipt Accrual Event']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data/wd:Batch_Background_Process_Template_Reference[wd:ID[@wd:type='Partitioned_Background_Process_ID'] = 'Receipt Accrual Create Job'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Receipt Accrual Event BP ''', $refId, ''' is missing the ''Receipt Accrual Create Batch/Job'' step.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0066', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
            <xsl:if test="$p.purchase.order.in.scope = '1'">
                <!-- Test Case ID = PRO-0070 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/@wd:Descriptor= 'Purchase Order Event']" />
                <xsl:if test="empty($bp)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Purchase Order event is missing in the tenant. This event is required if Purchase Order is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0070', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
            <xsl:if test="$p.request.for.quote.in.scope = '1'">
                <!-- Test Case ID = PRO-0072 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Request for Quote Event']" />
                <xsl:if test="empty($bp)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Request for Quote Event BP is missing in the tenant. This event is required if Request for Quote is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0072', $detailsMessage, '')"/>
                </xsl:if>
                
                <!-- Test Case ID = PRO-0073 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Request for Quote Award Event']" />
                <xsl:if test="empty($bp)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Request for Quote Award Event BP is missing in the tenant. This event is required if Request for Quote is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0073', $detailsMessage, '')"/>
                </xsl:if>
                
                <!-- Test Case ID = PRO-0074 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Request for Quote Response Event']" />
                <xsl:if test="empty($bp)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Request for Quote Response Event BP is missing in the tenant. This event is required if Request for Quote is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0074', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
        	
        	<xsl:if test="$p.procurement.card.in.scope = '1'">
                <!-- Test Case ID = PRO-0079 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Procurement Card Transaction Verification Event']" />
                <xsl:if test="empty($bp)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Procurement Card Transaction Verification Event BP is missing in the tenant. This event is required if Procurement Card Transaction Verification is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0079', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
            <xsl:if test="$p.purchase.order.in.scope = '1'">
                <!-- Test Case ID = PRO-0080 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Purchase Order Issue Event']" />
                <xsl:if test="empty($bp)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Purchase Order Issue Event BP is missing in the tenant. This event is required if Purchase Order Issue is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0080', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
            <xsl:if test="$p.internal.service.delivery.in.scope = '1'">
                <!-- Test Case ID = PRO-0082 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Service Delivery Event']" />
                <xsl:if test="empty($bp)">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Internal Service Delivery Event BP is missing in the tenant. This event is required if Internal Service Delivery is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0082', $detailsMessage, '')"/>
                </xsl:if>
            </xsl:if>
            
            <xsl:if test="$p.punchout.catalog.in.scope = '1'">
                <!-- Test Case ID = PRO-0089 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Purchase Order XML Issue Event']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data[wd:Business_Process_Step_Type_Reference/wd:ID[@wd:type='Workflow_Step_Type_ID'] = 'INTEGRATION' and wd:Entry_Condition_Data/wd:Condition_Rule_Reference/wd:ID[@wd:type='Condition_Rule_ID'] = 'PO_IS_NOT_CHANGE_ORDER'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Purchase Order XML Issue Event BP ''', $refId, ''' does not include the condition rule ''PO is not change order'' in the integration step. Without this condition rule, change orders cannot be sent out via XML.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0089', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
        	
        	<xsl:if test="$p.supplier.contract.in.scope = '1'">                  
                <!-- Test Case ID = SC-0010 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Supplier Contract Purchase Order Schedule Event']" />
                <xsl:variable name="hasContractConfig" select="exists(/root/wd:Response_Data/wd:Supplier_Contract_Type/wd:Supplier_Contract_Type_Data[wd:Scheduled_Purchase_Orders = 1])" />
                <xsl:if test="empty($bp) and $hasContractConfig">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Supplier Contract Purchase Order Schedule Event BP is missing in the tenant and there is a supplier contract type that is configured to create scheduled purchase orders. This event is required if Supplier Contract Purchase Order Schedule is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('SC-0010', $detailsMessage, '')"/>
                </xsl:if>
                
                <!-- Test Case ID = SC-0011 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Supplier Contract Invoice Schedule Event']" />
                <xsl:variable name="hasContractConfig" select="exists(/root/wd:Response_Data/wd:Supplier_Contract_Type/wd:Supplier_Contract_Type_Data[wd:Scheduled_Invoices = 1])" />
                <xsl:if test="empty($bp) and $hasContractConfig">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>The Supplier Contract Invoice Schedule Event BP is missing in the tenant and there is a supplier contract type that is configured to create scheduled invoices. This event is required if Supplier Contract Invoice Schedule is in scope.</xsl:text>
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('SC-0011', $detailsMessage, '')"/>
                </xsl:if>
                
                <!-- Test Case ID = SC-0012 -->
                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Supplier Contract Amendment Event']" />
                
                <xsl:for-each select="$bp">
                    <xsl:variable name="refId" select="wd:Business_Process_Definition_Data/wd:Business_Process_Definition_ID" />
                    <xsl:variable name="missingStep" select="empty(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data/wd:Event_Service_Reference[wd:ID[@wd:type='Event_Service_Name'] = 'Initiate Supplier Accounts Match Event for related Supplier Invoices'])"/>
                    <xsl:if test="$missingStep">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The Supplier Contract Amendment Event BP ''', $refId, ''' is missing the matching action step. This step should be configured if matching is in scope.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('SC-0012', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
                
                <!-- Test Case ID = SC-0013 -->
                <xsl:if test="$p.supplier.contract.in.scope = '1'"> 
	                <xsl:variable name="bp" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Supplier Order Contract Event']" />
	                <xsl:if test="empty($bp)">                    
	                    <xsl:variable name="detailsMessage">
	                        <xsl:text>The Supplier Contract Event BP is missing in the tenant. This event is required if Supplier Contract is in scope.</xsl:text>
	                    </xsl:variable>
	                    
	                    <xsl:copy-of select="wd:addNode('SC-0013', $detailsMessage, '')"/>
	                </xsl:if>
                </xsl:if>
                
            </xsl:if>  
            
            <!-- Test Case ID = PRO-0039 -->
            <xsl:if test="$p.punchout.catalog.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Purchase Order XML Issue Event']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>Purchase Order XML Issue Event has not been configured for punchout PO issue. This event is required if Punchout is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0039', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
        	
        	<!-- Test Case ID = PRO-0049 -->
        	<xsl:if test="$p.contingent.worker.contract.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Create Purchase Order from Contingent Worker Contract']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Create Purchase Order from Contingent Worker Contract event is missing in the tenant. This event is required if Contingent Worker Contract is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0049', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
        	
        	<!-- Test Case ID = PRO-0050 -->
        	<xsl:if test="$p.contingent.worker.contract.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Create Change Order from Contingent Worker Contract']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Create Change Order from Contingent Worker Contract event is missing in the tenant. This event is required if Contingent Worker Contract is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0050', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0069 -->
            <xsl:if test="$p.requisition.in.scope = '1'">
            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Requisition Event']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Requisition event is missing in the tenant. This event is required if Requisition is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0069', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0071 -->
            <xsl:if test="$p.purchase.order.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Change Order']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Change Order event is missing in the tenant. This event is required if Purchase Order is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0071', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0075 -->
            <xsl:if test="$p.receipt.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Receipt']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Receipt event is missing in the tenant. This event is required if Receipt is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0075', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0076 -->
            <xsl:if test="$p.receipt.accrual.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Receipt Accrual Event']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Receipt Accrual event is missing in the tenant. This event is required if Receipt Accrual is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0076', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
        	
        	<!-- Test Case ID = PRO-0077 -->
        	<xsl:if test="$p.purchase.order.acknowledgement.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Purchase Order Acknowledgement']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Purchase Order Acknowledgement event is missing in the tenant. This event is required if Purchase Order Acknowledgement is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0077', $detailsMessage, '')"/>
	            </xsl:if>
            </xsl:if>
        	
        	<!-- Test Case ID = PRO-0078 -->
        	<xsl:if test="$p.return.to.supplier.in.scope = '1'">
	            <xsl:variable name="procurementBP" select="/root/wd:Response_Data/wd:Business_Process_Definition[wd:Business_Process_Definition_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type'] = 'Return to Supplier Event']" />
	            <xsl:if test="empty($procurementBP)">                    
	                <xsl:variable name="detailsMessage">
	                    <xsl:text>The Return to Supplier event is missing in the tenant. This event is required if Return to Supplier is in scope.</xsl:text>
	                </xsl:variable>
	                
	                <xsl:copy-of select="wd:addNode('PRO-0078', $detailsMessage, '')"/>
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
