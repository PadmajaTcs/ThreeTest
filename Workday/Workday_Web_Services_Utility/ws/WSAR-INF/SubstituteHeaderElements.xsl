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
        Matching on parent response element node to change
        -->
    
    <xsl:template match="wd:Customer_Invoice_Data | wd:Journal_Entry_Data | wd:Requisition_data | wd:Customer_Contract/wd:Customer_Contract_Data">
        <xsl:element name="wd:{this:getElementName(concat($p.OperationConcat,'/', local-name()),local-name())}">
            <xsl:copy-of select="*"/>
        </xsl:element>
    </xsl:template>
    
    <!--
        Matching on value based response element node to change
        -->
    
    <xsl:template match="wd:Reference_ID | wd:Name">
        <xsl:element name="wd:{this:getElementName(concat($p.OperationConcat,'/', local-name()),local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>
    
    <!-- 
        This variable contains a mapping from input element name which is the get response in this case to output element name which would be the submit response.
    -->
    
    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)"
        select="map{
        'Get_Customer_Invoices_Request/Submit_Customer_Invoice_Adjustment_Request/Customer_Invoice_Data':'Customer_Invoice_Adjustment_Data',
        'Get_Journals_Request/Submit_Accounting_Journal_Request/Journal_Entry_Data':'Accounting_Journal_Data',
        'Get_Journals_Request/Import_Accounting_Journal_Request/Journal_Entry_Data':'Accounting_Journal_Data',
        'Get_Requisitions_Request/Submit_Requisition_Request/Requisition_data':'Requisition_Data',
        'Get_Organizations_Request/Organization_Add_Update/Name':'Organization_Name',
        'Get_Organizations_Request/Organization_Add_Update/Reference_ID':'Organization_Reference_ID'}"/>
    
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
