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
    
    <xsl:mode name="Workday_Tag" streamable="no" on-no-match="deep-skip"/>
    
    <xsl:param name="cloudLogEventWID"/>
    <xsl:param name="log_debugCount" select="xs:integer(0)" />
    <xsl:param name="log_infoCount" select="xs:integer(0)" />
    <xsl:param name="log_warnCount" select="xs:integer(0)" />
    <xsl:param name="log_errorCount" select="xs:integer(0)" />
    <xsl:param name="log_fatalCount" select="xs:integer(0)" />
    
    <xsl:variable name="log_messageCount" select="$log_debugCount+$log_errorCount+$log_fatalCount+$log_infoCount"/>
    
    <xsl:param name="cloudLogSummary" select="
        if ( $log_fatalCount > 0) then
            this:defaultMessage($log_fatalCount, ' fatal', $log_messageCount - $log_fatalCount)
        else if ( $log_errorCount > 0) then
            this:defaultMessage($log_errorCount, ' error', $log_messageCount - $log_errorCount)
        else if ( $log_warnCount > 0) then
            this:defaultMessage($log_warnCount, ' warning', $log_messageCount - $log_warnCount)
        else if ( $log_infoCount > 0) then
            this:defaultMessage($log_infoCount, ' informational', $log_messageCount - $log_debugCount)
        else
            this:defaultMessage($log_debugCount, ' debug', 0)"/>
    
    <xsl:param name="cloudLogDetail" select=" this:levelMessage($log_fatalCount,'fatal') || this:levelMessage($log_errorCount,'error') || this:levelMessage($log_warnCount,'warning') || this:levelMessage($log_infoCount,'informational') || this:levelMessage($log_debugCount,'debug') "/>
    <xsl:param name="cloudLogSeverity"/>
    <xsl:param name="cloudLogTargets" />
    <xsl:param name="cloudLogTargetsType" select="'WID'"/>
    <xsl:param name="cloudLogSecuredInstanceReferences" />
    <xsl:param name="cloudLogSecuredInstanceReferencesType" select="'WID'"/>
    <xsl:param name="cloudLogFilename" />
    <xsl:param name="cloudLogOwner" />
    <xsl:param name="cloudLogOwnerType" select="'WID'"/>
    <xsl:param name="cloudLogLabels"/>
    <xsl:param name="cloudLogDeliverable" select="false()"/>
    <xsl:param name="cloudLogRetrieved" select="false()"/>
    <xsl:param name="cloudLogFormat" />
    
    <xsl:variable name="TypeMap" as="map(xs:string,xs:string)" select="map{
        'csv' : 'CSV',
        'html' : 'HTML',
        'xlsx' : 'XLS'
        }"/>
    
    <xsl:template match="atom:entry">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
            <env:Body>
                <wd:Put_Integration_Message_Request wd:version="v33.1">
                    <wd:Integration_Message_Data>
                        <wd:Integration_Event_Reference>
                            <wd:ID wd:type="WID"><xsl:value-of select="$cloudLogEventWID"/></wd:ID>
                        </wd:Integration_Event_Reference>
                        
                        <wd:Message_Summary>
                            <xsl:call-template name="ExpandMessage">
                                <xsl:with-param name="message" select="$cloudLogSummary"/>
                            </xsl:call-template>
                        </wd:Message_Summary>
                        
                        <xsl:if test="$cloudLogDetail != ''">
                            <wd:Message_Detail>
                                <xsl:call-template name="ExpandMessage">
                                    <xsl:with-param name="message" select="$cloudLogDetail"/>
                                </xsl:call-template>
                            </wd:Message_Detail>
                        </xsl:if>
                        
                        
                        <wd:Severity_Level_Reference>
                            <wd:ID wd:type="Message_Severity_Level">
                                <xsl:value-of select="
                                    if ( $cloudLogSeverity != '') then
                                        $cloudLogSeverity
                                    else if ($log_fatalCount > 0 ) then
                                        'CRITICAL'
                                    else if ($log_errorCount > 0 ) then
                                        'ERROR'
                                    else if ( $log_warnCount > 0 ) then
                                        'WARNING'
                                    else 
                                        'INFO'"/>
                            </wd:ID>
                        </wd:Severity_Level_Reference>
                        
                        <xsl:if test="normalize-space($cloudLogTargets) != ''">
                            <xsl:if test="normalize-space($cloudLogTargetsType) = ''">
                                <xsl:message terminate="yes" select="'Target Type must be non-empty'"/>
                            </xsl:if>
                            <xsl:for-each select="tokenize($cloudLogTargets,',')">
                                <wd:Message_Target_Reference>
                                    <wd:ID wd:type="{$cloudLogTargetsType}"><xsl:value-of select="."/></wd:ID>
                                </wd:Message_Target_Reference>
                            </xsl:for-each>
                        </xsl:if>


                        <xsl:variable name="doc_id" select="decoder:decode(replace(atom:link[@rel='edit-media']/@href, '.*/([^/]*/[^/]*)','$1'), 'utf-8')"/>
                        <wd:Repository_Document_Data wd:Document_ID="{$doc_id}" wd:File_Name="{if ( $cloudLogFilename ! normalize-space(.) != '') then $cloudLogFilename else atom:title}">
                            <wd:File_Size><xsl:value-of select="blob:size"/></wd:File_Size>
                            
                            <xsl:variable name="content_type" select="atom:content/@type"/>
                            <wd:Content_Type>
                                <xsl:value-of select="$content_type"/>
                            </wd:Content_Type>
                            <!--
                                For the three types of cloud log there will always be valid Document Type Reference so we do not need to
                                worry about optin
                                -->
                            <wd:Document_Type_Reference>
                                <wd:ID wd:type="Document_Type_ID">
                                    <xsl:value-of select="$TypeMap(normalize-space($cloudLogFormat))"/></wd:ID>
                            </wd:Document_Type_Reference>
                            
                            <wd:Expiration_Timestamp><xsl:value-of select="blob:expires"/></wd:Expiration_Timestamp>
                            
                            <!--
                                In a deviation from wcc://PutIntegrationMessage we'll only set an owner reference
                                if one is explicitly set
                            -->
                            <xsl:if test="$cloudLogOwner != ''">
                                <wd:Owner_Reference>
                                    <wd:ID wd:type="{$cloudLogOwnerType}"><xsl:value-of select="$cloudLogOwner"/></wd:ID>
                                </wd:Owner_Reference>
                            </xsl:if>

                            <!--
                                If the document is marked for Deliverable or Retrieved then output the relevant Workday_Document_Tag_Name tag references
                                -->

                            <xsl:apply-templates select="'Deliverable'[xs:boolean($cloudLogDeliverable)], 'Retrieved'[xs:boolean($cloudLogRetrieved)]" mode="Workday_Tag"/>

                            <!--
                                Output any tenanted document tags, creating them if necessary
                                -->
                            
                            <xsl:for-each select="tokenize($cloudLogLabels,',')">
                                <wd:Custom_Document_Tag><xsl:value-of select="."/></wd:Custom_Document_Tag>
                            </xsl:for-each>

                            <xsl:for-each select="tokenize($cloudLogSecuredInstanceReferences,',')">
                                <wd:Secured_Instance_Reference>
                                    <wd:ID wd:type="{$cloudLogSecuredInstanceReferencesType}"><xsl:value-of select="."/></wd:ID>
                                </wd:Secured_Instance_Reference>
                            </xsl:for-each>

                        </wd:Repository_Document_Data>
                        
<!-- Code currently disabled as notifications appear to be sent to the user running the integration rather than the configured owner of the document
                            <xsl:if test="$cloudLogOwner != ''">
                            <wd:Enqueue_Notification_Message>true</wd:Enqueue_Notification_Message>
                        </xsl:if>-->
                    </wd:Integration_Message_Data>
                </wd:Put_Integration_Message_Request>
            </env:Body>
        </env:Envelope>
    </xsl:template>

    <xsl:template name="ExpandMessage">
        <xsl:param name="message"/>
        
        <xsl:choose>
            <xsl:when test="matches($message, '(\$debugCount)|(\$infoCount)|(\$warnCount)|(\$errorCount)|(\$fatalCount)|(\$filename)')">
                <xsl:evaluate xpath="$message">
                    <xsl:with-param name="debugCount" select="$log_debugCount"/>
                    <xsl:with-param name="infoCount" select="$log_infoCount"/>
                    <xsl:with-param name="warnCount" select="$log_warnCount"/>
                    <xsl:with-param name="errorCount" select="$log_errorCount"/>
                    <xsl:with-param name="fatalCount" select="$log_fatalCount"/>
                    <xsl:with-param name="filename" select="$cloudLogFilename"/>
                </xsl:evaluate>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$message"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!--
        Output of non-tenanted document tags
        -->
    
    <xsl:template match="." mode="Workday_Tag">
        <wd:Document_Tag_Reference>
            <wd:ID wd:type="Workday_Document_Tag_Name"><xsl:value-of select="."/></wd:ID>
        </wd:Document_Tag_Reference> 
    </xsl:template>

    <xsl:function name="this:defaultMessage" as="xs:string">
        <xsl:param name="count"/>
        <xsl:param name="type"/>
        <xsl:param name="other_count"/>
        
        <xsl:variable name="others" select="if ( $other_count > 0) then ' and ' || $other_count || ' other ' || this:messageOrMessages($other_count) || '.' else '.' "/>
        
        <xsl:sequence select="$count || $type || this:messageOrMessages($count) || $others || ' See the attached file ' || $cloudLogFilename || ' for details.'"/>
    </xsl:function>
        
    <xsl:function name="this:messageOrMessages" as="xs:string">
        <xsl:param name="count"/>
        <xsl:sequence select="if ($count > 1) then ' messages' else ' message'"/>
    </xsl:function>
    
    <xsl:function name="this:levelMessage" as="xs:string?">
        <xsl:param name="count" />
        <xsl:param name="name" as="xs:string"/>
        
        <xsl:sequence select="if ( $count > 0) then $count || ' ' || $name || ' message'|| (if ( $count > 1) then 's.' else '.') ||'&#13;&#10;' else ()"/>
    </xsl:function>
</xsl:stylesheet>