<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" version="2.0"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:dv="urn:com.workday/dart/hcm/validation/msg"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="wd">
    
    
    
    <xsl:variable name="quote">
        <xsl:text>'</xsl:text>
    </xsl:variable>
    <xsl:variable name="doublequote">
        <xsl:text>"</xsl:text>
    </xsl:variable>
    <xsl:variable name="NEWLINE" select="'&#xA;'"/>
    
    <xsl:variable name="Payload">
        <xsl:copy-of select="/"/>
    </xsl:variable>
    
    <xsl:param name="p.SpendAuth.scope" as="xs:boolean"/>
    <xsl:param name="p.TravelBoking.scope" as="xs:boolean"/>
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:template match="/">
        <note>
            
            
            <xsl:for-each
                select="/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = 'Self-Service: Payment Election']">
                <xsl:if
                    test="
                    not(wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Group_Reference/wd:ID[@wd:type = 'Workday_Security_Group_ID'] = 'selfEmployee_wkdyGroup'
                    and wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data//wd:Security_Operation_Reference/wd:ID[@wd:type = 'Security_Operation_ID'] = 'viewModify_secOp')">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:Domain_Reference/wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Domain Security Policy Expenses - Self-Service: Payment Elections does not include Security Group of 'Employee as Self' with View and Modify access. Adding Employee As Self with these permissions is recommended. This enables Managing Payment Elections as a self-service task.</xsl:text>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0006', $detailsMessage, $widString)"/>
                    
                </xsl:if>
            </xsl:for-each>
            
            <!--Moved to review expense Items-->
            
            <!--            <xsl:for-each
                select="/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = 'Access Expense Item (Segmented)']">
                <xsl:if
                    test="not(wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Group_Reference) or 
                    string-join(wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Group_Reference/wd:ID[@wd:type = ('Workday_Security_Group_ID', 'Tenant_Security_Group_ID')], '=') = ('implementers_wkdyGroup=allUsers_wkdyGroup', 'allUsers_wkdyGroup=implementers_wkdyGroup','allUsers_wkdyGroup','implementers_wkdyGroup')">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:Domain_Reference/wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                    <xsl:variable name="detailsMessage">
                        <xsl:text>Expense Item Segmented Security has not been implemented.</xsl:text>
                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0042', $detailsMessage, $widString)"/>

                </xsl:if>
            </xsl:for-each>-->
            
            <xsl:if test="$p.TravelBoking.scope = false()">
                <xsl:variable name="TravelBookDomains">
                    <xsl:text>Self-Service: Travel Booking=Process: Travel Booking</xsl:text>
                </xsl:variable>
                <xsl:for-each select="tokenize($TravelBookDomains, '=')">
                    <xsl:variable name="Domain">
                        <xsl:value-of select="."/>
                    </xsl:variable>
                    
                    <xsl:if
                        test="$Payload/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = $Domain]/wd:Domain_Security_Policy_Data/wd:Disabled = 0">
                        
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of
                                select="concat('Travel Booking is out of scope but Domain Security Policy ', $doublequote, $Domain, $doublequote, ' is enabled. Out of scope domains should be disabled to prevent access to the tasks and reports secured exclusively by the domain. ')"/>
                            
                        </xsl:variable>
                        <xsl:variable name="wid">
                            <xsl:value-of
                                select="$Payload/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = $Domain]/wd:Domain_Security_Policy_Data/wd:Domain_Reference/wd:ID[@wd:type = 'WID']"
                            />
                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                        
                        <xsl:copy-of select="wd:addNode('EX-0046', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
            
            <xsl:if test="$p.SpendAuth.scope = false()">
                <xsl:variable name="SpendAuthDomains">
                    <xsl:text>Self-Service: Spend Authorization=Process: Spend Authorization</xsl:text>
                </xsl:variable>
                <xsl:for-each select="tokenize($SpendAuthDomains, '=')">
                    <xsl:variable name="Domain">
                        <xsl:value-of select="."/>
                    </xsl:variable>
                    
                    
                    <xsl:if
                        test="$Payload/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = $Domain]/wd:Domain_Security_Policy_Data/wd:Disabled = 0">
                        <xsl:variable name="wid">
                            <xsl:value-of select="$Payload/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = $Domain]/wd:ID[@wd:type = 'WID']"/>
                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                        
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('Spend Authorizations are out of scope but Domain Security Policy ',$doublequote,$Domain,$doublequote, ' is enabled. Out of scope domains should be disabled to prevent access to the tasks and reports secured exclusively by the domain')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('EX-0047', $detailsMessage, $widString)"/>
                        
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
            
            <!-- 5/16/2022 Removing 0048 as requested by DA team -->
            <!--<xsl:for-each
                select="/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = 'Self-Service: Expense Report']">
                
                <xsl:if
                    test="
                    (wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Operation_Reference/wd:ID[@wd:type = 'Security_Operation_ID'] = 'viewModify_secOp' and not(wd:Domain_Security_Policy_Data/wd:Security_Subpolicy_Data[wd:Subdomain_Reference[@wd:Descriptor = 'Self-Service: Expense Report Attachments']]/wd:Security_Subpolicy_Permission_Data))
                    or (wd:Domain_Security_Policy_Data/wd:Security_Subpolicy_Data[wd:Subdomain_Reference[@wd:Descriptor = 'Self-Service: Expense Report Attachments']]/wd:Security_Subpolicy_Permission_Data/wd:Security_Operation_Reference/wd:ID[@wd:type = 'Security_Operation_ID'] = 'viewModify_secOp')">
                    
                    <!-\-                   <xsl:if
                        test="wd:Domain_Security_Policy_Data/wd:Security_Subpolicy_Data[wd:Subdomain_Reference[@wd:Descriptor = 'Self-Service: Expense Report Attachments']]/wd:Security_Subpolicy_Permission_Data/wd:Security_Operation_Reference/wd:ID[@wd:type = 'Security_Operation_ID'] = 'viewModify_secOp'">
-\->                        
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:Domain_Reference/wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Domain Security Policy - Self-Service Expense Reports - Attachments is configured with Modify access. This allows workers to Add but also Delete attachments on approved/paid expense reports.  Separate domain - Process: Expense Report - Attachments is non-self-service option for adding/deleting attachments after the fact.</xsl:text>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0048', $detailsMessage, $widString)"/>
                    
                </xsl:if>
            </xsl:for-each>-->
        </note>
    </xsl:template>
    
    <xsl:function name="wd:doubleQuote">
        <xsl:param name="input"/>
        <xsl:choose>
            <xsl:when test="contains($input, ',')">
                <xsl:value-of select="concat($doublequote, replace($input, $doublequote, $quote), $doublequote)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$input"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>
    
    <!-- <xsl:variable name="ValidationMessages"
        select="document('sample_validation.xml')//Validation_Messages"/> -->
    <xsl:variable name="ValidationMessages" select="document('mctx:vars/ValidationMessages')//Validation_Messages"/>
    <xsl:function name="wd:addNode">
        <xsl:param name="ValidationCode"/>
        <xsl:param name="MessageDetails"/>
        <xsl:param name="WIDString"/>
        <xsl:variable name="ThisValidationMessage" select="$ValidationMessages/node[code = $ValidationCode]"/>
        <xsl:variable name="NodeOutput">
            <node>
                <xsl:copy-of select="$ThisValidationMessage/code"/>
                <xsl:copy-of select="$ThisValidationMessage/name"/>
                <xsl:copy-of select="$ThisValidationMessage/subcat"/>
                <xsl:copy-of select="$ThisValidationMessage/severity"/>
                <xsl:copy-of select="$ThisValidationMessage/message"/>
                <details>
                    <xsl:value-of select="wd:doubleQuote($MessageDetails)"/>
                </details>
                <wid>
                    <xsl:value-of select="$WIDString"/>
                </wid>
            </node>
        </xsl:variable>
        <xsl:copy-of select="$NodeOutput"/>
    </xsl:function>
</xsl:stylesheet>
