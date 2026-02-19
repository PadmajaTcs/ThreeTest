<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" version="2.0"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:dv="urn:com.workday/dart/hcm/validation/msg"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="wd">

    <xsl:param name="p.SpendAuth.scope" as="xs:boolean"/>

    <xsl:variable name="quote">
        <xsl:text>'</xsl:text>
    </xsl:variable>
    <xsl:variable name="doublequote">
        <xsl:text>"</xsl:text>
    </xsl:variable>
    <xsl:variable name="NEWLINE" select="'&#xA;'"/>



    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="/">
        <note>
            <xsl:if test="$p.SpendAuth.scope">
                <xsl:if
                    test="not(/root/wd:Response_Data/wd:Business_Process_Definition/wd:Business_Process_Definition_Reference/wd:ID[@wd:type = 'Business_Process_Definition_ID'] = 'SPEND_AUTHORIZATION_MASS_CLOSE_EVENT_DEFAULT_DEFINITION')">


                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                    <xsl:variable name="detailsMessage">
                        <xsl:text>Spend Authorizations are in scope but Spend Authorization Mass Close Business Process does not exist. Configuring this business process is recommended. It allows customers to manage multiple stagnant or expired Spend Authorizations as part of a batch process.</xsl:text>
                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0007', $detailsMessage, $widString)"/>
                </xsl:if>

                <xsl:for-each
                    select="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization Mass Close']/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference/@wd:Descriptor = 'Mass Close Spend Authorizations']">
                    <xsl:if
                        test="not(wd:Security_Group_Reference) or string-join(wd:Security_Group_Reference/wd:ID[@wd:type = ('Workday_Security_Group_ID','Tenant_Security_Group_ID')], '|') = 'implementers_wkdyGroup'">
                        <xsl:variable name="wid">
                            <xsl:value-of
                                select="/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Type_Reference[wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization Mass Close']/wd:ID[@wd:type = 'WID']"
                            />
                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                        <xsl:variable name="detailsMessage">
                            <xsl:text>Spend Authorizations are in scope but Spend Authorization Mass Close Business Process Policy does not include Initiators. Configuring this business process and assigning an initiating security group is recommended. It allows customers to manage multiple stagnant or expired Spend Authorizations as part of a batch process.</xsl:text>
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0008', $detailsMessage, $widString)"/>

                    </xsl:if>

                </xsl:for-each>

                <xsl:for-each
                    select="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization']/wd:Business_Process_Security_Policy_Data/wd:Deny_Event_Security_Policy_Permission_Data/wd:Security_Group_Reference">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                    <xsl:variable name="SecurityGroupName">
                        <xsl:value-of select="wd:ID[@wd:type = 'Workday_Security_Group_ID']"/>
                    </xsl:variable>
                    <xsl:if test="$SecurityGroupName = 'allUsers_wkdyGroup'">
                        <xsl:variable name="detailsMessage">
                            <xsl:text>Spend Authorization Business Process Policy includes Security Group of 'All Users' allowed to Deny.  Denying a Spend Authorization will 'kill' the transaction.</xsl:text>
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0009', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:for-each>

                <xsl:if
                    test="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization']/wd:Business_Process_Security_Policy_Data/wd:Business_Process_Type_Policy_Data/wd:Hide_Comments_from_Worker_as_Event_Subject = 1">

                    <xsl:variable name="wid">
                        <xsl:value-of
                            select="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization']/wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'WID']"
                        />
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                    <xsl:variable name="SecurityGroupName">
                        <xsl:value-of select="wd:ID[@wd:type = 'Workday_Security_Group_ID']"/>
                    </xsl:variable>

                    <xsl:variable name="detailsMessage">
                        <xsl:value-of
                            select="concat('Spend Authorization Business Process Policy is set to ', $doublequote, 'Hide Comments from Worker', $doublequote, '. Worker will have visibility to ', $doublequote, 'Send Back', $doublequote, ' comments but not comments made directly on Spend Authorization or comments if Spend Authorization is Denied.')"
                        />
                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0010', $detailsMessage, $widString)"/>

                </xsl:if>

                <xsl:for-each
                    select="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization']/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference/@wd:Descriptor = 'Create Spend Authorization']">

                    <xsl:value-of select="string-join(wd:Security_Group_Reference/wd:ID[@wd:type = 'Workday_Security_Group_ID'], '|')"/>

                    <xsl:if
                        test="not(wd:Security_Group_Reference) or string-join(wd:Security_Group_Reference/wd:ID[@wd:type = 'Workday_Security_Group_ID'], '|') = 'implementers_wkdyGroup'">
                        <xsl:variable name="wid">
                            <xsl:value-of
                                select="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization']/wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'WID']"/>

                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                        <xsl:variable name="detailsMessage">
                            <xsl:text>Spend Authorizations are in scope but Spend Authorization Business Process Policy has no Security Groups assigned to 'Create Spend Authorization'.</xsl:text>
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0011', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:for-each>


            </xsl:if>
            <xsl:if test="$p.SpendAuth.scope = false()">
                <xsl:for-each
                    select="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization']/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference/@wd:Descriptor = 'Create Spend Authorization']">
                    <xsl:if test="wd:Security_Group_Reference">

                        <xsl:variable name="wid">
                            <xsl:value-of
                                select="/root/wd:Response_Data/wd:Business_Process_Security_Policy[wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'Business_Process_Type'] = 'Spend Authorization']/wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'WID']"
                            />
                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                        <xsl:variable name="SecurityGroupName">
                            <xsl:value-of select="wd:ID[@wd:type = 'Workday_Security_Group_ID']"/>
                        </xsl:variable>

                        <xsl:variable name="detailsMessage">
                            <xsl:text>Spend Authorizations are out of scope but Spend Authorization Business Process Policy has Security Groups assigned to 'Create Spend Authorization'. Removing all initiating security groups from out of scope business process policies is recommended. Business Process Policy may exist independent of the Business Process.</xsl:text>
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0012', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>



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
