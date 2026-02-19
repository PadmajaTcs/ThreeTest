<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
                xmlns:wd="urn:com.workday/bsvc"
                xmlns:xsd="http://www.w3.org/2001/XMLSchema"
                exclude-result-prefixes="xsd"
                version="1.0">

    <!-- Copy the fixed header structure -->
    <xsl:template match="/">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Submit_Requisition_Request wd:Add_Only="false" wd:version="v42.2">
                    <wd:Requisition_Reference>
                        <xsl:copy-of select="//wd:Requisition_Reference/wd:ID[@wd:type='WID']"/>
                    </wd:Requisition_Reference>
                    <wd:Business_Process_Parameters>
                        <wd:Auto_Complete>false</wd:Auto_Complete>
                    </wd:Business_Process_Parameters>
                    <wd:Requisition_Data>
                        <wd:Submit>true</wd:Submit>
						<xsl:apply-templates select="//wd:Requisition_data/node()"/>
					</wd:Requisition_Data>
                </wd:Submit_Requisition_Request>
            </env:Body>
        </env:Envelope>
    </xsl:template>

    <!-- Copy and transform wd:Requisition_data content -->
    <xsl:template match="wd:Requisition_data">
      
			<wd:Requisition_Data>
				<wd:Submit>false</wd:Submit>
				<xsl:copy>
					<xsl:apply-templates select="@*|node()"/>
				</xsl:copy>
			</wd:Requisition_Data>
     
    </xsl:template>

    <!-- Process wd:Item_Request_Line_Data -->
    <xsl:template match="wd:Item_Request_Line_Data">
        <xsl:variable name="requestedDeliveryDate" select="wd:Requested_Delivery_Date"/>
        <xsl:copy>
            <xsl:apply-templates select="@*|node()[not(self::wd:Budget_Date)]"/>
            <xsl:choose>
                <xsl:when test="$requestedDeliveryDate and not(wd:Budget_Date)">
                    <wd:Budget_Date>
                        <xsl:value-of select="$requestedDeliveryDate"/>
                    </wd:Budget_Date>
                </xsl:when>
                <xsl:when test="$requestedDeliveryDate and wd:Budget_Date">
                    <wd:Budget_Date>
                        <xsl:value-of select="$requestedDeliveryDate"/>
                    </wd:Budget_Date>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:apply-templates select="wd:Budget_Date"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:copy>
    </xsl:template>

    <!-- Process wd:Service_Request_Line_Data -->
    <xsl:template match="wd:Service_Request_Line_Data">
        <xsl:variable name="endDate" select="wd:End_Date"/>
        <xsl:copy>
            <xsl:apply-templates select="@*|node()[not(self::wd:Budget_Date)]"/>
            <xsl:choose>
                <xsl:when test="$endDate and not(wd:Budget_Date)">
                    <wd:Budget_Date>
                        <xsl:value-of select="$endDate"/>
                    </wd:Budget_Date>
                </xsl:when>
                <xsl:when test="$endDate and wd:Budget_Date">
                    <wd:Budget_Date>
                        <xsl:value-of select="$endDate"/>
                    </wd:Budget_Date>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:apply-templates select="wd:Budget_Date"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:copy>
    </xsl:template>

    <!-- Ignore wd:Source_This_Line elements -->
    <xsl:template match="wd:Source_This_Line"/>

    <!-- Copy other elements unchanged -->
    <xsl:template match="*">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>

    <!-- Copy attributes unchanged -->
    <xsl:template match="@*">
        <xsl:copy/>
    </xsl:template>

</xsl:stylesheet>
