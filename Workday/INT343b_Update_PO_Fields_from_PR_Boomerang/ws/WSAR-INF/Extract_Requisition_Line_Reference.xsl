<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
	xmlns:wd="urn:com.workday/bsvc"
	xmlns:etv="urn:com.workday/etv">
	
	<xsl:param name="pPurchaseOrder_WID"/>
	<xsl:param name="pDocument_Number"/>
	<xsl:param name="pCompany_Reference"/>
	<xsl:param name="pSupplier_Reference"/>
	<xsl:param name="pDocument_Date"/>
	<xsl:param name="pShipping_Method_ID"/>
	<xsl:param name="pShipping_Terms_ID"/>
	

      <!-- Identity template to copy everything by default -->
    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
    <!-- Template to match wd:Report_Data and process its specific children -->
    <xsl:template match="env:Envelope">
        <xsl:copy>
            <xsl:apply-templates select="env:Body/wd:Get_Purchase_Orders_Response/wd:Response_Data/wd:Purchase_Order/wd:Purchase_Order_Data"/>
        </xsl:copy>
    </xsl:template>

    <!-- Template to process Report_Entry and wrap its children in root element -->
    <xsl:template match="wd:Purchase_Order_Data">

    <env:Body>
        <wd:Submit_Purchase_Order_Request
            xmlns:wd="urn:com.workday/bsvc"
            wd:Add_Only="false"
            wd:version="v42.1">
            <wd:Purchase_Order_Reference>
                <wd:ID wd:type="WID"><xsl:value-of select="$pPurchaseOrder_WID"/></wd:ID>
            </wd:Purchase_Order_Reference>
            <wd:Business_Process_Parameters>
                <wd:Auto_Complete>true</wd:Auto_Complete>
            </wd:Business_Process_Parameters>
            <wd:Purchase_Order_Data>
                <wd:Submit>true</wd:Submit>
                <wd:Locked_in_Workday>false</wd:Locked_in_Workday>
                <wd:Document_Number><xsl:value-of select="$pDocument_Number"/></wd:Document_Number>
                <wd:Company_Reference>
                    <wd:ID wd:type="WID"><xsl:value-of select="$pCompany_Reference"/></wd:ID>
                </wd:Company_Reference>
                <wd:Supplier_Reference>
                    <wd:ID wd:type="WID"><xsl:value-of select="$pSupplier_Reference"/></wd:ID>
                </wd:Supplier_Reference>
                <wd:Document_Date><xsl:value-of select="$pDocument_Date"/></wd:Document_Date>
                <wd:Shipping_Terms_Reference>
                    <wd:ID wd:type="Shipping_Terms_ID"><xsl:value-of select="$pShipping_Terms_ID"/></wd:ID>
                </wd:Shipping_Terms_Reference>
                <wd:Shipping_Method_Reference>
                    <wd:ID wd:type="Shipping_Method_ID"><xsl:value-of select="$pShipping_Method_ID"/></wd:ID>
                </wd:Shipping_Method_Reference>
                
                
            <xsl:apply-templates select="wd:Service_Line_Data | wd:Goods_Line_Data"/>
            
            </wd:Purchase_Order_Data>
        </wd:Submit_Purchase_Order_Request>
    </env:Body>

    </xsl:template>

    <!-- Template to rename Service_Line_Data to SLD -->
    <xsl:template match="wd:Service_Line_Data">
        <wd:Service_Line_Replacement_Data>
            <xsl:apply-templates select="*"/>
        </wd:Service_Line_Replacement_Data>
    </xsl:template>

    <!-- Template to rename Purchase_Order_Line_group to POL -->
    <xsl:template match="wd:Goods_Line_Data">
        <wd:Goods_Line_Replacement_Data>
            <xsl:apply-templates select="*"/>
        </wd:Goods_Line_Replacement_Data>
    </xsl:template>
    
    
    
    
    
    
    <!-- Match the root element and create the new root structure -->
    <xsl:template match="/env:Envelope/env:Body/wd:Get_Purchase_Orders_Response/wd:Response_Data/wd:Purchase_Order">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
            <wd:root>
                <xsl:apply-templates select="wd:Purchase_Order_Data/*"/>
            </wd:root>
        </xsl:copy>
    </xsl:template>
    
    <!-- Match specific elements and rename them -->
    <xsl:template match="wd:Service_Line_Data">
        <wd:Service_Line_Replacement_Data>
            <xsl:apply-templates select="@*|node()"/>
        </wd:Service_Line_Replacement_Data>
    </xsl:template>
    
    <xsl:template match="wd:Goods_Line_Data">
        <wd:Goods_Line_Replacement_Data>
            <xsl:apply-templates select="@*|node()"/>
        </wd:Goods_Line_Replacement_Data>
    </xsl:template>
    
    <xsl:template match="wd:Deliverables_Line_Data">
        <wd:Deliverables_Line_Replacement_Data>
            <xsl:apply-templates select="@*|node()"/>
        </wd:Deliverables_Line_Replacement_Data>
    </xsl:template>

    <!-- Copy attributes and text nodes as-is -->
    <xsl:template match="@*|text()">
        <xsl:copy/>
    </xsl:template>
    
    
    
    
    
</xsl:stylesheet>
