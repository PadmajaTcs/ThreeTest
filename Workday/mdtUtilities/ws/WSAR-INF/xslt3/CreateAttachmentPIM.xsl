<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:blob="http://www.workday.com/blobitory/10"
    xmlns:decoder="java:java.net.URLDecoder"
    xmlns:atom="http://www.w3.org/2005/Atom"
    xmlns:this="urn:this"
    xmlns:wd="urn:com.workday/bsvc" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="attachmentEventWID"/>
    <xsl:param name="attachmentSummary"/>
    <xsl:param name="attachmentDetail"/>
    <xsl:param name="attachmentSeverity" select="'INFO'"/>
    <xsl:param name="attachmentFilename"/>
    <xsl:param name="attachmentDeliverable" select="false()"/>
    <xsl:param name="attachmentRetrieved" select="false()"/>
    <xsl:param name="attachmentLabels"/>
    <xsl:param name="attachmentTargets"/>
    <xsl:param name="attachmentTargetsType" select="'WID'"/>
    <xsl:param name="attachmentSecuredInstanceReferences"/>
    <xsl:param name="attachmentSecuredInstanceReferencesType" select="'WID'"/>
    <xsl:param name="attachmentOwnerReference"/>
    <xsl:param name="attachmentOwnerReferenceType" select="'WID'"/>
    
    <xsl:variable name="DocumentType" as="map(xs:string,xs:string)" select="map{
        'text/xml' : 'XML',
        'text/sgml' : 'XML',
        'application/xml' : 'XML',
        'application/soap+xml' : 'XML',
        'application/atom+xml' : 'XML',
        'application/atomcat+xml' : 'XML',
        'application/atomsvc+xml' : 'XML',
        'application/smil+xml' : 'XML',
        'application/xhtml+xml' : 'XML',
        'application/xmpp+xml' : 'XML',
        'application/samlassertion+xml' : 'XML', 
        'application/samlmetadata+xml' : 'XML',
        'application/voicexml+xml' : 'XML',
        'application/wsdl+xml' : 'XML',
        'application/wspolicy+xml' : 'XML',    
        'application/rss+xml' : 'XML',
        'application/pdf': 'PDF',
        'text/html':'HTML',
        'application/x-msexcel':'XLS',
        'application/vnd.ms-excel': 'XLS',
        'application/msexcel': 'XLS',
        'application/json':'TXT',
        'application/zip' : 'ZIP'
        }"/>  
    
    <xsl:template match="atom:entry">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
            <env:Body>
                <wd:Put_Integration_Message_Request wd:version="v33.1">
                    <wd:Integration_Message_Data>
                        <wd:Integration_Event_Reference>
                            <wd:ID wd:type="WID"><xsl:value-of select="$attachmentEventWID"/></wd:ID>
                        </wd:Integration_Event_Reference>
                        
                        <wd:Message_Summary>
                            <xsl:value-of select="$attachmentSummary"/>
                        </wd:Message_Summary>
                        
                        <xsl:if test="$attachmentDetail != ''">
                            <wd:Message_Detail>
                                <xsl:value-of select="$attachmentDetail"/>
                            </wd:Message_Detail>
                        </xsl:if>
                        
                        <wd:Severity_Level_Reference>
                            <wd:ID wd:type="Message_Severity_Level">
                                <xsl:value-of select="$attachmentSeverity"/>
                            </wd:ID>
                        </wd:Severity_Level_Reference>
                        
                        <xsl:for-each select="tokenize($attachmentTargets,',')">
                            <wd:Message_Target_Reference>
                                <wd:ID wd:type="{$attachmentTargetsType}"><xsl:value-of select="."/></wd:ID>
                            </wd:Message_Target_Reference>
                            
                        </xsl:for-each>


                        <xsl:variable name="doc_id" select="decoder:decode(replace(atom:link[@rel='edit-media']/@href, '.*/([^/]*/[^/]*)','$1'), 'utf-8')"/>
                        <wd:Repository_Document_Data wd:Document_ID="{$doc_id}" wd:File_Name="{if ( $attachmentFilename ! normalize-space(.) != '') then $attachmentFilename else atom:title}">
                            <wd:File_Size><xsl:value-of select="blob:size"/></wd:File_Size>
                            
                            <xsl:variable name="content_type" select="atom:content/@type"/>
                            <wd:Content_Type>
                                <xsl:value-of select="$content_type"/>
                            </wd:Content_Type>
                            
                            <!--
                                Attempt to find the document type
                                -->
                            <xsl:variable name="doc_type" select="
                                let $mt:=this:getMimeType($content_type), $dt:=$DocumentType( this:getMimeType($mt) ) return
                                if ( exists($dt) ) then
                                    $dt
                                else if ( starts-with( $mt, 'text/') ) then
                                    'TXT'
                                else
                                    ()"/>
                            <xsl:if test="exists($doc_type)">
                                <wd:Document_Type_Reference>
                                    <wd:ID wd:type="Document_Type_ID"><xsl:value-of select="$doc_type"/></wd:ID>
                                </wd:Document_Type_Reference>
                            </xsl:if>
                            
                            <wd:Expiration_Timestamp><xsl:value-of select="blob:expires"/></wd:Expiration_Timestamp>
                            
                            <!--
                                In a deviation from wcc://PutIntegrationMessage we'll only set an owner reference
                                if one is explicitly set
                            -->
                            
                            <xsl:if test="$attachmentOwnerReference != ''">
                                <wd:Owner_Reference>
                                    <wd:ID wd:type="{$attachmentOwnerReferenceType}"><xsl:value-of select="$attachmentOwnerReference"/></wd:ID>
                                </wd:Owner_Reference>
                            </xsl:if>

                            <!--
                                If the document is marked for Deliverable or Retrieved then output the relevant Workday_Document_Tag_Name tag references
                                -->

                            <xsl:for-each select="'Deliverable'[xs:boolean($attachmentDeliverable)], 'Retrieved'[xs:boolean($attachmentRetrieved)]">
                                <wd:Document_Tag_Reference>
                                    <wd:ID wd:type="Workday_Document_Tag_Name"><xsl:value-of select="."/></wd:ID>
                                </wd:Document_Tag_Reference>
                            </xsl:for-each>

                            <!--
                                Output any tenanted document tags, creating them if necessary
                                -->
                            
                            <xsl:for-each select="tokenize($attachmentLabels,',')">
                                <wd:Custom_Document_Tag><xsl:value-of select="."/></wd:Custom_Document_Tag>
                            </xsl:for-each>

                            <xsl:for-each select="tokenize($attachmentSecuredInstanceReferences,',')">
                                <wd:Secured_Instance_Reference>
                                    <wd:ID wd:type="{$attachmentSecuredInstanceReferencesType}"><xsl:value-of select="."/></wd:ID>
                                </wd:Secured_Instance_Reference>
                            </xsl:for-each>

                        </wd:Repository_Document_Data>
 
                        <!-- Code currently disabled as notifications appear to be sent to the user running the integration rather than the configured owner of the document

                        <xsl:if test="$attachmentOwnerReference != ''">
                            <wd:Enqueue_Notification_Message>true</wd:Enqueue_Notification_Message>      
                        </xsl:if>-->

                    </wd:Integration_Message_Data>
                </wd:Put_Integration_Message_Request>
            </env:Body>
        </env:Envelope>
    </xsl:template>
    
    <xsl:function name="this:getMimeType" as="xs:string?">
        <xsl:param name="contentType" as="xs:string?"/>
        
        <xsl:sequence select="
            let $ct:=normalize-space($contentType), $before:=normalize-space(substring-before($contentType,';')) return
            if ( $before != '' ) then
                $before
            else
                $ct"/>
    </xsl:function>


</xsl:stylesheet>