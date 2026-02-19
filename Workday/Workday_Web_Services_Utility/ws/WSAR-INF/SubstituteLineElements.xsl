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
    
    <xsl:template match="wd:Journal_Entry_Line_Data | wd:Goods_Line_Data | wd:Deliverables_Line_Data | wd:Service_Line_Data">
        <xsl:element name="wd:{this:getElementName(concat($p.OperationConcat,'/',local-name()), local-name())}">
            <xsl:copy-of select="*"/>
        </xsl:element>
    </xsl:template>
    
    <!--
        Matching on value based response element node to change
        -->
    
    <xsl:template match="wd:Memo">
        <xsl:element name="wd:{this:getElementName(concat($p.OperationConcat,'/', local-name()),local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>
    
    <!-- 
        This variable contains a mapping from input element name to output element name.  We can use this
        to provide common template handling of reference or value types without needing to produce a
        separate template for each.  Note that only element names that are different are necessary here.
    -->
    
    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)"
        select="map{'Get_Journals_Request/Submit_Accounting_Journal_Request/Journal_Entry_Line_Data':'Journal_Entry_Line_Replacement_Data',
        'Get_Journals_Request/Import_Accounting_Journal_Request/Journal_Entry_Line_Data':'Journal_Entry_Line_Replacement_Data',
        'Get_Journals_Request/Import_Accounting_Journal_Request/Memo':'Journal_Entry_Memo',
        'Get_Journals_Request/Submit_Accounting_Journal_Request/Memo':'Journal_Entry_Memo',
        'Get_Purchase_Orders_Request/Submit_Purchase_Order_Request/Goods_Line_Data':'Goods_Line_Replacement_Data',
        'Get_Purchase_Orders_Request/Submit_Purchase_Order_Request/Deliverables_Line_Data':'Deliverables_Line_Replacement_Data',
        'Get_Purchase_Orders_Request/Submit_Purchase_Order_Request/Service_Line_Data':'Service_Line_Replacement_Data'}"/>
    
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
