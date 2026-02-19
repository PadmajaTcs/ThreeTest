<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" exclude-result-prefixes="#all"
    xmlns:lt="http://workday.com/2001/CodeSchema"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map" 
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:ee="urn:com.workday.report/INT002_RPT_XTND_Get_EmergencyEvent_Inbound" 
    xmlns:pi="urn:com.workday.report/INT001_RPT_XTND_Get_PurchaseItem_Inbound"
    version="3.0">
    <xsl:output method="xml" encoding="UTF-8"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
   
    <xsl:param name="Integration_Run_Date"/>
    
    
    
    <xsl:accumulator name="cmp" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="Company/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='WID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="cmpAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="Company/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('cmp'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="cmpCd" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="Company/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='Company_Reference_ID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="cmpCdAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="Company/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('cmpCd'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="sps" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="Sponsor/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='Sponsor_ID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="spsAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="Sponsor/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('sps'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="pcd" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="Purposecd/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='Custom_Worktag_3_ID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="pcdAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="Purposecd/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('pcd'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Loc" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="Location/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='WID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="LocAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="Location/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('Loc'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="ship" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="Shipping/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='Shipping_Terms_ID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="shipAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="Shipping/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('ship'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="UOM" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="UnitOfMeasure/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Reference/wd:ID[@wd:type='UOM_EDI_Code_ID']/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="UOMAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="UnitOfMeasure/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor/text()" select="map:put($value, normalize-space(.), accumulator-before('UOM'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Emer" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ee:nm/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="EmerAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ee:id/text()" select="map:put($value, normalize-space(.), accumulator-before('Emer'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Inm" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="pi:Inm/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="InmAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="pi:id/text()" select="map:put($value, normalize-space(.), accumulator-before('Inm'))"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="Idesc" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="pi:desc/text()" select="normalize-space(.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="IdescAcm" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="pi:id/text()" select="map:put($value, normalize-space(.), accumulator-before('Idesc'))"/>
    </xsl:accumulator>
    
    
    <xsl:template match="MasterAggregated">
        <Request>
            <xsl:apply-templates select="root/root/row/copy-of()" mode="in-memory"/>
        </Request>
    </xsl:template>    
    <xsl:template match="row" mode="in-memory">  
        <xsl:variable name="IncotermLocation" select="concat(LineIncoTerms,IncoTermsLocation)"/>
        
        <xsl:variable name="CmpIdExist" select="accumulator-before('cmpAcm')(is:integrationMapReverseLookup(string('ExternalCompany'),string(PurchasingOrgEnterpriseName)))"/>
        <xsl:variable name="SponsorIdExist" select="accumulator-before('spsAcm')(RequestingOrgEnterpriseName)"/>
        <xsl:variable name="ItemExist" select="accumulator-before('InmAcm')(ItemName)"/>
        <xsl:variable name="GenericItemExist" select="accumulator-before('InmAcm')(GenericItemName)"/>
        <xsl:variable name="GenericItemDesc" select="accumulator-before('IdescAcm')(GenericItemName)"/>
        <xsl:variable name="PCIdExist" select="accumulator-before('pcdAcm')(PurposeCode)"/>
        <xsl:variable name="LocationIdExist" select="accumulator-before('LocAcm')(LineShipToSiteName)"/>
        <xsl:variable name="UOMIdExist" select="accumulator-before('UOMAcm')(QuantityUOM)"/>
        <xsl:variable name="ShppingIdExist" select="accumulator-before('shipAcm')($IncotermLocation)"/>
        <xsl:variable name="EmergnecyIdExist" select="accumulator-before('EmerAcm')(EmergencyCodeName)"/>
        <xsl:variable name="EmergnecyIdExist" select="accumulator-before('EmerAcm')(EmergencyCodeName)"/>
               
                  
        
        <xsl:choose>
            <xsl:when test="PurchasingOrgEnterpriseName='' or not(exists(PurchasingOrgEnterpriseName))">
                <xsl:message error-code="Missing PurchasingOrgEnterpriseName" select="concat('Error: PurchasingOrgEnterpriseName field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="$CmpIdExist='' or not(exists($CmpIdExist))">
                <xsl:message error-code="Invalid PurchasingOrgEnterpriseName" select="concat('Error: PurchasingOrgEnterpriseName is not available in WD',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            
            <xsl:when test="RequestingOrgEnterpriseName='' or not(exists(RequestingOrgEnterpriseName))">
                <xsl:message error-code="Missing PurchasingOrgEnterpriseName" select="concat('Error: RequestingOrgEnterpriseName field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="$SponsorIdExist='' or not(exists($SponsorIdExist))">
                <xsl:message error-code="Invalid PurchasingOrgEnterpriseName" select="concat('Error: RequestingOrgEnterpriseName is not available in WD',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            
            <xsl:when test="GenericItemName='' or not(exists(GenericItemName))">
                <xsl:message error-code="Missing GenericItemName" select="concat('Error: GenericItemName field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="$GenericItemExist='' or not(exists($GenericItemExist))">
                <xsl:message error-code="Invalid GenericItemName" select="concat('Error: GenericItemName is not available in WD',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            
            <xsl:when test="RequisitionNumber='' or not(exists(RequisitionNumber))">
                <xsl:message error-code="Missing RequisitionNumber" select="concat('Error: RequisitionNumber field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="LineNumber='' or not(exists(LineNumber))">
                <xsl:message error-code="Missing GenericItemName" select="concat('Error: LineNumber field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="RequestedDeliveryDate='' or not(exists(RequestedDeliveryDate)) or not(substring(RequestedDeliveryDate,1,10) castable as xs:date)">
                <xsl:message error-code="Missing GenericItemName" select="concat('Error: RequestedDeliveryDate field is Invalid',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="QuantityAmount='' or not(exists(QuantityAmount))">
                <xsl:message error-code="Missing QuantityAmount" select="concat('Error: QuantityAmount field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="QuantityUOM='' or not(exists(QuantityUOM))">
                <xsl:message error-code="Missing QuantityUOM" select="concat('Error: QuantityUOM field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="$UOMIdExist='' or not(exists($UOMIdExist))">
                <xsl:message error-code="Invalid UOM" select="concat('Error: QuantityUOM is not available in WD',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="Currency='' or not(exists(Currency))">
                <xsl:message error-code="Missing Currency" select="concat('Error: Currency field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <!-- 
            <xsl:when test="SCC.Requisition.Comments='' or not(exists(SCC.Requisition.Comments))">
                <xsl:message error-code="Missing SCC.Requisition.Comments" select="concat('SCC.Requisition.Comments field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
             -->
            <xsl:when test="TargetLineAmount='' or not(exists(TargetLineAmount))">
                <xsl:message error-code="Missing TargetLineAmount" select="concat('Error: TargetLineAmount field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <xsl:when test="TargetPrice='' or not(exists(TargetPrice))">
                <xsl:message error-code="Missing TargetPrice" select="concat('Error: GenericItemName field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
            <!-- 
            <xsl:when test="SCC.RequisitionLine.Comments='' or not(exists(SCC.RequisitionLine.Comments))">
                <xsl:message error-code="Missing SCC.RequisitionLine.Comments" select="concat('SCC.RequisitionLine.Comments field is blank',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
            </xsl:when>
             -->
            <xsl:otherwise>
                <xsl:message error-code="Missing TargetPrice" select="concat('Success: Row Processed Successfully',',',PurchasingOrgEnterpriseName,',',PurchasingOrgName,',',RequestingOrgEnterpriseName,',',RequestingOrgName,',',RequisitionNumber,',',LineNumber)"/>
                <MLC>                                            
                       <company>
                           <id><xsl:value-of select="$CmpIdExist"/></id>
                        </company>
                    <companyCd><xsl:value-of select="accumulator-before('cmpCdAcm')(is:integrationMapReverseLookup(string('ExternalCompany'),string(PurchasingOrgEnterpriseName)))"/></companyCd>
                        <externalRequestingOrganization><xsl:value-of select="concat($SponsorIdExist,'&#xA;',RequestingOrgEnterpriseName)"/></externalRequestingOrganization>
                            <oneERPortalRequestNumber><xsl:value-of select="RequisitionNumber"/></oneERPortalRequestNumber>
                            <requestedDeliveryDate><xsl:value-of select="substring(RequestedDeliveryDate,1,10)"/></requestedDeliveryDate>
                        <xsl:if test="not($EmergnecyIdExist='' or not(exists($EmergnecyIdExist)))">
                                <emergencyEvent><xsl:value-of select="concat($EmergnecyIdExist,'&#xA;',EmergencyCodeName)"/></emergencyEvent>
                            </xsl:if>
                            <internalMemo><xsl:value-of select="SCC.Requisition.Comments"/></internalMemo>
                        <xsl:if test="not($PCIdExist='' or not(exists($PCIdExist)))">
                            <purposeCode><xsl:value-of select="concat($PCIdExist,'&#xA;',PurposeCode)"/></purposeCode>
                        </xsl:if>
                        <xsl:if test="not($LocationIdExist='' or not(exists($LocationIdExist)))">
                            <shipToAddress>
                                <id><xsl:value-of select="$LocationIdExist"/></id>
                            </shipToAddress>
                        </xsl:if>                                                    
                            <genericItem><xsl:value-of select="concat($GenericItemExist,'&#xA;',GenericItemName,' ',$GenericItemDesc)"/></genericItem>
                            <xsl:if test="$ItemExist">
                            <purchaseItem>
                                <id><xsl:value-of select="$ItemExist"/></id>
                            </purchaseItem>
                            </xsl:if>
                    <lineNumber><xsl:value-of select="format-number(LineNumber, '000000')"/></lineNumber>
                    <lineOrder><xsl:value-of select="LineNumber"/></lineOrder>
                            <requestedQuantity><xsl:value-of select="QuantityAmount"/></requestedQuantity>
                            <unitOfMeasure><xsl:value-of select="concat($UOMIdExist,'&#xA;',QuantityUOM)"/></unitOfMeasure>                            
                            <totalAmount>
                                <value><xsl:value-of select="TargetLineAmount"/></value>
                                <currency><xsl:value-of select="Currency"/></currency>
                            </totalAmount>
                            <supplierShippingTerm><xsl:value-of select="$IncotermLocation"/></supplierShippingTerm>
                            <internalMemo><xsl:value-of select="SCC.RequisitionLine.Comments"/></internalMemo>
                            <erPortalRequestLineNumber><xsl:value-of select="LineNumber"/></erPortalRequestLineNumber>
                            <unitCostAmount><xsl:value-of select="TargetPrice"/></unitCostAmount>                    
                    <rowid><xsl:value-of select="concat(RequisitionNumber,LineNumber)"/></rowid>
                </MLC>
                
            </xsl:otherwise>
        </xsl:choose>  
          
          
    </xsl:template>
</xsl:stylesheet>

