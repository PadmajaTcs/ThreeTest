<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:bsvc="urn:com.workday/bsvc"    
    xmlns:mdti="urn:com.workday/multiDocumentTransform/Input"
    xmlns:mdto="urn:com.workday/multiDocumentTransform/Output"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:xtt="urn:com.workday/xtt"
    exclude-result-prefixes="xs"
    default-mode="worker"
    version="3.0">
    
    <!--
        We parameterize the URL for the input document so that when testing in Oxygen we can
        configure the parameter to the the file under test so that we can make multiple passes over the input document
        -->
    <xsl:param name="InputDocumentURL" select="'mctx:vars/mdt_inputDocument'"/> 
    
    <xsl:mode name="worker" streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="position" streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="position-inmemory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="bsvc_ref" streamable="yes" on-no-match="shallow-skip"/>
    
    <!--
        Simple test of generating multiple output files using mdtO markup and by making multiple streamed
        passes through the input document
        -->
    
    
    <xsl:template match="/">
        <mdto:Files>
            <!--
            Firstly process the input document
            -->
            <xsl:apply-templates mode="worker">
                <xsl:with-param name="filename" select="'worker.csv'"/>
            </xsl:apply-templates>
            
            <!--
                Now make a second streamed pass through the data.  Note that our sample data is sufficiently
                small that we don't need to use streaming.  Streaming is purely used to show what you would
                need to do for generating multiple files where holding the entire data in memory is not viable
                -->
            
            <xsl:call-template name="SecondPass"/>
            
        </mdto:Files>
    </xsl:template>
    
    <!--
        We need to make the second pass through the document in a named templare so that the xsl:source-document
        expression is evaluated by Saxon in a thread associated with the MediationContext.  Without this, the
        mctx protocol usage would fail.
        -->
    
    <xsl:template name="SecondPass">
        <xsl:context-item use="absent"/>
        
        <xsl:source-document href="{$InputDocumentURL}">
            <xsl:apply-templates mode="position">
                <xsl:with-param name="filename" select="'position.csv'"/>
            </xsl:apply-templates>
        </xsl:source-document>
        
    </xsl:template>
    
    <xsl:template match="*:Report_Data" mode="#all">
        <xsl:param name="filename"/>
        
        <xsl:where-populated>
            <mdto:File mdto:filename="{$filename}" mdto:contentType="text/csv" mdto:applyETV="false" mdto:applyXTT="true">
                <xsl:where-populated>
                    <File xtt:separator="&#10;" xmlns:bsvc="urn:com.workday/bsvc">
                        <xsl:apply-templates select="*:Report_Entry" mode="#current"/>                        
                    </File>
                </xsl:where-populated>
            </mdto:File>  
        </xsl:where-populated>
    </xsl:template>
    
    <!--
        Each row in the worker file is the ID, the first name, the last name and the gender.
        The gender is mapped to one of the files M, F or U
        -->

    <xsl:template match="*:Report_Entry" mode="worker">
        <Row xtt:separator=",">
            <xsl:fork>
                <xsl:sequence>
                    <id><xsl:value-of select="*:Instance/*:ID[@*:type=('Employee_ID','Contingent_Worker_ID')]"/></id>
                </xsl:sequence>
                <xsl:sequence>
                    <firstname><xsl:value-of select="*:firstName"/></firstname>                    
                </xsl:sequence>
                <xsl:sequence>
                    <lastname><xsl:value-of select="*:lastName"/></lastname>                    
                </xsl:sequence>
                <xsl:sequence>
                    <gender xtt:map="Gender"><xsl:apply-templates select="*:Gender" mode="bsvc_ref"/></gender>                    
                </xsl:sequence>
            </xsl:fork>
        </Row>
    </xsl:template>
    
    <xsl:template match="*:Report_Entry" mode="position">
        <xsl:apply-templates select="copy-of()" mode="position-inmemory"/>
    </xsl:template>
    
    <xsl:template match="*:Report_Entry" mode="position-inmemory">

        <xsl:for-each select="*:Position">
            <Row xtt:separator=",">
                <id><xsl:value-of select="*:Position_ID"/></id>
                <title><xsl:value-of select="*:Position_Title"/></title>
                <gender xtt:map="Gender"><xsl:apply-templates select="../*:Gender" mode="bsvc_ref"/></gender>
            </Row>
        </xsl:for-each>

    </xsl:template>
    
    <!--
        Template to change the namespace for reference elements so that we can use the XTT/ETV mapping functions
        on the instance references.  We only need the WID ID so we can discard all the others
        -->
    
    <xsl:template match="*" mode="bsvc_ref">
        <bsvc:ID bsvc:type="WID"><xsl:value-of select="*:ID[@*:type='WID']"/></bsvc:ID>     
    </xsl:template>

</xsl:stylesheet>