<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>

    <xsl:param name="p.OperationConcat"/>

    <xsl:template match="wd:Response_Data">
        <wd:Response_Data>
            <!-- Loop through xmls -->

            <xsl:apply-templates select="*"/>

        </wd:Response_Data>
    </xsl:template>

    <!--
        Value-type output
        -->

    <xsl:template match="wd:Customer_Invoice_Data | wd:Journal_Entry_Data">
        <xsl:element name="wd:{this:getElementName($p.OperationConcat, local-name())}">
            <xsl:copy-of select="*"/>
        </xsl:element>
    </xsl:template>

    <!-- 
        This variable contains a mapping from input element name to output element name.  We can use this
        to provide common template handling of reference or value types without needing to produce a
        separate template for each.  Note that only element names that are different are necessary here.
    -->

    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)"
        select="map{
        'Get_Customer_Invoices_Request/Submit_Customer_Invoice_Adjustment_Request':'Customer_Invoice_Adjustment_Data',
        'Get_Journals_Request/Submit_Accounting_Journal_Request':'Accounting_Journal_Data',
        'Get_Journals_Request/Import_Accounting_Journal_Request':'Accounting_Journal_Data'}"/>

    <!-- 
        Checks to see if map returns anything. If not uses local-name 
    -->
    <xsl:function name="this:getElementName" as="xs:string">
        <xsl:param name="parameter1" as="xs:string"/>
        <xsl:param name="elementname" as="xs:string"/>
        <xsl:choose>
            <xsl:when test="$ReplacementGroupElementMap($parameter1)">
                <xsl:sequence select="$ReplacementGroupElementMap($parameter1)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:sequence select="$elementname"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

</xsl:stylesheet>
