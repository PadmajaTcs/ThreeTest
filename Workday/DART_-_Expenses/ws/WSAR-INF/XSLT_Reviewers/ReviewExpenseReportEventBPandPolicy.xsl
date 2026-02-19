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

    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="/">
        <note>



            <xsl:variable name="WID"
                select="/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'WID']"/>
            <xsl:variable name="WIDString" select="concat('wid: ', $WID)"/>


            <xsl:if
                test="/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Deny_Event_Security_Policy_Permission_Data/wd:Security_Group_Reference/wd:ID[@wd:type = 'Workday_Security_Group_ID'] = 'allUsers_wkdyGroup'">
                <xsl:variable name="detailsMessage">
                    <xsl:text>Expense Report Business Process Policy includes Security Group of 'All Users' allowed to Deny. Denying an Expense Report will 'kill' the transaction.</xsl:text>
                </xsl:variable>

                <xsl:copy-of select="wd:addNode('EX-0001', $detailsMessage, $WIDString)"/>
            </xsl:if>


            <xsl:if
                test="/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Business_Process_Type_Policy_Data/wd:Hide_Comments_from_Worker_as_Event_Subject = 1">
                <xsl:variable name="detailsMessage">
                    <xsl:text>Expense Report Business Process Policy is set to 'Hide Comments from Worker'. Worker will have visibility to 'Send Back' comments but not comments made directly on Expense Report or comments if Expense Report is Denied.</xsl:text>
                </xsl:variable>

                <xsl:copy-of select="wd:addNode('EX-0002', $detailsMessage, $WIDString)"/>
            </xsl:if>

<!--            <xsl:for-each
                select="/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data">
               
                <xsl:variable name="InitiatingAction">
                   <xsl:value-of select="wd:Task_Reference/@wd:Descriptor"/>
                </xsl:variable>
                <xsl:if
                    test="
                        not(wd:Event_Action_Security_Policy_Data/wd:Security_Group_Reference)
                        or (count(wd:Event_Action_Security_Policy_Data/wd:Security_Group_Reference) = 1
                        and wd:Event_Action_Security_Policy_Data/wd:Security_Group_Reference[wd:ID[@wd:type = 'Workday_Security_Group_ID'] = 'implementers_wkdyGroup'])">

                    <xsl:variable name="detailsMessage">
                        <xsl:value-of
                            select="concat('Expense Report Policy has Initiating Action ', $doublequote, $InitiatingAction, $doublequote, ' without Security Groups.')"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0003', $detailsMessage, $WIDString)"/>
                </xsl:if>
            </xsl:for-each>-->


            <!--  <xsl:for-each select="/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data">
                -->
            <xsl:variable name="InitiatingActionList">
                <xsl:text>Create Expense Report for Worker=Create Expense Report</xsl:text>
            </xsl:variable>
            <xsl:for-each select="tokenize($InitiatingActionList,'=')">
            <xsl:variable name="InitiatingAction">
                <xsl:value-of select="."/>
            </xsl:variable>

            <xsl:if test="not($Payload/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference)
                or (count ($Payload/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference)=1
                and $Payload/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference[wd:ID[@wd:type='Workday_Security_Group_ID']='implementers_wkdyGroup'])"> 
                
                <xsl:variable name="detailsMessage">
                    <xsl:value-of select="concat('Expense Report Policy has Initiating Action ',$doublequote,$InitiatingAction,$doublequote,' without Security Groups.')"/>
                    
                </xsl:variable>
                
                <xsl:copy-of select="wd:addNode('EX-0003',$detailsMessage,$WIDString)"/>
            </xsl:if>
            </xsl:for-each>
           <!-- <xsl:variable name="InitiatingAction">
                <xsl:text>Create Expense Report for Worker</xsl:text>
            </xsl:variable>
            <xsl:if test="not(/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference)
                or (count (/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference)=1
                and /root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference[wd:ID[@wd:type='Workday_Security_Group_ID']='implementers_wkdyGroup'])"> 

                 <xsl:variable name="detailsMessage">
                    <xsl:value-of select="concat('Expense Report Policy has Initiating Action ',$doublequote,$InitiatingAction,$doublequote,' without Security Groups.')"/>
                    
                </xsl:variable>
                
                <xsl:copy-of select="wd:addNode('EX-0003',$detailsMessage,$WIDString)"/>
            </xsl:if>
            
            <xsl:variable name="InitiatingAction">
                <xsl:text>Create Expense Report for Pre-Hire</xsl:text>
            </xsl:variable>
            
            <xsl:if test="not(/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference)
                or (count (/root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference)=1
                and /root/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Security_Policy_Data/wd:Event_Action_Security_Policy_Data[wd:Task_Reference[@wd:Descriptor=$InitiatingAction]]/wd:Security_Group_Reference[wd:ID[@wd:type='Workday_Security_Group_ID']='implementers_wkdyGroup'])"> 
                
                <xsl:variable name="detailsMessage">
                    <xsl:value-of select="concat('Expense Report Policy has Initiating Action ',$doublequote,$InitiatingAction,$doublequote,' without Security Groups.')"/>
                    
                </xsl:variable>
                
                <xsl:copy-of select="wd:addNode('EX-0003',$detailsMessage,$WIDString)"/>
            </xsl:if>
          -->


            <!-- Validated Message -->
            <xsl:for-each
                select="/root/wd:Response_Data/wd:Business_Process_Definition/wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data">

                <xsl:if test="wd:Worklet_Mappings_Data/wd:Worklet_Mapping">
                    <xsl:variable name="wid">
                        <xsl:value-of select="../../wd:Business_Process_Definition_Reference/wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="Order">
                        <xsl:value-of select="wd:Order"/>
                    </xsl:variable>
                    <xsl:variable name="BP_Name">

                                <xsl:value-of select="../../wd:Business_Process_Definition_Reference/@wd:Descriptor"/>

                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        <xsl:value-of
                            select="
                                'Expense Report Business Process ', $doublequote, $BP_Name, $doublequote, ' does include Embedded Intelligence (worklets) step order: ', $Order"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0004', $detailsMessage, $widString)"/>
                </xsl:if>

            </xsl:for-each>

            <xsl:for-each select="/root/wd:Response_Data/wd:Business_Process_Definition">
                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Task_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                <xsl:if test="not(wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data/wd:Worklet_Mappings_Data)">

                    <xsl:variable name="BP_Name">

                                <xsl:value-of select="wd:Business_Process_Definition_Reference/@wd:Descriptor"/>

                    </xsl:variable>
                    <xsl:variable name="Step">
                        <xsl:value-of select="wd:Business_Process_Step_ID"/>
                    </xsl:variable>

                    <xsl:variable name="detailsMessage">
                        <xsl:value-of
                            select="'Expense Report Business Process ', $doublequote, $BP_Name, $doublequote, ' does not include Embedded Intelligence (worklets). Embedded intelligence is recommended to provide approvers with additional information and context for expense reports.'"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0004', $detailsMessage, $widString)"/>

                </xsl:if>
            </xsl:for-each>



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
