<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:mdti="urn:com.workday/multiDocumentTransform/Input"
    xmlns:mdto="urn:com.workday/multiDocumentTransform/Output"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs mdti"
    version="3.0">
    
    <xsl:param name="aunit_directOutputURL"/>
    
    
    <!--
        This simple example shows how to generate multiple files from NDT.  It shows several different
        means by which output files can be generated:
         * XML files
         * text files generated with XTT
         * text files generated with XSLT
         * text files written with xsl:result-document
         * additional XML/text files written with xsl:result-document
        -->
    
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <!--
       The mdt_outputDirectory parameter is populated with the name of the directory into which an XSLT can directly
       write output using the xsl:result-document function.  You do not need to change the default value used in the xsl:param statement but
       in general you will want to configure a value for this in your Oxygen scenario so that output files are written
       into a directory in which you can easily find them.  By default they will be written into the same directory as
       your XSLT.
       -->
    
    <xsl:param name="mdt_outputDirectory" select="'.'"/>
    
    <!--
        The input files available to NDT are stored beneath the mdti:Files element.  The mdti:Files element
        will always be present in the transformation input message - even if no input files were available
        to the integration.
        -->
    
    
    <xsl:template match="mdti:Files">
        <!--
            If we want full flexibility in generating multiple files then we need to structure the output document to control
            NDT processing of the data.  We start this by using a root element in the namespace urn:com.workday/notDocumentTransform/Output
            and then generate/reference each file with a File element in the same namespace.
            -->
        
        <mdto:Files>
            
            <!--
                Firstly the file generated with XTT annotations to convert it to text.
                The filename and content-type specified here are the values that will be applied to the file output
                after XTT processing.  We can mark the document as deliverable, as here, but we also have the option of marking
                it as Retrieved or applying any other tenanted label to it.
            -->
            
            <mdto:File mdto:filename="xttOutputFile.csv" mdto:applyXTT="true" mdto:contentType="text/csv" mdto:deliverable="true">
                <File xtt:separator="&#13;&#10;" xmlns:xtt="urn:com.workday/xtt">
                    <Row>This is a test file generated using XTT processing</Row>
                    <Row xtt:separator=",">
                        <C>Column 1</C>
                        <C>Column 2</C>
                    </Row>
                </File>
            </mdto:File>
            
            <!--
                Now we'll generate an XML file which will be output as-is.  As a simple example, we'll generate a webservice request which
                could be executed by another integration.  We'll mark it as Retrieved.  In this case we don't use either the applyETV or
                applyXTT attributes as the default behavior is to apply no ETV or XTT processing to a document generated from an mdto:File
                element.  We do not need to specify a contentType since the default for XML documents is text/xml.  The default for
                non-XML documents is text/plain
            -->
            
            <mdto:File mdto:filename="Request.xml" mdto:retrieved="true">
                <Root>
                    <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
                        <env:Body>
                            <wd:Get_Workers_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v33.0">
                                <wd:Request_References>
                                    <wd:Worker_Reference>
                                        <wd:ID wd:type="Employee_ID">21001</wd:ID>
                                    </wd:Worker_Reference>
                                </wd:Request_References>
                            </wd:Get_Workers_Request>
                        </env:Body>
                    </env:Envelope>
                </Root>
            </mdto:File>
            
            <!--
		     	Now a plain text document within the File element Now a plain text document contained with the File element.  We case a Byte Order Mark
		     	to be written at the start of the document prior to attaching it to the integration event.  The attached document is given the document
		     	tag “Output Document”.
		       -->
            
			 <mdto:File
			mdto:filename="TextOutput.txt"
			mdto:contentType="text/plain"
			mdto:labels="Output Document"
			mdto:addBOM="true"
			mdto:plainText="true">This is a plain text output
This file should have an added Byte Order Mark
Column1,Column2</mdto:File>
            
            <!--
                Now a plain text document written into a separate output file using xsl:result-document.  Note that for the AUnit
                test we cannot use xsl:result-document so the generation of the external file is handled by the AUnit test itself.
                
                We use the mdt_outputDirectory parameter to construct a URL
                -->
            
            <mdto:File mdto:filename="DirectOutput.txt" mdto:href="{$aunit_directOutputURL}" mdto:contentType="text/plain" mdto:deliverable="true"/>
            
        </mdto:Files>
        
    </xsl:template>
    
</xsl:stylesheet>