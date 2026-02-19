<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:r1="urn:com.workday.report/INT323_Supplier_Invoices_without_Prepaid"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs xsi r1" version="3.0">

    <xsl:output indent="no"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory-copy" streamable="no" on-no-match="shallow-copy"/>

    <xsl:param name="ia.Version"/>
    <xsl:param name="ia.Comment"/>
    <xsl:param name="p.date"/>


    <!-- ********************************************************************** -->
    <!-- CreatePrepaidAmortization.xsl                                          -->
    <!-- Expected payload: Custom report output with supplier invoices to be    -->
    <!--    amortized.                                                          -->
    <!-- Expected behavior:                                                     -->
    <!--    Converts to submit prepaid spend amortization web service request   -->
    <!-- ********************************************************************** -->

    <xsl:template match="r1:Report_Data">
        <Agg>
            <xsl:iterate select="r1:Report_Entry">
                <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
            </xsl:iterate>
        </Agg>
    </xsl:template>

    <xsl:template match="r1:Inv_Line_No_Prepaid" mode="in-memory">
        <wd:Submit_Prepaid_Spend_Amortization_Request wd:version="{$ia.Version}">
            <wd:Business_Process_Parameters>
                <wd:Auto_Complete>true</wd:Auto_Complete>
                <xsl:if test="$ia.Comment != ''">
                    <wd:Comment_Data>
                        <wd:Comment>
                            <xsl:value-of select="$ia.Comment"/>
                        </wd:Comment>
                    </wd:Comment_Data>
                </xsl:if>
            </wd:Business_Process_Parameters>
            <wd:Prepaid_Spend_Amortization_Data>
                <wd:Accounting_Date>
                    <xsl:value-of select="$p.date"/>
                </wd:Accounting_Date>
                <wd:Supplier_Invoice_Reference>
                    <wd:ID wd:type="WID">
                        <xsl:value-of select="r1:Supplier_Invoice_Document/r1:ID[@r1:type = 'WID']"
                        />
                    </wd:ID>
                </wd:Supplier_Invoice_Reference>
            </wd:Prepaid_Spend_Amortization_Data>
        </wd:Submit_Prepaid_Spend_Amortization_Request>
    </xsl:template>

</xsl:stylesheet>
