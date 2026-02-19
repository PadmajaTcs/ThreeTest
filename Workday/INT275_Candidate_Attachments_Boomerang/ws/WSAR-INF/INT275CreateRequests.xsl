<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:etv="urn:com.workday/etv"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:isxf="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
	xmlns:tv="java:com.workday.esb.intsys.TypedValue"
    xmlns:functx="http://www.functx.com"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="#all" version="3.0">
    
    <!-- This stylesheet is designed to be streamable so that only one record is held in memory at any one time -->
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:param name="ws.version"/>
    
    
    <xsl:template match="wd:Report_Data/wd:Report_Entry">
    <Requests>
    <xsl:for-each select="wd:CF_INT275_group">
    <env:Envelope
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema">
    <env:Body>
        <wd:Put_Candidate_Attachment_Request
            xmlns:wd="urn:com.workday/bsvc"
            wd:Add_Only="true"
            wd:version="{$ws.version}">
            
            <wd:Candidate_Reference>
                <wd:ID wd:type="Candidate_ID"><xsl:value-of select="functx:substring-after-last(functx:substring-before-last(../wd:Business_Process_Transaction/@wd:Descriptor,')'),'(')"/></wd:ID>
            </wd:Candidate_Reference>
            
           
        
        
        <wd:Candidate_Attachment_Data>
            
            <wd:Attachment_Data>
                
                <wd:Filename><xsl:value-of select="wd:fileName"/></wd:Filename>
                <wd:File_Content><xsl:value-of select="wd:attachmentContent"/></wd:File_Content>
                <wd:Mime_Type_Reference>
                    <wd:ID wd:type="Content_Type_ID"><xsl:value-of select="wd:contentType_35102420/wd:ID[@wd:type='Content_Type_ID']"/></wd:ID>
                </wd:Mime_Type_Reference>
                
            </wd:Attachment_Data>
            
             <xsl:choose>
    <xsl:when test="wd:document_category = 'Birth Certificate' or wd:document_category = 'Employment Eligibility'">
      
<wd:Document_Category_Reference>
    
    <wd:ID wd:type="Document_Category__Workday_Owned__ID" etv:map="Document Category" etv:mapReferenceID="Document_Category__Workday_Owned__ID" etv:direction="in"><xsl:value-of select="wd:document_category"/></wd:ID>
            </wd:Document_Category_Reference>    
    </xsl:when>
    <xsl:otherwise>
<wd:Document_Category_Reference>
    
    <wd:ID  wd:type="Document_Category_ID" etv:map="Document Category" etv:mapReferenceID="Document_Category_ID" etv:direction="in"><xsl:value-of select="wd:document_category"/></wd:ID>
            </wd:Document_Category_Reference>    
    </xsl:otherwise>
    </xsl:choose>
            
            
           <!--  <xsl:choose>
    <xsl:when test="wd:document_category = 'Birth Certificate' or wd:document_category = 'Employment Eligibility'">
      
<wd:Document_Category_Reference>
    <xsl:variable name="vDocumentCategoryExist" select="isxf:integrationMapReverseLookup('Document Category',wd:document_category,true())"/>
    
    <xsl:variable name="vDocumentCategory" select="tv:getReferenceData($vDocumentCategoryExist,'Document_Category__Workday_Owned__ID')"/>
    
    <wd:ID wd:type="Document_Category__Workday_Owned__ID"><xsl:value-of select="$vDocumentCategoryExist"/></wd:ID>
            </wd:Document_Category_Reference>    
    </xsl:when>
    <xsl:otherwise>
<wd:Document_Category_Reference>
    <xsl:variable name="vDocumentCategoryExist" select="isxf:integrationMapReverseLookup('Document Category',wd:document_category,true())"/>
    
    <xsl:variable name="vDocumentCategory" select="tv:getReferenceData($vDocumentCategoryExist,'Document_Category_ID')"/>
    
    <wd:ID wd:type="Document_Category_ID"><xsl:value-of select="$vDocumentCategoryExist"/></wd:ID>
            </wd:Document_Category_Reference>    
    </xsl:otherwise>
    </xsl:choose>
             -->
            
        </wd:Candidate_Attachment_Data>
    
            
            
        </wd:Put_Candidate_Attachment_Request>
    </env:Body>
</env:Envelope>
    </xsl:for-each>
    </Requests>
    </xsl:template>
    
    <xsl:function name="functx:substring-before-last" as="xs:string">
        <xsl:param name="arg" as="xs:string?"/>
        <xsl:param name="delim" as="xs:string"/>
        
        <xsl:sequence select="
            if (matches($arg, functx:escape-for-regex($delim)))
            then replace($arg,
            concat('^(.*)', functx:escape-for-regex($delim),'.*'),
            '$1')
            else ''
            "/>
        
    </xsl:function>
    
    <xsl:function name="functx:substring-after-last" as="xs:string"
        xmlns:functx="http://www.functx.com">
        <xsl:param name="arg" as="xs:string?"/>
        <xsl:param name="delim" as="xs:string"/>
        
        <xsl:sequence select="
            replace ($arg,concat('^.*',functx:escape-for-regex($delim)),'')
            "/>
        
    </xsl:function>
    
    <xsl:function name="functx:escape-for-regex" as="xs:string"
        xmlns:functx="http://www.functx.com">
        <xsl:param name="arg" as="xs:string?"/>
        
        <xsl:sequence select="
            replace($arg,
            '(\.|\[|\]|\\|\||\-|\^|\$|\?|\*|\+|\{|\}|\(|\))','\\$1')
            "/>
        
    </xsl:function>
</xsl:stylesheet>

