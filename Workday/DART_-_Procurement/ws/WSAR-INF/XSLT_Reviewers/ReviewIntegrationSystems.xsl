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

            <xsl:variable name="eibIntegrations" select="/root/wd:Response_Data/wd:Integration_System[wd:Integration_System_Data/wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name'] = 'Enterprise Interface Builder']" />
            
             <xsl:if test="$p.punchout.catalog.in.scope = '1'">
                 <xsl:variable name="poIntegrations" select="/root/wd:Response_Data/wd:Integration_System[wd:Integration_System_Data/wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name'][starts-with(., 'Procurement Punchout Purchase Order') or starts-with(., 'Procurement Supplier Punchout')]]" />
   
                <xsl:for-each select="$poIntegrations">
                    <xsl:variable name="refId" select="wd:Integration_System_Data/wd:Integration_System_ID" />
                    
                    <!-- Test Case ID = PRO-0012 -->
                    <xsl:if test="empty(wd:Integration_System_Data[wd:Integration_Attributes_Data/wd:Integration_Attribute_Data[wd:Integration_Attribute_Name = 'Service URL']/wd:Integration_Attribute_Value_Data/wd:Environment_Reference/wd:ID[@wd:type='OMS_Environment_Type'] = 'PROD'])">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('No production URL has been configured for ''', $refId, '''. Consider adding a production URL to ensure a smooth transition to Production.')" />
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0012', $detailsMessage, '')"/>
                    </xsl:if>
                    
                    <!-- Test Case ID = PRO-0013 -->
                    <xsl:if test="empty(wd:Integration_System_Data/wd:Integration_Notification_Data) or empty(wd:Integration_System_Data/wd:Integration_Notification_Data/wd:Trigger_on_Status_Reference[wd:ID[@wd:type='Background_Process_Instance_Status_ID'] = 'Failed'])">                    
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('No integration notification have been configured for failed transactions on integration ''', $refId, '''. Consider adding a notification in the case of integration failure.')" />
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0013', $detailsMessage, '')"/>
                    </xsl:if>
                    
                    <!-- Test Case ID = PRO-0086 -->
                    <xsl:if test="empty(wd:Integration_System_Data[wd:Integration_Attributes_Data/wd:Integration_Attribute_Data[wd:Integration_Attribute_Name = 'Enable Static Address ID']/wd:Integration_Attribute_Value_Data/wd:Boolean = '1'])">
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('Static Address ID is not activated for punchout supplier ''', $refId, '''. It is recommended that location information is being sent to the supplier as a static address ID, instead of WID.')" />
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('PRO-0086', $detailsMessage, '')"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>

            <!-- Test Case ID = PRO-0023 -->
            <xsl:variable name="intTemplateName" select="'Submit_Purchase_Order'" />
            <xsl:variable name="intSys" select="$eibIntegrations/wd:Integration_System_Data[wd:Integration_Service_Data/wd:Integration_Service_Reference/wd:ID[@wd:type='Workday_Integration_Service_Name'] = 'Document Delivery Service' and wd:Integration_Service_Data/wd:Job_Integration_Delivery_Configuration_Data/wd:Integration_Transport_Protocol_Assignment_Data/wd:Integration_Transport_Protocol_Data/wd:Workday_Web_Service_Transport_Protocol_Data/wd:Web_Service_Operation_Reference_Data/wd:Web_Service_Operation_Name = $intTemplateName]" />
            <xsl:if test="empty($intSys)">                    
                <xsl:variable name="detailsMessage">
                    <xsl:text>A Submit Purchase Order EIB has not been configured. If PO is to be converted, ensure that the Submit Purchase Order EIB is created and tested.</xsl:text>
                </xsl:variable>
                
                <xsl:copy-of select="wd:addNode('PRO-0023', $detailsMessage, '')"/>
            </xsl:if>
            
            <!-- Test Case ID = PRO-0024 -->
            <xsl:variable name="intTemplateName" select="'Submit_Receipt'" />
            <xsl:variable name="intSys" select="$eibIntegrations/wd:Integration_System_Data[wd:Integration_Service_Data/wd:Integration_Service_Reference/wd:ID[@wd:type='Workday_Integration_Service_Name'] = 'Document Delivery Service' and wd:Integration_Service_Data/wd:Job_Integration_Delivery_Configuration_Data/wd:Integration_Transport_Protocol_Assignment_Data/wd:Integration_Transport_Protocol_Data/wd:Workday_Web_Service_Transport_Protocol_Data/wd:Web_Service_Operation_Reference_Data/wd:Web_Service_Operation_Name = $intTemplateName]" />
            <xsl:if test="empty($intSys)">                    
                <xsl:variable name="detailsMessage">
                    <xsl:text>A Submit Receipt EIB has not been configured.</xsl:text>
                </xsl:variable>
                
                <xsl:copy-of select="wd:addNode('PRO-0024', $detailsMessage, '')"/>
            </xsl:if>
                        
            <!-- Test Case ID = PRO-0025 -->
            <xsl:variable name="intTemplates" select="/root/wd:Response_Data/wd:Template_Model/wd:Template_Model_Data[wd:Sheet_Data/wd:Label = 'Submit Purchase Order']" />
            
            <xsl:for-each select="$intTemplates">
                <xsl:variable name="refId" select="wd:Template_Model_ID" />
                <xsl:if test="wd:Sheet_Data/wd:Area_Data/wd:Column_Data[wd:Schema_Mapping='/Submit_Purchase_Order_Request/Business_Process_Parameters/Auto_Complete']/wd:Directive_Hidden = 0">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of select="concat('The Auto Complete option for the Submit Purchase Order EIB Template ''', $refId, ''', is not hidden, which might allow a PO transaction to be created by the EIB without requiring any approval.')" />
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0025', $detailsMessage, '')"/>
                </xsl:if> 
            </xsl:for-each>
            
            <!-- Test Case ID = PRO-0026 -->
            <xsl:variable name="intTemplates" select="/root/wd:Response_Data/wd:Template_Model/wd:Template_Model_Data[wd:Sheet_Data/wd:Label = 'Submit Receipt']" />
            
            <xsl:for-each select="$intTemplates">
                <xsl:variable name="refId" select="wd:Template_Model_ID" />
                <xsl:if test="wd:Sheet_Data/wd:Area_Data/wd:Column_Data[wd:Schema_Mapping='/Submit_Receipt_Request/Business_Process_Parameters/Auto_Complete']/wd:Directive_Hidden = 0">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of select="concat('The Auto Complete option for the Submit Receipt EIB Template ''', $refId, ''', is not hidden, which might allow a receipt transaction to be created by the EIB without triggering any step in the Receipt event')" />
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('PRO-0026', $detailsMessage, '')"/>
                </xsl:if> 
            </xsl:for-each>
              
	        <!-- Test Case ID = SC-0006 -->
	        <xsl:variable name="intTemplates" select="/root/wd:Response_Data/wd:Template_Model/wd:Template_Model_Data[wd:Sheet_Data/wd:Label = 'Submit Supplier Contract']" />
            <xsl:if test="empty($intTemplates)">                    
                <xsl:variable name="detailsMessage">
                    <xsl:text>A Submit Supplier Contract EIB Template has not been configured.</xsl:text>
                </xsl:variable>
                
                <xsl:copy-of select="wd:addNode('SC-0006', $detailsMessage, '')"/>
            </xsl:if>
            
            <!-- Test Case ID = SC-0007 -->
            <xsl:variable name="intTemplates" select="/root/wd:Response_Data/wd:Template_Model/wd:Template_Model_Data[wd:Sheet_Data/wd:Label = 'Submit Supplier Contract']" />
            
            <xsl:for-each select="$intTemplates">
                <xsl:variable name="refId" select="wd:Template_Model_ID" />
                <xsl:if test="wd:Sheet_Data/wd:Area_Data/wd:Column_Data[wd:Schema_Mapping='/Submit_Supplier_Contract_Request/Business_Process_Parameters/Auto_Complete']/wd:Directive_Hidden = 0">                    
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of select="concat('The Auto Complete option for the Submit Supplier Contracts EIB Template ''', $refId, ''', is not hidden, which might allow a supplier transaction to be created by the EIB without requiring any approval.')" />
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('SC-0007', $detailsMessage, '')"/>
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
