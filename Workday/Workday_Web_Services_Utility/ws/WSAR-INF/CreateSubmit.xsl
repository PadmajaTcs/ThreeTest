<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:this="urn:this"
    exclude-result-prefixes="xs map this env" version="3.0">
    
    <xsl:mode on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode name="conditional-copy" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.SubmitOperation"/>
    <xsl:param name="p.AutoComplete"/>
    <xsl:param name='p.OperationConcat'/>
    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>
    <xsl:param name="p.Parameter3"/>
    <xsl:param name="p.Parameter4"/>
    
    <!-- ////////////////////////////////////////////////////////////////////////////////////////// -->
    <!--                                                                                            -->
    <!-- CreateSubmit.xslt used in Workday Web Services Utility                                     -->
    <!-- Detailed steps on how to modify this xslt are listed here:                                 -->
    <!-- https://confluence.workday.com/display/~voltaire.wang/Workday+Web+Services+Utility+WSU     -->
    <!--                                                                                            -->
    <!-- ////////////////////////////////////////////////////////////////////////////////////////// -->
    
    <!-- Ignore list of the elements.  NOTE don't put any nodes in here if you think it could be used in another web service operation -->
    <xsl:accumulator name="GlobalRemoveElements" as="map(xs:string,xs:boolean)" initial-value="map{}">
        <xsl:accumulator-rule
            match="
            /*/*[ends-with(local-name(), '_Request') or local-name() = 'Organization_Add_Update']//*[not(self::wd:ID or
            self::wd:Bill_To_Address_Data or
            self::wd:Customer_Payment_for_Invoices_Reference_ID or
            self::wd:Customer_Deposit_Reference or
            self::wd:Usage_Based_Transaction_ID or
            self::wd:Document_Number or
            self::wd:Business_Document_Line_Split_Reference or
            self::wd:Requisition_Document_Status_Reference or
            self::wd:Ad_hoc_Bank_Transaction_ID or
            self::wd:Ad_Hoc_Payee_ID or
            self::wd:Ad_hoc_Payment_ID or
            self::wd:Ad_hoc_Payment_Reference or
            self::wd:Supplier_Invoice_ID or
            self::wd:Supplier_Invoice_Line_ID or
            self::wd:Version or
            self::wd:Applicant_ID or
            self::wd:Universal_ID or
            self::wd:Address_Reference or
            self::wd:Fulfillment_Source_Reference or
            self::wd:Address_ID or
            self::wd:Award_Billing_Sequence_Number or
            self::wd:Billing_Schedule_Reference_ID or
            self::wd:Billing_Installment_Reference_ID or
            self::wd:Workday_Project_ID or
            self::wd:Project_Event_Status_Reference)]"
            select="map:put($value, local-name(), true())"/>
    </xsl:accumulator>
    
    <!-- 
        This map is intended to be used to remove certain elements from the permitted list
        conditionally based on the request because some elements are shared between systems.
    -->
    <xsl:variable name="RemovalMap"
        select="
        map {'Submit_Supplier_Invoice_Request': ('Ship-To_Address_Reference'),
        'Import_Supplier_Invoice_Request': ('Ship-To_Address_Reference'),
        'Submit_Purchase_Order_Request': ('Purchase_Order_ID', 'Purchase_Order_Line_Reference', 'Ship-To_Address_Reference'),
        'Submit_Receipt_Request': ('Receipt_Number', 'Ship_To_Address_Reference', 'Ship_To_Contact_Reference', 'Deliver_To_Reference'),
        'Put_Sales_Item_Request': 'Sales_Item_ID',
        'Submit_Customer_Invoice_Request': ('Customer_Invoice_Line_Reference', 'Customer_Invoice_Line_Reference_ID'),
        'Import_Customer_Invoice_Request': ('Customer_Invoice_Line_Reference', 'Customer_Invoice_Line_Reference_ID'),
        'Submit_Customer_Contract_Request': ('Receivable_Contract_Line_Reference_ID', 'Customer_Contract_ID', 'Customer_Contract_Number'),
        'Submit_Requisition_Request': ('Requisition_Number', 'Purchase_Order_Line_Reference', 'Requisition_Service_Line_Reference', 'Requisition_Goods_Line_Reference', 'Deliverables_Line_Reference'),
        'Submit_Ad_hoc_Payment_Request': ('Address_Data', 'Bank_Data'),
        'Submit_Customer_Request': ('Phone_Reference', 'Followup_Date', 'Email_Reference', 'Web_Address_Reference', 'Included_Children_Reference', 'Hierarchy_Credit_Limit'),
        'Some_Other_Request': ('Elt1', 'Elt2')
        }"/>
    
    <!-- 
        Matches for the get response.  Matches can't be done dynamically need to add header node here 
        If you are adding a get/submit combination, this is where you would add the response data. This refers to step 2 in the guide above.
    -->
    
    <xsl:template
        match="
        wd:Response_Data/wd:Ad_Hoc_Project_Transaction |
        wd:Response_Data/wd:Customer_Contract |
        wd:Response_Data/wd:Customer_Invoice |
        wd:Response_Data/wd:Customer |
        wd:Response_Data/wd:Usage_Based_Transaction |
        wd:Response_Data/wd:Sales_Item |
        wd:Response_Data/wd:Ad_hoc_Bank_Transaction |
        wd:Response_Data/wd:Ad_Hoc_Payee |
        wd:Response_Data/wd:Ad_hoc_Payment |
        wd:Response_Data/wd:Bank_Account |
        wd:Response_Data/wd:Customer_Invoice |
        wd:Response_Data/wd:Customer_Payment |
        wd:Response_Data/wd:Customer_Deposit |
        wd:Response_Data/wd:Business_Unit |
        wd:Response_Data/wd:Journal_Entry |
        wd:Response_Data/wd:Supplier |
        wd:Response_Data/wd:Purchase_Order |
        wd:Response_Data/wd:Receipt |
        wd:Response_Data/wd:Requisition |
        wd:Response_Data/wd:Organization |
        wd:Response_Data/wd:Direct_Debit_Mandate |
        wd:Response_Data/wd:Sales_Item |
        wd:Response_Data/wd:Supplier_Invoice |
        wd:Response_Data/wd:Project_Plan |
        wd:Response_Data/wd:Ad_hoc_Payment |
        wd:Response_Data/wd:Applicant |
        wd:Response_Data/wd:Billing_Schedule |
        wd:Response_Data/wd:Project |
        wd:Response_Data/wd:Integration_System |
        wd:Response_Data/wd:Award">
        
        <env:Envelope>
            <env:Body>
                
                <xsl:element name="wd:{$p.SubmitOperation}">
                    
                    <!-- 
                        Business Process Parameters elements don't use the same web service aliases!
                        Also only add this if it is a submit web service.
                    -->
                    <xsl:choose>
                        <xsl:when test="starts-with($p.SubmitOperation, 'Submit_') and 
                            $p.SubmitOperation != 'Submit_Billing_Schedule_Request' and
                            $p.AutoComplete = '1' ">
                            <wd:Business_Process_Parameters>
                                <wd:Auto_Complete>
                                    <xsl:value-of select="$p.AutoComplete"/>
                                </wd:Auto_Complete>
                            </wd:Business_Process_Parameters>
                        </xsl:when>
                        <xsl:when test="$p.SubmitOperation = 'Submit_Billing_Schedule_Request'">
                            <wd:Business_Processing_Parameters>
                                <wd:Auto_Complete>
                                    <xsl:value-of select="$p.AutoComplete"/>
                                </wd:Auto_Complete>
                            </wd:Business_Processing_Parameters>
                        </xsl:when>
                    </xsl:choose>
                    
                    <!-- 
                        Common base element between get response and submit web service sample minus the those that have been excluded 
                        Note that some of the elements below have been changed in previous xslt so that the parent elements match.
                        This refers to step 3 in the guide in the first comment.
                    -->
                    
                    <xsl:apply-templates
                        select="
                        wd:Ad_Hoc_Project_Time_Transaction_Data |
                        wd:Customer_Contract_Data |
                        wd:Customer_Invoice_Data |
                        wd:Customer_Invoice_Adjustment_Data |
                        wd:Customer_Data |
                        wd:Usage_Based_Transaction_Data |
                        wd:Sales_Item_Data |
                        wd:Ad_hoc_Bank_Transaction_Data |
                        wd:Ad_Hoc_Payee_Data |
                        wd:Ad_hoc_Payment_Data |
                        wd:Bank_Account_Data |
                        wd:Customer_Payment_Data |
                        wd:Customer_Deposit_Data |
                        wd:Business_Unit_Data |
                        wd:Accounting_Journal_Data |
                        wd:Supplier_Data |
                        wd:Purchase_Order_Data |
                        wd:Receipt_Data |
                        wd:Requisition_Data |
                        wd:Organization_Data |
                        wd:Direct_Debit_Mandate_Data |
                        wd:Sales_Item_Data |
                        wd:Supplier_Invoice_Data |
                        wd:Project_Plan_Data |
                        wd:Applicant_Data |
                        wd:Billing_Schedule_Data |
                        wd:Project_Data |
                        wd:Integration_System_Data |
                        wd:Award_Data"
                        mode="conditional-copy">
                        <xsl:with-param name="permittedElements"
                            select="map:remove(accumulator-before('GlobalRemoveElements'), $RemovalMap($p.SubmitOperation))"
                            tunnel="yes"/>
                    </xsl:apply-templates>
                    
                </xsl:element>
                
            </env:Body>
        </env:Envelope>
    </xsl:template>
    
    <!-- 
        Get_Organizations_Request/Organization_Add_Update
    -->
    <xsl:template match="wd:Organization_Type_Reference[$p.OperationConcat = 'Get_Organizations_Request/Organization_Add_Update']">
        <wd:Organization_Type_Reference>
            <wd:Organization_Type_Name>
                <xsl:value-of select="$p.Parameter1"/>
            </wd:Organization_Type_Name>
        </wd:Organization_Type_Reference>
    </xsl:template>
    
    <xsl:template match="wd:Organization_Subtype_Reference[$p.OperationConcat = 'Get_Organizations_Request/Organization_Add_Update']">
        <wd:Organization_Subtype_Reference>
            <wd:Organization_Subtype_Name>
                <xsl:value-of select="$p.Parameter2"/>
            </wd:Organization_Subtype_Name>
        </wd:Organization_Subtype_Reference>
    </xsl:template>
    
    <xsl:template match="wd:Organization_Visibility_Reference[$p.OperationConcat = 'Get_Organizations_Request/Organization_Add_Update']">
        <wd:Organization_Visibility_Reference>
            <wd:Organization_Visibility_Name>
                <xsl:value-of select="$p.Parameter3"/>
            </wd:Organization_Visibility_Name>
        </wd:Organization_Visibility_Reference>
    </xsl:template>
    
    <xsl:template match="wd:Hierarchy_Data[$p.OperationConcat = 'Get_Organizations_Request/Organization_Add_Update']">
        <xsl:for-each select="wd:Superior_Organization_Reference">
            <wd:Superior_Organization_Reference>
                <xsl:copy-of select="*"/>
            </wd:Superior_Organization_Reference>
        </xsl:for-each>
    </xsl:template>
    
    <!-- 
        Conditional copy all common nodes only if they are in the permitted list
    -->
    
    <xsl:template match="*[not(self::wd:ID)]" mode="conditional-copy">
        <xsl:param name="permittedElements" tunnel="yes"/>
        <xsl:if test="$permittedElements(local-name())">
            <xsl:copy>
                <xsl:copy-of select="@*"/>
                <xsl:apply-templates select="* | text()" mode="#current"/>
            </xsl:copy>
        </xsl:if>
    </xsl:template>
    
</xsl:stylesheet>
