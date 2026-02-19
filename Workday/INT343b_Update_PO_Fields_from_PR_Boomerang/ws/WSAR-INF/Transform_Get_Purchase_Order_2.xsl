<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
	xmlns:wd="urn:com.workday/bsvc"
	xmlns:etv="urn:com.workday/etv">
	

	<xsl:param name="pPurchaseOrder_WID"/>
	<xsl:param name="pShipping_Method_ID"/>
	<xsl:param name="pShipping_Terms_ID"/>
	
	<xsl:template match="/">

		<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
		    <env:Body xmlns:wd="urn:com.workday/bsvc" xmlns:etv="urn:com.workday/etv">
		        <wd:Submit_Purchase_Order_Request wd:Add_Only="false" wd:version="v42.1">
		            <wd:Purchase_Order_Reference>
		                <wd:ID wd:type="WID"><xsl:value-of select="$pPurchaseOrder_WID"/></wd:ID>
		            </wd:Purchase_Order_Reference>
		            <wd:Business_Process_Parameters>
		                <wd:Auto_Complete>true</wd:Auto_Complete>
		            </wd:Business_Process_Parameters>

					<wd:Purchase_Order_Data>
						<wd:Submit>true</wd:Submit>
						<wd:Locked_in_Workday>false</wd:Locked_in_Workday>
						<wd:Submit>true</wd:Submit>
						
						<xsl:if test="$pShipping_Terms_ID">
		                <wd:Shipping_Terms_Reference>
		                    <wd:ID wd:type="Shipping_Terms_ID"><xsl:value-of select="$pShipping_Terms_ID"/></wd:ID>
		                </wd:Shipping_Terms_Reference>
		                </xsl:if>
		                
		                <xsl:if test="$pShipping_Method_ID">
		                <wd:Shipping_Method_Reference>
		                    <wd:ID wd:type="Shipping_Method_ID"><xsl:value-of select="$pShipping_Method_ID"/></wd:ID>
		                </wd:Shipping_Method_Reference>
						</xsl:if>
						
						<xsl:apply-templates select="/env:Envelope/env:Body/wd:Get_Purchase_Orders_Response/wd:Response_Data/wd:Purchase_Order/wd:Purchase_Order_Data/node()"/>
			
					</wd:Purchase_Order_Data>
			
		        </wd:Submit_Purchase_Order_Request>
		    </env:Body>
		</env:Envelope>

	</xsl:template>
	
	
    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
     <!-- Template to exclude Tags -->
	<xsl:template match="wd:Purchase_Order_Reference|wd:Purchase_Order_Data/wd:Exclude_From_Mass_Close|wd:Purchase_Order_Data/wd:Purchase_Order_Document_Status_Reference|wd:Auto_Sourced|wd:Purchase_Order_Data/wd:Down_Payment_Terms_Information_Data|wd:Purchase_Order_Data/wd:Requisition_Type_Reference|wd:Purchase_Order_Data/wd:Goods_Line_Data/wd:Alternate_Item_Identifiers_Data"/>
    <xsl:template match="wd:Purchase_Order_Data/wd:Shipping_Terms_Reference|wd:Purchase_Order_Data/wd:Shipping_Method_Reference"/>
	
	
	<!-- Template to rename <wd:Goods_Line_Data> to <wd:Goods_Line_Replacement_Data> -->
    <xsl:template match="wd:Purchase_Order_Data/wd:Goods_Line_Data">
        <wd:Goods_Line_Replacement_Data>
            <xsl:apply-templates select="@*|node()"/>
        </wd:Goods_Line_Replacement_Data>
    </xsl:template>
	
	<!-- Template to rename <wd:Service_Line_Data> to <wd:Service_Line_Replacement_Data> -->
    <xsl:template match="wd:Purchase_Order_Data/wd:Service_Line_Data">
        <wd:Service_Line_Replacement_Data>
            <xsl:apply-templates select="@*|node()"/>
        </wd:Service_Line_Replacement_Data>
    </xsl:template>

	<!-- Template to rename <wd:Deliverables_Line_Data> to <wd:Deliverables_Line_Replacement_Data> -->
    <xsl:template match="wd:Purchase_Order_Data/wd:Deliverables_Line_Data">
        <wd:Deliverables_Line_Replacement_Data>
            <xsl:apply-templates select="@*|node()"/>
        </wd:Deliverables_Line_Replacement_Data>
    </xsl:template>
    
	<!-- Template to rename <wd:Order-From_Supplier_Connection_Reference> to <wd:Order_From_Supplier_Connection_Reference> -->
    <xsl:template match="wd:Purchase_Order_Data/wd:Order-From_Supplier_Connection_Reference">
        <wd:Order_From_Supplier_Connection_Reference>
            <xsl:apply-templates select="@*|node()"/>
        </wd:Order_From_Supplier_Connection_Reference>
    </xsl:template>
    
</xsl:stylesheet>
