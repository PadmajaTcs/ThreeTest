<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" version="2.0"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:dv="urn:com.workday/dart/hcm/validation/msg"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="wd">
<xsl:param name="p.Tax.scope"/>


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
                select="/env:Envelope/env:Body/wd:Get_Business_Process_Security_Policies_Response/wd:Response_Data/wd:Business_Process_Security_Policy/wd:Business_Process_Type_Reference/wd:ID[@wd:type = 'WID']"/>
            <xsl:variable name="WIDString" select="concat('wid: ', $WID)"/>

            <xsl:variable name="HasTaxConfig" as="xs:boolean">
                <xsl:choose>
                    <xsl:when test="/root/wd:Response_Data/wd:Report_Entry/wd:Tax_Rule_for_Country">
                        <xsl:text>true</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>false</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>


            <xsl:if test="$HasTaxConfig">
                <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item">

                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    
                
			<!--                                                  -->
			<!-- No Longer Required, EX-0021 covering for EX-0020 -->
			<!--                                                  -->
          
                 <!--    <xsl:if
                        test="not(wd:Expense_Item_Data/wd:Expense_Item_Attribute_Data/wd:Expense_Item_Attribute_Type_Reference/wd:ID[@wd:type = 'Expense_Item_Attribute_Type_ID'] = ('Destination Location', 'Travel Country'))">
                        <xsl:variable name="detailsMessage">

                            <xsl:value-of
                                select="concat('Transaction Tax Rules for Country are configured but Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' is missing ', $doublequote, 'Destination Location', $doublequote, ' and/or ', $doublequote, 'Travel Country',$doublequote, ' Attribute. Transaction Tax Rules for Country configuration works in conjunction with the Destination Location and/or Travel Country values on Expense Report Lines. Without a Destination Location or Travel Country on an Expense Report Line, the Transaction Tax Rules for Country will be ignored for this Expense Item.')"/>

                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0020', $detailsMessage, $widString)"/>
                    </xsl:if> -->



                    <xsl:variable name="TravelCountry">
                        <xsl:value-of
                            select="wd:Expense_Item_Data/wd:Expense_Item_Attribute_Data[wd:Expense_Item_Attribute_Type_Reference/wd:ID[@wd:type = 'Expense_Item_Attribute_Type_ID'] = 'Travel Country'][wd:Display_to_User_on_Expense_Report=1]/wd:Required_on_Expense_Report"
                        />
                    </xsl:variable>
                    <xsl:variable name="DestLoc">

                        <xsl:value-of
                            select="wd:Expense_Item_Data/wd:Expense_Item_Attribute_Data[wd:Expense_Item_Attribute_Type_Reference/wd:ID[@wd:type = 'Expense_Item_Attribute_Type_ID'] = 'Destination Location'][wd:Display_to_User_on_Expense_Report=1]/wd:Required_on_Expense_Report"
                        />
                        
                    </xsl:variable>

                    <xsl:variable name="List">
                        <xsl:value-of select="concat($DestLoc,$TravelCountry)"/>
                    </xsl:variable>

                    <xsl:if test="
                        not(contains($List,'1'))and string-length($List)>0
                            ">
    <!--                    <xsl:if
                            test="wd:Expense_Item_Data/wd:Expense_Item_Attribute_Data[wd:Expense_Item_Attribute_Type_Reference/wd:ID[@wd:type = 'Expense_Item_Attribute_Type_ID'] = ('Destination Location','Travel Country')]/wd:Required_on_Expense_Report = 0 and wd:Expense_Item_Data/wd:Expense_Item_Attribute_Data[wd:Expense_Item_Attribute_Type_Reference/wd:ID[@wd:type = 'Expense_Item_Attribute_Type_ID'] = ('Destination Location','Travel Country')]/wd:Display_to_User_on_Expense_Report = 1">
-->                            
                        <xsl:variable name="detailsMessage">

                            <xsl:value-of
                                select="concat('Transaction Tax Rules for Country are configured but Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' does not require ', $doublequote, 'Destination Location', $doublequote, ' or ', $doublequote, 'Travel Country',$doublequote, 'Attribute. While the Destination Location and/or Travel Country Attributes have been configured on the Expense Item, one or both of these attributes have not been marked as required. Without a Destination Location or Travel Country on an Expense Report Line, the Transaction Tax Rules for Country will be ignored for this Expense Item.')"/>
                            
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0021', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>


            <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item[wd:Expense_Item_Data[contains(upper-case(wd:Item_Name), 'MILE')]]">

                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                <xsl:if test="not(wd:Expense_Item_Data/wd:Expense_Rate_Table_Reference)">
                    <!--<xsl:if test="wd:Expense_Item_Data/wd:Fixed_Expense = 0 and not(wd:Expense_Item_Data/wd:Expense_Rate_Table_Reference)">-->
                    <xsl:variable name="detailsMessage">

                        <xsl:value-of
                            select="concat('Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' does not use Expense Rate Table. Recommend creating a related Expense Rate Table.')"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0022', $detailsMessage, $widString)"/>
                </xsl:if>
            </xsl:for-each>



            <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item[wd:Expense_Item_Data[not(wd:Expense_Item_Attribute_Data)]]">

                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                <xsl:if test="wd:Expense_Item_Data/wd:Fixed_Expense = 0 and not(wd:Expense_Item_Data/wd:Expense_Rate_Table_Reference)">
                    <xsl:variable name="detailsMessage">

                        <xsl:value-of
                            select="concat('Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' has no Attributes.')"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0023', $detailsMessage, $widString)"/>
                </xsl:if>
            </xsl:for-each>

            <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item[wd:Expense_Item_Data[not(wd:Expense_Item_Group_Reference)]]">

                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                <xsl:variable name="detailsMessage">

                    <xsl:value-of
                        select="concat('Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' is missing Expense Item Group.')"/>

                </xsl:variable>

                <xsl:copy-of select="wd:addNode('EX-0024', $detailsMessage, $widString)"/>

            </xsl:for-each>


<!--            <xsl:if
                test="
                    /root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = 'Access Expense Item (Segmented)']/wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Group_Reference/wd:ID[@wd:type = 'Tenant_Security_Group_ID'] = 'Unrestricted_Expense_Items_All_Employees'
                    and
                    count(/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = 'Access Expense Item (Segmented)']/wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Group_Reference) > 1
                    ">


                <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item[wd:Expense_Item_Data[not(wd:Expense_Policy_Group_Reference)]]">

                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                    <xsl:variable name="detailsMessage">

                        <xsl:value-of
                            select="concat('Segmented Security for Expense Items is configured and Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' is missing Expense Policy Group.  It is recommended that if Expense Item Segmented Security is configured, then utilize Expense Policy Group to reduce on-going maintenance.')"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0025', $detailsMessage, $widString)"/>

                </xsl:for-each>
            </xsl:if>-->

            <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item[wd:Expense_Item_Data/not(wd:Synonyms_and_Keywords)]">

                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                <xsl:variable name="detailsMessage">

                    <xsl:value-of
                        select="concat('Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' has no Search Keywords. Specify alternate words workers can use to search for this expense item. To separate each term, use a comma.')"/>

                </xsl:variable>

                <xsl:copy-of select="wd:addNode('EX-0026', $detailsMessage, $widString)"/>

            </xsl:for-each>

            <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item[wd:Expense_Item_Data/not(wd:Instructional_Text)]">

                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                <xsl:variable name="detailsMessage">

                    <xsl:value-of
                        select="concat('Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' has no Instructional Text. Directions specific to an Expense Item can be included in Instructional Text that is displayed on the Expense Report Line after selecting an Expense Item.')"/>

                </xsl:variable>

                <xsl:copy-of select="wd:addNode('EX-0027', $detailsMessage, $widString)"/>

            </xsl:for-each>

            <xsl:for-each
                select="/root/wd:Response_Data/wd:Expense_Item[starts-with(wd:Expense_Item_Reference/wd:ID[@wd:type = 'Expense_Item_ID'], 'EXPENSE_ITEM-')]">

                <xsl:variable name="wid">
                    <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>

                <xsl:variable name="detailsMessage">

                    <xsl:value-of
                        select="concat('Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' has default Reference ID.')"/>

                </xsl:variable>

                <xsl:copy-of select="wd:addNode('EX-0028', $detailsMessage, $widString)"/>

            </xsl:for-each>

            <xsl:for-each select="/root/wd:Response_Data/wd:Report_Entry">


                <xsl:if test="wd:Compensation_Plan_Name">

                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:WID"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">

                        <xsl:value-of
                            select="concat('Allowance Plan ', $doublequote, wd:Compensation_Plan_Name, $doublequote, ' is tied to Expense Item ', $doublequote, wd:Reimbursable_Expense_Item/@wd:Descriptor, $doublequote, '.')"/>

                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0029', $detailsMessage, $widString)"/>
                </xsl:if>
            </xsl:for-each>
            <xsl:for-each
                select="/root/wd:Response_Data/wd:Domain_Security_Policy[wd:Domain_Reference/@wd:Descriptor = 'Access Expense Item (Segmented)']">
                <xsl:choose>
                    <xsl:when test="not(wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Group_Reference) or 
                        string-join(wd:Domain_Security_Policy_Data/wd:Security_Policy_Permission_Data/wd:Security_Group_Reference/wd:ID[@wd:type = ('Workday_Security_Group_ID', 'Tenant_Security_Group_ID')], '=') = ('implementers_wkdyGroup=allUsers_wkdyGroup', 'allUsers_wkdyGroup=implementers_wkdyGroup','allUsers_wkdyGroup','implementers_wkdyGroup')">
                        <xsl:variable name="wid">
                            <xsl:value-of select="wd:Domain_Reference/wd:ID[@wd:type = 'WID']"/>
                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                        
                        <xsl:variable name="detailsMessage">
                            <xsl:text>Expense Item Segmented Security has not been implemented.</xsl:text>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('EX-0042', $detailsMessage, $widString)"/>
                    
                    

                    </xsl:when>
                    <xsl:otherwise>
                        <!-- EX-0025 - only execute if Expense Item Segmented Security has been implemented-->
                        <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item[wd:Expense_Item_Data[not(wd:Expense_Policy_Group_Reference)]]">
                            
                            <xsl:variable name="wid">
                                <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                            </xsl:variable>
                            <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                            
                            <xsl:variable name="detailsMessage">
                                
                                <xsl:value-of
                                    select="concat('Segmented Security for Expense Items is configured and Expense Item ', $doublequote, wd:Expense_Item_Reference/@wd:Descriptor, $doublequote, ' is missing Expense Policy Group.  It is recommended that if Expense Item Segmented Security is configured, then utilize Expense Policy Group to reduce on-going maintenance.')"/>
                                
                            </xsl:variable>
                            
                            <xsl:copy-of select="wd:addNode('EX-0025', $detailsMessage, $widString)"/>
                            
                        </xsl:for-each>
                       <!-- EX-0043 - only execute if Expense Item Segmented Security has been implemented-->
                        <xsl:for-each select="/root/wd:Response_Data/wd:Expense_Item_Security_Segment">
                            
                            <xsl:if test="wd:Expense_Item_Security_Segment_Data/wd:Expense_Item_Reference">
                                
                                <xsl:variable name="wid">
                                    <xsl:value-of select="wd:Expense_Item_Reference/wd:ID[@wd:type = 'WID']"/>
                                </xsl:variable>
                                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                                
                                <xsl:variable name="detailsMessage">
                                    
                                    <xsl:value-of
                                        select="concat('Expense Item Segmented Security is configured and Expense Item Security Segment ', $doublequote, wd:Expense_Item_Security_Segment_Reference/@wd:Descriptor, $doublequote, ' references Expense Item(s). Use of Expense Policy Groups is recommended to reduce possible future maintenance of segmented security if Expense Items are created.')"/>
                                    
                                </xsl:variable>
                                
                                <xsl:copy-of select="wd:addNode('EX-0043', $detailsMessage, $widString)"/>
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:otherwise>
                </xsl:choose>
                     


                    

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
                <xsl:choose>
                		<xsl:when test="$ValidationCode ='EX-0021'">
               	 			<xsl:choose>
                					<xsl:when test="$p.Tax.scope"><severity>ERROR</severity></xsl:when>
               					<xsl:otherwise><severity>WARNING</severity></xsl:otherwise>
               				</xsl:choose>
                		</xsl:when>
               		<xsl:otherwise><severity><xsl:value-of select="$ThisValidationMessage/severity"/></severity></xsl:otherwise>
               </xsl:choose>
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
