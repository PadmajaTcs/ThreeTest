<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:mdtd="urn:com.workday/multiDocumentTransform/Documents"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    default-mode="mdt_eventDocuments"
    version="3.0">
    
    <!--
        This template is used to process the Get_Event_Documents webservice response which contains all the documents to be processed
        by NDT
        
        -->
    
    <xsl:mode name="mdt_eventDocuments" on-no-match="shallow-skip"/>
    
    <!--
        Comma separated list of WIDs of document tags all of which must be present for a document to be processed
        -->
    
    <xsl:param name="allDocumentTags" as="xs:string" />
    
    <!--
        Comma separated list of WIDs of document tags any of which will cause the document to be made available for retrieval
        -->
    
    <xsl:param name="anyDocumentTags" as="xs:string" />
    
    <xsl:variable name="allTags" select="distinct-values(tokenize($allDocumentTags, ','))"/>
    <xsl:variable name="anyTags" select="distinct-values(tokenize($anyDocumentTags, ','))"/>
    
    <!--
        If no tags where specified then the default behavior is to bring in everything
        -->
    
    <xsl:variable name="useAll" select="count($allTags) = 0 and count($anyTags) = 0"/>
    

    
    <xsl:template match="wd:Response_Data" mode="mdt_eventDocuments">
        <mdtd:Input_Documents>
            <!--
                Select the input documents.  By default order these by filename
                
                DIS files will follow the pattern xxxx-nn.xml  By default we'll order files by filename and then, if matching a DIS pattern, by numeric order number
                
                Ensure that we ignore DIS Document Schema and DIS performance metric documents
                -->
            
            <xsl:apply-templates select="wd:Event_Documents/wd:Repository_Document[not(wd:Repository_Document_Data/wd:Document_Tag_Reference/wd:ID[@wd:type='Workday_Document_Tag_Name']=('Document Schema','DIS Time Track'))]" mode="#current">
                <xsl:sort select="
                    let $filename:=wd:Repository_Document_Data/@wd:File_Name,
                        $seqnum:=replace($filename,'(.*-)(\d+)(\.xml)','$2') return
                    if ($seqnum != $filename) then
                    replace($filename, '(.*-)(\d+)(\.xml)', '$1' || format-integer(xs:integer($seqnum),'000000') || '.xml')
                    else
                    $filename"/>
            </xsl:apply-templates>
        </mdtd:Input_Documents>
    </xsl:template>
    
    <xsl:template match="wd:Repository_Document[ mdtd:IsDocumentRequired(.) ]" mode="mdt_eventDocuments">
        <xsl:copy-of select="."/>
    </xsl:template>
    
    <!--
        This function is used to determine if a document is required.  A document is deemed to be required if one of the following conditions are met:
        1. The document is tagged with at least one tag present in the list provided in the anyDocumentTags parameter
        2. The document is tagged with all tags in the list provided in the allDocumentTags parameter
        
        TODO: build exact matching against the document tag reference ID type
        -->
    
    <xsl:function name="mdtd:IsDocumentRequired" as="xs:boolean">
        <xsl:param name="repository_document" as="element(wd:Repository_Document)"/>
        
        <xsl:sequence select="
            let $tags:=$repository_document/wd:Repository_Document_Data/wd:Document_Tag_Reference/wd:ID[@wd:type='WID'] return
            $tags = $anyTags or
            ( exists($allTags) and count(for $item in $allTags return $item[. = $tags]) = count($allTags) )"/>
    </xsl:function>
    
    <!--
        This following functionality is currently reserved for future enhancement:
        
        Bring in the user-supplied XSLT in order to allow it to override the template matching of this template.
        Parameterize the URL in the userXsltURL param so that we can configure an Oxygen scenario to test
        XSLTs.
        
        This inclusion is positioned last in the stylesheet so that, all other things being equal, the included
        templates will take preference over the implementations provided in this stylesheet.
        
        Note that we need to use a static parameter in order to use a shadow attribute to dynamically select the
        XSLT.  We do with in the expectation that this XSLT will only be used with the same additional XSLT
        each time that it is used within an individual integration launch.  Meanwhile the static parameter can
        be used from an Oxygen scenario to test the processing of these custom stylesheets.
        
        In order to customize the selection of files the included template should have templates which match on
        the mode mdt_eventDocuments.
        -->
    
<!--    <xsl:param name="xsltURL" select="'Empty.xsl'" static="yes"/>
    <xsl:include _href="{$xsltURL}" />-->
    
</xsl:stylesheet>