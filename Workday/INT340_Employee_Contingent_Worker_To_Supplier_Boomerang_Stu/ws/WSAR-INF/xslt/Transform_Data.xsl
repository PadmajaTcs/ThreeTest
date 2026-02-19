<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wtdf="urn:com.workday/weci/tdf"
    xmlns:dt="dtFormat"
    xmlns:dtt="formatDateTime"
    xmlns:xtt="urn:com.workday/xtt"
    xmlns:etv="urn:com.workday/etv"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:ssk="urn:com.workday.custom.ssk.common"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map" xmlns:ws="urn:com.workday/workersync"
    exclude-result-prefixes="xs wtdf dt dtt map ws" version="3.0">
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:param name="globalApiVersion"/>
    <xsl:param name="default.payment.term"/>
    <xsl:param name="additional.payment.type"/>
    <xsl:param name="default.currency"/>
    
    <xsl:param name="worker.type.lookup.data" select="document('mctx:vars/worker.type.map')"/>
    
    <xsl:variable name="is.true" as="xs:boolean" select="true()"/>
    <xsl:variable name="is.false" as="xs:boolean" select="false()"/>
    <xsl:variable name="issue.option" select="'EMAIL'"/>
    <xsl:variable name="usage.type" select="'Business'"/>
    <xsl:variable name="usage.behavior" select="'PROCUREMENT'"/>
    <xsl:variable name="work" select="'WORK'"/>
    <xsl:variable name="home" select="'HOME'"/>
    <xsl:variable name="cost.center.type" select="'Cost_Center'"/>
    <xsl:variable name="active.supplier" select="'ACTIVE'"/>
    <xsl:variable name="salary.payment" select="'Salary Payments'"/>
    <xsl:variable name="non.salary.payment" select="'Non Salary Payments'"/>
    <xsl:variable name="payment.type.ddp" select="'DDP'"/>
    <xsl:variable name="payment.type.eft" select="'EFT'"/>
    <xsl:variable name="primary.bank" select="'Primary Bank'"/>
    <xsl:variable name="Secondary.bank" select="'Secondary Bank'"/>
    
    <xsl:template match="ws:Worker">
        
        <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="ws:Worker" mode="in-memory">
        <xsl:variable name="employee.id" select="ws:Summary/ws:Employee_ID"/>
        <xsl:variable name="employee.name"><xsl:value-of select="ws:Summary/ws:Name"/></xsl:variable>
        <xsl:variable name="employee.name.id"><xsl:value-of select="$employee.name || ' (' || $employee.id || ')'"/></xsl:variable>
        <xsl:variable name="worker.type" select="ws:Additional_Information/ws:Worker_Type"/>
        <xsl:variable name="supplier.category.mapping"><xsl:value-of select="$worker.type.lookup.data/wd:Integration_Map_Data/wd:Integration_Map_Value_Data[wd:Internal_Value_Data/wd:Text=$worker.type]/wd:External_Value_Data/wd:Text"/></xsl:variable>
        <xsl:variable name="supplier.category"><xsl:value-of select="if ($supplier.category.mapping = '') then ($worker.type.lookup.data/wd:Integration_Map_Data/wd:Default_Value_Data/wd:Text) else ($supplier.category.mapping)"/></xsl:variable>
        <xsl:variable name="status" select="$active.supplier"/>
        <xsl:variable name="name" select="upper-case(concat(ws:Personal/ws:Name_Data/ws:First_Name, ', ', ws:Personal/ws:Name_Data/ws:Last_Name))"/>
        <xsl:variable name="non.salary.payment.election"><xsl:copy-of select="ws:Additional_Information/ws:Payment_Election[ws:Pay_Type=$non.salary.payment]"/></xsl:variable>
        <xsl:variable name="salary.payment.election"><xsl:copy-of select="ws:Additional_Information/ws:Payment_Election[ws:Pay_Type=$salary.payment]"/></xsl:variable>
        <xsl:variable name="default.currency"><xsl:value-of select="$default.currency"/></xsl:variable>
        <xsl:variable name="cost.center"><xsl:value-of select="ws:Position/ws:Organization_Data[ws:Organization_Type=$cost.center.type]/ws:Organization"/></xsl:variable>
        <xsl:variable name="universal.id"><xsl:value-of select="ws:Additional_Information/ws:Universal_ID"/></xsl:variable>
        
        <xsl:variable name="email">
            <xsl:choose>
                <xsl:when test="ws:Personal/ws:Email_Data/ws:Email_Type = $work">
                    <xsl:value-of select="ws:Personal/ws:Email_Data[ws:Email_Type = $work]/ws:Email_Address"/>
                </xsl:when>
                <xsl:when test="ws:Personal/ws:Email_Data/ws:Email_Type = $home">
                    <xsl:value-of select="ws:Personal/ws:Email_Data[ws:Email_Type = $home]/ws:Email_Address"/>
                </xsl:when>
            </xsl:choose>
        </xsl:variable>
        
        <xsl:message select="ssk:createMessage('info', $employee.name.id, $employee.name.id || ' has been processed to convert or update to the Supplier', $universal.id)" />
        
        <wd:Submit_Supplier_Request wd:Add_Only="{$is.false}"
            xmlns:wd="urn:com.workday/bsvc"
            wd:version="{$globalApiVersion}">
            <wd:Business_Process_Parameters>
                <wd:Auto_Complete><xsl:value-of select="$is.true"/></wd:Auto_Complete>
            </wd:Business_Process_Parameters>
            
            <wd:Supplier_Data>
                <wd:Submit><xsl:value-of select="$is.true"/></wd:Submit>
                <wd:Supplier_Status_Data>
                    <wd:Status_Reference>
                        <wd:ID wd:type="Business_Entity_Status_Value_ID"><xsl:value-of select="$status"/></wd:ID>
                    </wd:Status_Reference>
                </wd:Supplier_Status_Data>
                <wd:Supplier_Reference_ID><xsl:value-of select="$universal.id"/></wd:Supplier_Reference_ID>
                <wd:Supplier_ID><xsl:value-of select="$employee.id"/></wd:Supplier_ID>
                <wd:Supplier_Name><xsl:value-of select="$name"/></wd:Supplier_Name>
                
                <xsl:variable name="non.salary.payment.type" select="$non.salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]/ws:Payment_Type"/>
                <xsl:variable name="salary.payment.type1" select="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]/ws:Payment_Type"/>
                <xsl:variable name="salary.payment.type2" select="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=2]/ws:Payment_Type"/>
                
                <!-- MAXIMUM 2 PAYMENT TYPES FROM WORKER PAYMENT ELECTION WITH ADDITIONAL PAYMENT TYPE FROM INTEGATION ATTRIBUTE.
                     FIRT LOOK AT NON SALARY PAYMENT ELECTION, THEN ONLY LOOK AT SALARY PAYMENT ELECTION.
                     REMOVE DUPLICATE PAYMENT TYPE LOGIC. -->
                <xsl:variable name="accepted.payment.type">
                    <xsl:choose>
                        <xsl:when test="$non.salary.payment.type and $salary.payment.type1">
                            <xsl:choose>
                                <xsl:when test="$non.salary.payment.type = $salary.payment.type1">
                                    <xsl:value-of select="concat($non.salary.payment.type, ',', $additional.payment.type)"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of select="concat($non.salary.payment.type, ',', $salary.payment.type1, ',', $additional.payment.type)"/>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:when>
                        
                        <xsl:when test="$non.salary.payment.type">
                            <xsl:value-of select="concat($non.salary.payment.type, ',', $additional.payment.type)"/>
                        </xsl:when>
                        
                        <xsl:when test="$salary.payment.type1 and $salary.payment.type2">
                            <xsl:choose>
                                <xsl:when test="$salary.payment.type1 = $salary.payment.type2">
                                    <xsl:value-of select="concat($salary.payment.type1, ',', $additional.payment.type)"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of select="concat($salary.payment.type1, ',', $salary.payment.type2, ',', $additional.payment.type)"/>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:when>
                        
                        <xsl:when test="$salary.payment.type1">
                            <xsl:value-of select="concat($salary.payment.type1, ',', $additional.payment.type)"/>
                        </xsl:when>
                        
                        <xsl:otherwise>
                            <xsl:value-of select="$additional.payment.type"/>
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:variable>
                                
                <xsl:for-each select="tokenize($accepted.payment.type, ',')">
                    <!-- REPLACE PAYMENT TYPE END WITH DDP TO EFT  -->
                    <xsl:variable name="payment.type" select="."/>
                    <xsl:variable name="replace.ddp.eft" select="if (upper-case(substring($payment.type, string-length($payment.type) - 2)) = $payment.type.ddp) then (concat(substring($payment.type, 1, string-length($payment.type) - 3), $payment.type.eft)) else ($payment.type)"/>
                    <xsl:if test="position() = 1">
                        <wd:Default_Payment_Type_Reference>
                            <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="$replace.ddp.eft"/></wd:ID>
                        </wd:Default_Payment_Type_Reference>
                    </xsl:if>
                    
                    <wd:Payment_Types_Accepted_Reference>
                        <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="$replace.ddp.eft"/></wd:ID>
                    </wd:Payment_Types_Accepted_Reference>
                </xsl:for-each>
                
                <wd:Supplier_Category_Reference>
                    <wd:ID wd:type="Supplier_Category_ID"><xsl:value-of select="$supplier.category"/></wd:ID>
                </wd:Supplier_Category_Reference>
                <wd:Payment_Terms_Reference>
                    <wd:ID wd:type="Payment_Terms_ID"><xsl:value-of select="$default.payment.term"/></wd:ID>
                </wd:Payment_Terms_Reference>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID"><xsl:value-of select="$default.currency"/></wd:ID>
                </wd:Currency_Reference>
                
                <wd:Business_Entity_Data>
                    <wd:Business_Entity_Name><xsl:value-of select="$name"/></wd:Business_Entity_Name>
                    <wd:Contact_Data>
                        <xsl:if test="$email">
                            <wd:Email_Address_Data>
                                <wd:Email_Address><xsl:value-of select="$email"/></wd:Email_Address>
                                <wd:Usage_Data wd:Public="{$is.true}">
                                    <wd:Type_Data wd:Primary="{$is.true}">
                                        <wd:Type_Reference>
                                            <wd:ID wd:type="Communication_Usage_Type_ID"><xsl:value-of select="$usage.type"/></wd:ID>
                                        </wd:Type_Reference>
                                    </wd:Type_Data>
                                    <wd:Use_For_Reference>
                                        <wd:ID wd:type="Communication_Usage_Behavior_ID"><xsl:value-of select="$usage.behavior"/></wd:ID>
                                    </wd:Use_For_Reference>
                                </wd:Usage_Data>
                            </wd:Email_Address_Data>
                        </xsl:if>
                    </wd:Contact_Data>
                </wd:Business_Entity_Data>
                
                <!-- MAXIMUM 2 BANK FROM WORKER PAYMENT ELECTION.
                     FIRT LOOK AT NON SALARY PAYMENT ELECTION, THEN ONLY LOOK AT SALARY PAYMENT ELECTION. -->
                <xsl:variable name="bank1">
                    <xsl:choose>
                        <xsl:when test="$non.salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]/ws:Account_Type">
                            <xsl:copy-of select="$non.salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]"/>
                        </xsl:when>
                        <xsl:when test="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]/ws:Account_Type">
                            <xsl:copy-of select="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]"/>
                        </xsl:when>
                        <xsl:when test="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=2]/ws:Account_Type">
                            <xsl:copy-of select="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=2]"/>
                        </xsl:when>
                    </xsl:choose>
                </xsl:variable>
                
                <xsl:variable name="bank2">
                    <xsl:choose>
                        <xsl:when test="$non.salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]/ws:Account_Type and $salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]/ws:Account_Type">
                            <xsl:copy-of select="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]"/>
                        </xsl:when>
                        <xsl:when test="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=1]/ws:Account_Type and $salary.payment.election/ws:Payment_Election[ws:Pay_Order=2]/ws:Account_Type">
                            <xsl:copy-of select="$salary.payment.election/ws:Payment_Election[ws:Pay_Order=2]"/>
                        </xsl:when>
                    </xsl:choose>
                </xsl:variable>
                
                <xsl:if test="$bank1/ws:Payment_Election/ws:Account_Type">
                    <!-- REPLACE PAYMENT TYPE END WITH DDP TO EFT  -->
                    <xsl:variable name="payment.type" select="$bank1/ws:Payment_Election/ws:Payment_Type"/>
                    <xsl:variable name="replace.ddp.eft" select="if (upper-case(substring($payment.type, string-length($payment.type) - 2)) = $payment.type.ddp) then (concat(substring($payment.type, 1, string-length($payment.type) - 3), $payment.type.eft)) else ($payment.type)"/>
                    <wd:Settlement_Account_Widget_Data wd:Replace_All="{$is.true}">
                        <wd:Settlement_Account_Data wd:Delete="{$is.false}">
                            <wd:Country_Reference>
                                <wd:ID wd:type="ISO_3166-1_Alpha-3_Code"><xsl:value-of select="$bank1/ws:Payment_Election/ws:Country"/></wd:ID>
                            </wd:Country_Reference>
                            <wd:Bank_Account_Type_Reference>
                                <wd:ID wd:type="Bank_Account_Type_Code"><xsl:value-of select="$bank1/ws:Payment_Election/ws:Account_Type"/></wd:ID>
                            </wd:Bank_Account_Type_Reference>
                            <wd:Accepts_Payment_Types_Reference>
                                <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="$replace.ddp.eft"/></wd:ID>
                            </wd:Accepts_Payment_Types_Reference>
                            <wd:Payment_Types_Reference>
                                <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="$replace.ddp.eft"/></wd:ID>
                            </wd:Payment_Types_Reference>
                            <wd:Bank_Account_Number><xsl:value-of select="$bank1/ws:Payment_Election/ws:Account_Number"/></wd:Bank_Account_Number>
                            <wd:Bank_Name><xsl:value-of select="$bank1/ws:Payment_Election/ws:Bank_Name"/></wd:Bank_Name>
                            <wd:Bank_Account_Nickname><xsl:value-of select="$primary.bank"/></wd:Bank_Account_Nickname>
                            <xsl:if test="$bank1/ws:Payment_Election/ws:Bank_Account_Name">
                                <wd:Bank_Account_Name><xsl:value-of select="$bank1/ws:Payment_Election/ws:Bank_Account_Name"/></wd:Bank_Account_Name>
                            </xsl:if>
                            <xsl:if test="$bank1/ws:Payment_Election/ws:Bank_Account_Nickname">
                                <wd:Bank_Account_Nickname><xsl:value-of select="$bank1/ws:Payment_Election/ws:Bank_Account_Nickname"/></wd:Bank_Account_Nickname>
                            </xsl:if>
                            <xsl:if test="$bank1/ws:Payment_Election/ws:Bank_ID">
                                <wd:Routing_Transit_Number><xsl:value-of select="$bank1/ws:Payment_Election/ws:Bank_ID"/></wd:Routing_Transit_Number>
                            </xsl:if>
                            <xsl:if test="$bank1/ws:Payment_Election/ws:Branch_ID">
                                <wd:Branch_ID><xsl:value-of select="$bank1/ws:Payment_Election/ws:Branch_ID"/></wd:Branch_ID>
                            </xsl:if>
                            <xsl:if test="$bank1/ws:Payment_Election/ws:BIC">
                                <wd:SWIFT_Bank_Identification_Code><xsl:value-of select="$bank1/ws:Payment_Election/ws:BIC"/></wd:SWIFT_Bank_Identification_Code>    
                            </xsl:if>
                            <xsl:if test="$bank1/ws:Payment_Election/ws:IBAN">
                                <wd:IBAN><xsl:value-of select="$bank1/ws:Payment_Election/ws:IBAN"/></wd:IBAN>
                            </xsl:if>
                        </wd:Settlement_Account_Data>
                        
                        <xsl:if test="$bank2/ws:Payment_Election/ws:Account_Type">
                            <xsl:variable name="bank1.payment.type" select="$bank1/ws:Payment_Election/ws:Payment_Type"/>
                            <xsl:variable name="bank2.payment.type" select="$bank2/ws:Payment_Election/ws:Payment_Type"/>
                            <xsl:variable name="replace.ddp.eft" select="if (upper-case(substring($bank2.payment.type, string-length($bank2.payment.type) - 2)) = $payment.type.ddp) then (concat(substring($bank2.payment.type, 1, string-length($bank2.payment.type) - 3), $payment.type.eft)) else ($bank2.payment.type)"/>                                                       
                            <wd:Settlement_Account_Data wd:Delete="{$is.false}">
                                <wd:Country_Reference>
                                    <wd:ID wd:type="ISO_3166-1_Alpha-3_Code"><xsl:value-of select="$bank2/ws:Payment_Election/ws:Country"/></wd:ID>
                                </wd:Country_Reference>
                                <wd:Bank_Account_Type_Reference>
                                    <wd:ID wd:type="Bank_Account_Type_Code"><xsl:value-of select="$bank2/ws:Payment_Election/ws:Account_Type"/></wd:ID>
                                </wd:Bank_Account_Type_Reference>
                                <wd:Accepts_Payment_Types_Reference>
                                    <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="$replace.ddp.eft"/></wd:ID>
                                </wd:Accepts_Payment_Types_Reference>
                                
                                <!-- NO DUPLICATE PAYMENT TYPE ALLOW FOR SETTLEMENT BANK. CHECK BANK1 AND BANK2 PAYMENT TYPE -->
                                <xsl:if test="$bank1.payment.type != $bank2.payment.type">
                                    <wd:Payment_Types_Reference>
                                        <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="$replace.ddp.eft"/></wd:ID>
                                    </wd:Payment_Types_Reference>
                                </xsl:if>
                                
                                <wd:Bank_Account_Number><xsl:value-of select="$bank2/ws:Payment_Election/ws:Account_Number"/></wd:Bank_Account_Number>
                                <wd:Bank_Name><xsl:value-of select="$bank2/ws:Payment_Election/ws:Bank_Name"/></wd:Bank_Name>
                                <wd:Bank_Account_Nickname><xsl:value-of select="$Secondary.bank"/></wd:Bank_Account_Nickname>
                                <xsl:if test="$bank2/ws:Payment_Election/ws:Bank_Account_Name">
                                    <wd:Bank_Account_Name><xsl:value-of select="$bank2/ws:Payment_Election/ws:Bank_Account_Name"/></wd:Bank_Account_Name>
                                </xsl:if>
                                <xsl:if test="$bank2/ws:Payment_Election/ws:Bank_Account_Nickname">
                                    <wd:Bank_Account_Nickname><xsl:value-of select="$bank2/ws:Payment_Election/ws:Bank_Account_Nickname"/></wd:Bank_Account_Nickname>
                                </xsl:if>
                                <xsl:if test="$bank2/ws:Payment_Election/ws:Bank_ID">
                                    <wd:Routing_Transit_Number><xsl:value-of select="$bank2/ws:Payment_Election/ws:Bank_ID"/></wd:Routing_Transit_Number>
                                </xsl:if>
                                <xsl:if test="$bank2/ws:Payment_Election/ws:Branch_ID">
                                    <wd:Branch_ID><xsl:value-of select="$bank2/ws:Payment_Election/ws:Branch_ID"/></wd:Branch_ID>
                                </xsl:if>
                                <xsl:if test="$bank2/ws:Payment_Election/ws:BIC">
                                    <wd:SWIFT_Bank_Identification_Code><xsl:value-of select="$bank2/ws:Payment_Election/ws:BIC"/></wd:SWIFT_Bank_Identification_Code>
                                </xsl:if>
                                <xsl:if test="$bank2/ws:Payment_Election/ws:IBAN">
                                    <wd:IBAN><xsl:value-of select="$bank2/ws:Payment_Election/ws:IBAN"/></wd:IBAN>
                                </xsl:if>
                            </wd:Settlement_Account_Data>
                        </xsl:if>
                    </wd:Settlement_Account_Widget_Data>
                </xsl:if>
                
                <wd:Related_Worktag_Data wd:Replace_All="{$is.false}">
                    <wd:Related_Worktags_by_Type_Data>
                        <wd:Worktag_Type_Reference>
                            <wd:ID wd:type="Worktag_Type_ID"><xsl:value-of select="$cost.center.type"/></wd:ID>
                        </wd:Worktag_Type_Reference>
                        <wd:Default_Worktag_Data wd:Delete_Default_Value="{$is.false}">
                            <wd:Default_Worktag_Reference>
                                <wd:ID wd:type="Cost_Center_Reference_ID"><xsl:value-of select="$cost.center"/></wd:ID>
                            </wd:Default_Worktag_Reference>
                        </wd:Default_Worktag_Data>
                    </wd:Related_Worktags_by_Type_Data>
                </wd:Related_Worktag_Data>
            </wd:Supplier_Data>
        </wd:Submit_Supplier_Request>
    </xsl:template>
    
    <xsl:function name="ssk:createMessage">
        <xsl:param name="level" as="xs:string"/>
        <xsl:param name="message" as="xs:string"/>
        <xsl:param name="details" as="xs:string?"/>
        <xsl:param name="referenceId" as="xs:string"/>
        
        <xsl:message>
            <xsl:value-of select="concat(
                '&lt;lm&gt;',
                '&lt;l&gt;', lower-case($level), '&lt;/l&gt;', 
                '&lt;m&gt;', $message, '&lt;/m&gt;', 
                '&lt;d&gt;', $details, '&lt;/d&gt;', 
                '&lt;r&gt;', $referenceId, '&lt;/r&gt;',
                '&lt;/lm&gt;'
                )"/>
        </xsl:message>
    </xsl:function>
</xsl:stylesheet>
