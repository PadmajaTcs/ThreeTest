<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    version="1.0"
    xmlns:wd="urn:com.workday.report/CR_INT343_Purchase_Order"
    exclude-result-prefixes="wd">
    
    <!-- Match the root element of the input XML -->
    <xsl:template match="/wd:Report_Data">
        <root>
            <!-- Select the PR_WID element within the Order_Requisitions_group and remove its namespace prefix -->
            <PR_WID>
                <xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:PR_WID/wd:ID[@wd:type='WID']"/>
            </PR_WID>
            <PO_WID>
                <xsl:value-of select="wd:Report_Entry/wd:PO_WID/wd:ID[@wd:type='WID']"/>
            </PO_WID>
            
            <!-- PO Custom Fields -->
            <CF_PO_grossVolumeCbm><xsl:value-of select="wd:Report_Entry/wd:CF_PO_grossVolumeCbm"/></CF_PO_grossVolumeCbm>
            <CF_PO_grossWeightKg><xsl:value-of select="wd:Report_Entry/wd:CF_PO_grossWeightKg"/></CF_PO_grossWeightKg>
            <CF_PO_oneERPortalRequisitionNumber><xsl:value-of select="wd:Report_Entry/wd:CF_PO_oneERPortalRequisitionNumber"/></CF_PO_oneERPortalRequisitionNumber>
            <CF_PO_phoneNo><xsl:value-of select="wd:Report_Entry/wd:CF_PO_phoneNo"/></CF_PO_phoneNo>
            <CF_PO_consigneeAddress><xsl:value-of select="wd:Report_Entry/wd:CF_PO_consigneeAddress"/></CF_PO_consigneeAddress>
            <CF_PO_shippingMarksLabels><xsl:value-of select="wd:Report_Entry/wd:CF_PO_shippingMarksLabels"/></CF_PO_shippingMarksLabels>
            <CF_PO_preAdviceEmail><xsl:value-of select="wd:Report_Entry/wd:CF_PO_preAdviceEmail"/></CF_PO_preAdviceEmail>
            <CF_PO_preAdviceContactName><xsl:value-of select="wd:Report_Entry/wd:CF_PO_preAdviceContactName"/></CF_PO_preAdviceContactName>
            <CF_PO_carrierShippingTerms><xsl:value-of select="wd:Report_Entry/wd:CF_PO_carrierShippingTerms"/></CF_PO_carrierShippingTerms>
            <CF_PO_receivingStockOwner><xsl:value-of select="wd:Report_Entry/wd:CF_PO_receivingStockOwner/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PO_receivingStockOwner>
            <CF_PO_processingBuyer><xsl:value-of select="wd:Report_Entry/wd:CF_PO_processingBuyer/wd:ID[@wd:type='WID']"/></CF_PO_processingBuyer>
            <CF_PO_receivingStockProgram><xsl:value-of select="wd:Report_Entry/wd:CF_PO_receivingStockProgram/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PO_receivingStockProgram>
            <CF_PO_downpaymentValue><xsl:value-of select="wd:Report_Entry/wd:CF_PO_downpaymentValue"/></CF_PO_downpaymentValue>
            <CF_PO_downpaymentCurrency><xsl:value-of select="wd:Report_Entry/wd:CF_PO_downpaymentValue/@wd:Currency_Code"/></CF_PO_downpaymentCurrency>
            
            <!-- PR Custom Fields -->
            <CF_PR_grossVolumeCbm><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_grossVolumeCbm"/></CF_PR_grossVolumeCbm>
            <CF_PR_grossWeightKg><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_grossWeightKg"/></CF_PR_grossWeightKg>
            <CF_PR_oneERPortalRequisitionNumber><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_oneERPortalRequisitionNumber"/></CF_PR_oneERPortalRequisitionNumber>
            <CF_PR_phoneNo><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_phoneNo"/></CF_PR_phoneNo>
            <CF_PR_consigneeAddress><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_consigneeAddress"/></CF_PR_consigneeAddress>
            <CF_PR_shippingMarksLabels><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_shippingMarksLabels"/></CF_PR_shippingMarksLabels>
            <CF_PR_preAdviceEmail><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_preAdviceEmail"/></CF_PR_preAdviceEmail>
            <CF_PR_preAdviceContactName><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_preAdviceContactName"/></CF_PR_preAdviceContactName>
            <CF_PR_carrierShippingTerms><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_carrierShippingTerms"/></CF_PR_carrierShippingTerms>
            <CF_PR_receivingStockOwner><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_receivingStockOwner/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PR_receivingStockOwner>
            <CF_PR_processingBuyer><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_processingBuyer/wd:ID[@wd:type='WID']"/></CF_PR_processingBuyer>
            <CF_PR_receivingStockProgram><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_receivingStockProgram/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PR_receivingStockProgram>
            <CF_PR_downpaymentValue><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_downpaymentValue"/></CF_PR_downpaymentValue>
            <CF_PR_downpaymentCurrency><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_downpaymentValue/@wd:Currency_Code"/></CF_PR_downpaymentCurrency>
            <CF_PR_supplierShippingTerms><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_supplierShippingTerms"/></CF_PR_supplierShippingTerms>
            <CF_PR_shippingMethod><xsl:value-of select="wd:Report_Entry/wd:Order_Requisitions_group/wd:CF_PR_shippingMethod"/></CF_PR_shippingMethod>
            
        </root>
    </xsl:template>
    
</xsl:stylesheet>