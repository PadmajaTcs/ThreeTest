<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    version="1.0"
    xmlns:wd="urn:com.workday.report/CR_INT343_Purchase_Order"
    exclude-result-prefixes="wd">
    
    <xsl:param name="PO_Line_WID" />
    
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
            
            <PO_Line_WID>
                <xsl:value-of select="$PO_Line_WID"/>
            </PO_Line_WID>

            <!-- PO Line Custom Fields -->
            <CF_PO_LINE_costRecoveryFlag><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_costRecoveryFlag"/></CF_PO_LINE_costRecoveryFlag>
            
			<CF_PO_LINE_oneERPortalRequisitionLineNumber><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_oneERPortalRequisitionLineNumber"/></CF_PO_LINE_oneERPortalRequisitionLineNumber>
			
			<CF_PO_LINE_dangerousGoods><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_dangerousGoods"/></CF_PO_LINE_dangerousGoods>
			
			<CF_PO_LINE_shippingVolumeCbm><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_shippingVolumeCbm"/></CF_PO_LINE_shippingVolumeCbm>
			
			<CF_PO_LINE_shippingWeightKg><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_shippingWeightKg"/></CF_PO_LINE_shippingWeightKg>
			
			<CF_PO_LINE_options><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_options"/></CF_PO_LINE_options>
			
			<CF_PO_LINE_nonTangibleServiceLineRefAssociatedToGoodsLineRefForAssets><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_nonTangibleServiceLineRefAssociatedToGoodsLineRefForAssets"/></CF_PO_LINE_nonTangibleServiceLineRefAssociatedToGoodsLineRefForAssets>
			
			<CF_PO_LINE_associatedPFILineRef><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_associatedPFILineRef"/></CF_PO_LINE_associatedPFILineRef>
			
			<CF_PO_LINE_priceValidFrom><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_priceValidFrom"/></CF_PO_LINE_priceValidFrom>
			
			<CF_PO_LINE_priceValidTo><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_priceValidTo"/></CF_PO_LINE_priceValidTo>
			
			<CF_PO_LINE_countryOfOrigin><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_countryOfOrigin"/></CF_PO_LINE_countryOfOrigin>
			
			<CF_PO_LINE_sendingStockProgram><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PO_LINE_sendingStockProgram/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PO_LINE_sendingStockProgram>
			
			<CF_PO_LINE_sendingStockOwner><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID']= $PO_Line_WID]/wd:CF_PO_LINE_sendingStockOwner/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PO_LINE_sendingStockOwner>

            
			<!-- PR Line Custom Fields -->
            <CF_PR_LINE_costRecoveryFlag><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_costRecoveryFlag"/></CF_PR_LINE_costRecoveryFlag>
            
            <CF_PR_LINE_oneERPortalRequisitionLineNumber><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_oneERPortalRequisitionLineNumber"/></CF_PR_LINE_oneERPortalRequisitionLineNumber>
            
            <CF_PR_LINE_dangerousGoods><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_dangerousGoods"/></CF_PR_LINE_dangerousGoods>
            
            <CF_PR_LINE_shippingVolumeCbm><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_shippingVolumeCbm"/></CF_PR_LINE_shippingVolumeCbm>
            
            <CF_PR_LINE_shippingWeightKg><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_shippingWeightKg"/></CF_PR_LINE_shippingWeightKg>
            
            <CF_PR_LINE_options><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_options"/></CF_PR_LINE_options>
            
            <CF_PR_LINE_nonTangibleServiceLineRefAssociatedToGoodsLineRefForAssets><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_nonTangibleServiceLineRefAssociatedToGoodsLineRefForAssets"/></CF_PR_LINE_nonTangibleServiceLineRefAssociatedToGoodsLineRefForAssets>
            
            <CF_PR_LINE_associatedPFILineRef><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_associatedPFILineRef"/></CF_PR_LINE_associatedPFILineRef>
            
            <CF_PR_LINE_priceValidFrom><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_priceValidFrom"/></CF_PR_LINE_priceValidFrom>
                        
            <CF_PR_LINE_priceValidTo><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_priceValidTo"/></CF_PR_LINE_priceValidTo>
            
            <CF_PR_LINE_countryOfOrigin><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_countryOfOrigin"/></CF_PR_LINE_countryOfOrigin>
            
            <CF_PR_LINE_sendingStockProgram><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_sendingStockProgram/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PR_LINE_sendingStockProgram>
            
            <CF_PR_LINE_sendingStockOwner><xsl:value-of select="wd:Report_Entry/wd:Purchase_Order_Line_group[wd:PO_Line_WID/wd:ID[@wd:type='WID'] = $PO_Line_WID]/wd:CF_PR_LINE_sendingStockOwner/wd:ID[@wd:type='Custom_List__Value_Alias']"/></CF_PR_LINE_sendingStockOwner>
            
            
			
        </root>
    </xsl:template>
    
</xsl:stylesheet>