<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" exclude-result-prefixes="#all"
    xmlns:lt="http://workday.com/2001/CodeSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map" 
    xmlns:loc="urn:com.workday.report/INT001_RPT_XTND_Get_Locations_Inbound"
    xmlns:ext="urn:com.workday.report/INT001_RPT_XTND_Get_LocationsExisting_Stock_Inbound"
    xmlns:pi="urn:com.workday.report/INT001_RPT_XTND_Get_PurchaseItem_Inbound"
    version="3.0">
    <xsl:output method="xml" encoding="UTF-8"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
   
    <xsl:param name="Integration_Run_Date"/>
    
    <xsl:accumulator name="LocNm" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="loc:lnm/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="LocNmAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="loc:id/text()" select="map:put($value, normalize-space(.), accumulator-before('LocNm'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Inm" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="pi:Inm/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="InmAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="pi:id/text()" select="map:put($value, normalize-space(.), accumulator-before('Inm'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ExtCur" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ext:cur/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ExtCurAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ext:pid/text()" select="map:put($value, normalize-space(.), accumulator-before('ExtCur'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Extohs" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ext:ohs/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ExtohsAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ext:pid/text()" select="map:put($value, normalize-space(.), accumulator-before('Extohs'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Extprice" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ext:price/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ExtpriceAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ext:pid/text()" select="map:put($value, normalize-space(.), accumulator-before('Extprice'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Extuom" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ext:uom/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ExtuomAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ext:pid/text()" select="map:put($value, normalize-space(.), accumulator-before('Extuom'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Extwl" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ext:wl/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ExtwlAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ext:pid/text()" select="map:put($value, normalize-space(.), accumulator-before('Extwl'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Extwid" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ext:wid/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ExtwidAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ext:pid/text()" select="map:put($value, normalize-space(.), accumulator-before('Extwid'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="UOM" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="UnitOfMeasure/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='UOM_EDI_Code_ID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="UOMAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="UnitOfMeasure/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('UOM'))"/>
    </xsl:accumulator>
    
    <xsl:template match="Aggregated">
        <Request>
            <xsl:apply-templates select="root/row/copy-of()" mode="in-memory"/>
        </Request>
    </xsl:template>    
    <xsl:template match="row" mode="in-memory">  
        <xsl:variable name="ItemId" select="ItemIdentifier"/>
        
        <xsl:variable name="ItemIdExist" select="accumulator-before('InmAcm')($ItemId)"/>
        <xsl:variable name="LocExist" select="accumulator-before('LocNmAcm')(WarehouseLocation)"/>
        <xsl:variable name="CurrentCurrency" select="accumulator-before('ExtCurAcm')($ItemId)"/>
        <xsl:variable name="Currentohs" select="accumulator-before('ExtohsAcm')($ItemId)"/>
        <xsl:variable name="CurrentPrice" select="accumulator-before('ExtpriceAcm')($ItemId)"/>
        <xsl:variable name="Currentuom" select="accumulator-before('ExtuomAcm')($ItemId)"/>
        <xsl:variable name="Currentwl" select="accumulator-before('ExtwlAcm')($ItemId)"/>
        <xsl:variable name="CurrentWid" select="accumulator-before('ExtwidAcm')($ItemId)"/> 
        <xsl:variable name="UOMIdExist" select="accumulator-before('UOMAcm')(UOM)"/>
        
          
        
        <xsl:choose>
            <xsl:when test="ItemIdentifier='' or not(exists(ItemIdentifier))">
                <xsl:message error-code="Missing ItemIdentifier" select="concat('Error: ItemIdentifier field is blank',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            <xsl:when test="$ItemIdExist='' or not(exists($ItemIdExist))">
                <xsl:message error-code="ItemIdentifier not valid" select="concat('Error: ItemIdentifier not available in WD',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            <xsl:when test="WarehouseLocation='' or not(exists(WarehouseLocation))">
                <xsl:message error-code="Missing Employee Id" select="concat('Error: WarehouseLocation field is blank',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            <xsl:when test="$LocExist='' or not(exists($LocExist))">
                <xsl:message error-code="Location Not Valid" select="concat('Error: Location not available in WD',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            <xsl:when test="OnHandStock !='' and not(exists(OnHandStock))">
                <xsl:message error-code="Missing Employee Id" select="concat('Error: OnHandStock field is blank',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            
            
            <xsl:when test="UOM='' or not(exists(UOM))">
                <xsl:message error-code="Missing Employee Id" select="concat('Error: UOM field is blank',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            <xsl:when test="$UOMIdExist='' or not(exists($UOMIdExist))">
                <xsl:message error-code="Invalid UOM" select="concat('Error: UOM is not available in WD',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="Price='' or not(exists(Price))">
                <xsl:message error-code="Missing Employee Id" select="concat('Error: Price field is blank',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            <xsl:when test="Currency='' or not(exists(Currency))">
                <xsl:message error-code="Missing Employee Id" select="concat('Error: Currency field is blank',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:message error-code="Missing Employee Id" select="concat('Success: Row Processed Successfully',',',ItemIdentifier,',',WarehouseLocation,',',OnHandStock,',',UOM,',',Price,',',Currency)"/>
                <xsl:if test="not($CurrentWid)">
                    <StockNotExist>
                        <purchaseItem>
                            <id><xsl:value-of select="$ItemIdExist"/></id>
                        </purchaseItem>
                        <warehouseLocation><xsl:value-of select="concat($LocExist,'&#xA;',WarehouseLocation)"/></warehouseLocation>
                        <onHandStock><xsl:value-of select="OnHandStock"/></onHandStock>
                        <uom><xsl:value-of select="concat($UOMIdExist,'&#xA;',UOM)"/></uom>
                        <validInstance>true</validInstance>
                        <price>
                            <currency><xsl:value-of select="Currency"/></currency>
                            <value>1</value>
                        </price>
                        <amount><xsl:value-of select="Price"/></amount>
                    </StockNotExist>    
                </xsl:if>
                
                <xsl:if test="$CurrentWid and ($Currentwl != WarehouseLocation or $Currentuom != UOM or $Currentohs != OnHandStock or $CurrentPrice != Price or $Currentwl != Currency)">
                    <StockExist>
                        <id><xsl:value-of select="$CurrentWid"/></id>
                        <warehouseLocation><xsl:value-of select="concat($LocExist,'&#xA;',WarehouseLocation)"/></warehouseLocation>
                        <onHandStock><xsl:value-of select="OnHandStock"/></onHandStock>
                        <uom><xsl:value-of select="concat($UOMIdExist,'&#xA;',UOM)"/></uom>
                        <price>
                            <currency><xsl:value-of select="Currency"/></currency>
                            <value>1</value>
                        </price>
                        <validInstance>true</validInstance>
                        <amount><xsl:value-of select="Price"/></amount>
                    </StockExist>    
                </xsl:if> 
                
            </xsl:otherwise>
        </xsl:choose>                   
    </xsl:template>
</xsl:stylesheet>
