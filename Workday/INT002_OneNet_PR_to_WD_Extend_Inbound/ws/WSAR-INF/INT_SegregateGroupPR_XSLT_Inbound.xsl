<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:wd="urn:com.workday/bsvc"    
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="3.0"
    xmlns:j="http://www.w3.org/2005/xpath-functions">    
    <xsl:strip-space elements="*"/>
    
    <xsl:template match="Request">
        <Request>
            
            <xsl:for-each-group select="MLC" group-by="oneERPortalRequestNumber">
                <MLC>
                    <Header>                        
                        <company>
                            <id><xsl:value-of select="company/id"/></id>
                        </company>
                        <companyCd><xsl:value-of select="companyCd"/></companyCd>
                        <externalRequestingOrganization><xsl:value-of select="externalRequestingOrganization"/></externalRequestingOrganization>
                        <oneERPortalRequestNumber><xsl:value-of select="oneERPortalRequestNumber"/></oneERPortalRequestNumber>
                        <requestedDeliveryDate><xsl:value-of select="requestedDeliveryDate"/></requestedDeliveryDate>
                        <xsl:if test="not(emergencyEvent='' or not(exists(emergencyEvent)))">
                            <emergencyEvent><xsl:value-of select="emergencyEvent"/></emergencyEvent>
                        </xsl:if>
                        <internalMemo><xsl:value-of select="SCC.Requisition.Comments"/></internalMemo>
                        <xsl:if test="not(purposeCode='' or not(exists(purposeCode)))">
                            <purposeCode><xsl:value-of select="purposeCode"/></purposeCode>
                        </xsl:if>
                        <xsl:if test="not(shipToAddress/id='' or not(exists(shipToAddress/id)))">
                            <shipToAddress>
                                <id><xsl:value-of select="shipToAddress/id"/></id>
                            </shipToAddress>
                        </xsl:if>                        
                    </Header>
                    <xsl:for-each select="current-group()">
                    <Lines>
                        <Line1>
                            
                            <requestedDeliveryDate><xsl:value-of select="requestedDeliveryDate"/></requestedDeliveryDate>
                            <genericItem><xsl:value-of select="genericItem"/></genericItem>
                            <xsl:if test="purchaseItem">
                                <purchaseItem>
                                    <id><xsl:value-of select="purchaseItem"/></id>
                                </purchaseItem>
                            </xsl:if>
                            <requestedQuantity><xsl:value-of select="requestedQuantity"/></requestedQuantity>
                            <unitOfMeasure><xsl:value-of select="unitOfMeasure"/></unitOfMeasure>   
                            <lineNumber><xsl:value-of select="lineNumber"/></lineNumber>
                            <lineOrder><xsl:value-of select="lineOrder"/></lineOrder>
                            <totalAmount>
                                <value><xsl:value-of select="totalAmount/value"/></value>
                                <currency><xsl:value-of select="totalAmount/currency"/></currency>
                            </totalAmount>
                            <supplierShippingTerm><xsl:value-of select="supplierShippingTerm"/></supplierShippingTerm>
                            
                        </Line1>
                        
                        <Line2>
                            
                            <internalMemo><xsl:value-of select="internalMemo"/></internalMemo>
                            <erPortalRequestLineNumber><xsl:value-of select="erPortalRequestLineNumber"/></erPortalRequestLineNumber>
                            <unitCostAmount><xsl:value-of select="unitCostAmount"/></unitCostAmount>    
                        </Line2>
                        <rowid><xsl:value-of select="rowid"/></rowid>
                    </Lines>
                    </xsl:for-each>
                </MLC>
            </xsl:for-each-group>                
        </Request>
    </xsl:template>          
</xsl:stylesheet>