<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:ws="urn:com.workday/workersync" xmlns:meta="metadata"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is ws meta" version="2.0">


    <xsl:output indent="yes"/>
	<xsl:param name="inApiVersion"/>
    <xsl:template match="wd:Report_Data/wd:Report_Entry">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Submit_Payroll_Input_Request xmlns:wd="urn:com.workday/bsvc" wd:version="{$inApiVersion}">
                    <xsl:apply-templates select="wd:Worker_Business_Process_group"/>
                </wd:Submit_Payroll_Input_Request>
            </env:Body>
        </env:Envelope>
    </xsl:template>

    <xsl:template match="wd:Worker_Business_Process_group">
        <xsl:if test="wd:CF_TF_Create_Clearance_Equipment_Recoveries_MISCD1 = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Deduction_Reference>
                    <wd:ID wd:type="Deduction_Code">
                        <xsl:value-of select="wd:CF_TC_Equipment_Pay_Deduction_Code"/>
                    </wd:ID>
                </wd:Deduction_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID ">
                            <xsl:value-of select="wd:CF_TC_Clearance_Equipment_Input_type"/>
                        </wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Clearance_Equipment_Recoveries_-_amount/@wd:Descriptor,',','.')"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Comment>
                    <xsl:value-of select="wd:CF_ESI_Clearance_Equipment_comment/@wd:Descriptor"/>
                </wd:Comment>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_EE_Clearance_Equipment_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_TF_Create_Clearance_Months_of_Payment_in_Lieu_of_notice_PILON_PLN1 = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of select="wd:CF_TC_Payment_in_Lieu_of_Notice_PILON_Earning_Code"
                        />
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Related_Calculation_ID ">
                            <xsl:value-of select="wd:CF_TC_PILON_Equipment_Input_type"/>
                        </wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="wd:CF_ESI_Clearance_Months_of_Payment_in_Lieu_of_notice_PILON/@wd:Descriptor"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Comment>
                    <xsl:value-of
                        select="wd:CF_ESI_Clearance_Payment_in_Lieu_of_Notice_-_Comment/@wd:Descriptor"
                    />
                </wd:Comment>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_TF_Clearance_Question_is_Termination_Indemnity_-_yes_amount = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of
                            select="wd:CF_TC_Clearance_Indemnity_Pay_Component_type_36475315"/>
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Clearance_Question_is_Termination_Indemnity_-_amount/@wd:Descriptor,',','.')"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Worktag_Data>
                    <wd:Custom_Worktag_08_Reference>
                        <wd:ID wd:type="Custom_Worktag_08_ID">
                            <xsl:value-of
                                select="wd:CF_LRV_Clearance_Question_is_Indemnity_Reason_-_answer_Ref_ID"
                            />
                        </wd:ID>
                    </wd:Custom_Worktag_08_Reference>
                </wd:Worktag_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_EE_Clearance_Indemnity_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_TF_Clearance_Question_is_Termination_Indemnity_-_yes_months = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of
                            select="wd:CF_TC_Clearance_Indemnity_Pay_Component_type_36475315"/>
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Related_Calculation_ID ">
                            <xsl:value-of select="wd:CF_TC_Indemnity_Months_Units"/>
                        </wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="wd:CF_TF_Clearance_Question_is_Termination_Indemnity_-_yes_months_32341775/@wd:Descriptor"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Worktag_Data>
                    <wd:Custom_Worktag_08_Reference>
                        <wd:ID wd:type="Custom_Worktag_08_ID">
                            <xsl:value-of
                                select="wd:CF_LRV_Clearance_Question_is_Indemnity_Reason_-_answer_Ref_ID"
                            />
                        </wd:ID>
                    </wd:Custom_Worktag_08_Reference>
                </wd:Worktag_Data>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_TF_Clearance_Annual_Leave_to_be_Paid_-_answer_is_Yes = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of select="wd:CF_TC_Annual_Leave_Earning_Code"/>
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Related_Calculation_ID ">
                            <xsl:value-of select="wd:CF_TC_Annual_Leave_Units"/>
                        </wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of select="wd:CF_ESI_Clearance_Annual_Leave_days/@wd:Descriptor"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if
            test="wd:CF_TF_Clearance_Question_is_Repatriation_Grant_to_be_paid_-_answer_is_Yes = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of select="wd:CF_TC_Repatriation_Earning_Code"/>
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Related_Calculation_ID ">
                            <xsl:value-of select="wd:CF_TC_Repatriation_Units"/>
                        </wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="wd:CF_ESI_Clearance_Question_is_Repatriation_Grant_weeks/@wd:Descriptor"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if
            test="wd:CF_TF_Clearance_Question_is_Relocation_Grant_to_be_paid_-_answer_is_yes = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of select="wd:CF_TC_Relocation_Pay_Component"/>
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID ">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_LRV_Clearance_Question_is_Relocation_Grant_amount_-_answer/@wd:Descriptor,',','.')"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_TC_Relocation_Grant_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if
            test="wd:CF_TF_Clearance_Question_is_Settling-in_Grant_to_be_paid_-_answer_is_yes = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="parent::wd:Report_Entry/wd:effective"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of select="wd:CF_TC_Settling-in_Earning_Code"/>
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Related_Calculation_ID ">
                            <xsl:value-of select="wd:CF_TC_Settling-in_Grant_Months_Units"/>
                        </wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of select="wd:XMLNAME_1"/>
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if
            test="wd:CF_TF_Clearance_Question_is_Settling-in_Grant_DSA_to_be_paid_-_answer_is_yes = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Earning_Reference>
                    <wd:ID wd:type="Earning_Code">
                        <xsl:value-of select="wd:CF_TC_Settling-in_DSA_Earning_Code"/>
                    </wd:ID>
                </wd:Earning_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID ">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Clearance_Question_is_Settling-in_DSA_amount/@wd:Descriptor,',','.')"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_EE_Clearance_Settling_in_DSA_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_TF_Clearance_Pension_to_be_paid_by_-_answer_for_payroll_payout = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Deduction_Reference>
                    <wd:ID wd:type="Deduction_Code">
                        <xsl:value-of
                            select="wd:CF_EEB_Clearance_Pension_Earning_Code/@wd:Descriptor"/>
                    </wd:ID>
                </wd:Deduction_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of select="replace(wd:CF_ESI_Clearance_Pension_-_amount/@wd:Descriptor,',','.')"/>
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_EE_Clearance_Pension_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_TF_Clearance_SHI_Premium_-_to_be_paid = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Deduction_Reference>
                    <wd:ID wd:type="Deduction_Code">
                        <xsl:value-of select="wd:CF_TC_Clearance_SHI_Premium_Earning_Code"/>
                    </wd:ID>
                </wd:Deduction_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Clearance_SHI_Premium_-_amount/@wd:Descriptor,',','.')"/>
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_EE_Clearance_SHi_Premium_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_ESI_Clearance_SHI_AI_Premium_-_amount = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Deduction_Reference>
                    <wd:ID wd:type="Deduction_Code">
                        <xsl:value-of select="wd:CF_TC_Clearance_SHI_AI_Premium_Earning_Code"/>
                    </wd:ID>
                </wd:Deduction_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Clearance_SHI_AI_Premium_-_amount_96561700/@wd:Descriptor,',','.')"
                        />
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_ESI_Clearance_SHI_AI_Premium_-_amount_87917331"
                        />
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:Flag_-_AFRO_Social_Fund = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Deduction_Reference>
                    <wd:ID wd:type="Deduction_Code">
                        <xsl:value-of select="wd:CF_TC_Clearance_Solidarity_Fund_Earning_Code"/>
                    </wd:ID>
                </wd:Deduction_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Question_is_AFRO_Social_Fund_amount/@wd:Descriptor,',','.')"/>
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:Solidarity_Fund_currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
        <xsl:if test="wd:CF_TF_Clearance_MEC_-_to_be_paid = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Deduction_Reference>
                    <wd:ID wd:type="Deduction_Code">
                        <xsl:value-of select="wd:MEC_Earning_Code"/>
                    </wd:ID>
                </wd:Deduction_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Clearance_MEC_-_amount/@wd:Descriptor,',','.')"/>
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_EE_Clearance_MEC_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
                <xsl:if test="wd:CF_TF_Clearance_Utility_Recoveries_to_be_paid_-_answer_is_yes = 1">
            <wd:Payroll_Input_Data>
                <wd:Batch_ID>INT282-<xsl:value-of select="current-dateTime()"/></wd:Batch_ID>
                <wd:Ongoing_Input>false</wd:Ongoing_Input>
                <wd:Start_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:Start_Date>
                <wd:End_Date>
                    <xsl:value-of select="current-date()"/>
                </wd:End_Date>
                <wd:Worker_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of
                            select="parent::wd:Report_Entry/wd:RPT_LRV_Action_Event_Employee_ID"/>
                    </wd:ID>
                </wd:Worker_Reference>
                <wd:Deduction_Reference>
                    <wd:ID wd:type="Deduction_Code">
                        <xsl:value-of select="wd:CF_TC_Clearance_Utilities_Deduction_Code"/>
                    </wd:ID>
                </wd:Deduction_Reference>
                <wd:Adjustment>true</wd:Adjustment>
                <wd:Additional_Input_Details_Data>
                    <wd:Related_Calculation_Reference>
                        <wd:ID wd:type="Workday_Related_Calculation_ID">W_ORIG</wd:ID>
                    </wd:Related_Calculation_Reference>
                    <wd:Input_Value>
                        <xsl:value-of
                            select="replace(wd:CF_ESI_Clearance_Utility_Recoveries_-_amount/@wd:Descriptor,',','.')"/>
                    </wd:Input_Value>
                </wd:Additional_Input_Details_Data>
                <wd:Currency_Reference>
                    <wd:ID wd:type="Currency_ID">
                        <xsl:value-of select="wd:CF_EE_Clearance_Utility_Currency"/>
                    </wd:ID>
                </wd:Currency_Reference>
            </wd:Payroll_Input_Data>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
