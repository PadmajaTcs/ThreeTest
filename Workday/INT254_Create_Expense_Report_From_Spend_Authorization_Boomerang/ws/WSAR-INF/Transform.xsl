<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xdiff="urn:com.workday/esb/xdiff"
    xmlns:wd="urn:com.workday/bsvc">
    <xsl:output method="xml"/>
    <xsl:template match="/">
	
	<xsl:variable name="company" select ="wd:Report_Data/wd:Report_Entry/wd:Company/wd:ID[@wd:type='Company_Reference_ID']"/>
	<xsl:variable name="currentDate" select="substring(wd:Report_Data/wd:Report_Entry/wd:CurrentDate,0,11)"/>
	
<env:Envelope
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema">
    <env:Body>
        <wd:Submit_Expense_Report_Request
            xmlns:wd="urn:com.workday/bsvc"
            wd:Add_Only="true"
            wd:version="v41.0">
            <wd:Business_Process_Parameters>
                <wd:Auto_Complete>true</wd:Auto_Complete>
            </wd:Business_Process_Parameters>
            <wd:Expense_Report_Data>
                <wd:Expense_Payee_Reference>
                    <wd:ID wd:type="Employee_ID"><xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:Worker/wd:ID[@wd:type='Employee_ID']"/></wd:ID>
                </wd:Expense_Payee_Reference>
                <wd:Currency_Reference>
                <wd:ID wd:type="Currency_ID">
                <xsl:choose>
                <xsl:when test="wd:Report_Data/wd:Report_Entry/wd:Currency2/wd:ID[@wd:type='Currency_ID']"> 
                <xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:Currency2/wd:ID[@wd:type='Currency_ID']"/>
                </xsl:when>
                <xsl:otherwise>
                <xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:Currency/wd:ID[@wd:type='Currency_ID']"/>
                </xsl:otherwise>
                </xsl:choose>
                    </wd:ID>
                </wd:Currency_Reference>
                <wd:Company_Reference>
                    <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:Company/wd:ID[@wd:type='Company_Reference_ID']"/></wd:ID>
                </wd:Company_Reference>
                <wd:Locked_in_Workday>true</wd:Locked_in_Workday>
                <wd:Expense_Report_Date><xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:SALineGroup[position() = 1]/wd:BudgetDate"/></wd:Expense_Report_Date>
				<!--  <wd:Expense_Report_Status>Draft</wd:Expense_Report_Status> -->
                <xsl:if test="exists(wd:Report_Data/wd:Report_Entry/wd:BusinessPurpose)">
                <wd:Business_Purpose_Reference>
                    <wd:ID wd:type="Business_Purpose_ID"><xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:BusinessPurpose"/></wd:ID>
                </wd:Business_Purpose_Reference>
                </xsl:if>
                <wd:Payment_Type_Reference>
                    <wd:ID wd:type="Payment_Type_ID"><xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:ReimbPaymentType/wd:ID[@wd:type='Payment_Type_ID']"/></wd:ID>
                </wd:Payment_Type_Reference>
                <wd:Memo><xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:UpdateComment"/></wd:Memo>
                 <wd:Spend_Authorization_Reference>
                    <wd:ID wd:type="Spend_Authorization_ID"><xsl:value-of select="wd:Report_Data/wd:Report_Entry/wd:SAID"/></wd:ID>
                </wd:Spend_Authorization_Reference>
				 <wd:Final_Expense_Report_for_Spend_Authorization>false</wd:Final_Expense_Report_for_Spend_Authorization>
				<xsl:for-each select="wd:Report_Data/wd:Report_Entry/wd:SALineGroup">
				<wd:Expense_Report_Lines_Replacement_Data>
                    <wd:Expense_Report_Line_Date><xsl:value-of select="$currentDate"/></wd:Expense_Report_Line_Date>
                    <wd:Expense_Item_Reference>
                        <wd:ID wd:type="Expense_Item_ID"><xsl:value-of select="wd:ExpenseItem/wd:ID[@wd:type='Expense_Item_ID']"/></wd:ID>
                    </wd:Expense_Item_Reference>
                    <wd:Quantity><xsl:value-of select="wd:Quantity"/></wd:Quantity>
                    <wd:Amount><xsl:value-of select="wd:PerUnitAmount"/></wd:Amount>
                    <wd:Currency_Reference>
                        <wd:ID wd:type="Currency_ID"><xsl:value-of select="wd:Currency/wd:ID[@wd:type='Currency_ID']"/></wd:ID>
                    </wd:Currency_Reference>
                    <wd:Total_Amount><xsl:value-of select="wd:TotalAmount"/></wd:Total_Amount>
                    <wd:Billable>true</wd:Billable>
                    <!--  <wd:Company_Reference>
                        <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="$company"/></wd:ID>
                    </wd:Company_Reference> -->
                    <!-- <wd:Worktag_Reference> -->
                        <!-- <wd:ID wd:type="Academic_Level_ID" wd:parent_id="abcdef" wd:parent_type="WID">abcdef</wd:ID> -->
                    <!-- </wd:Worktag_Reference> -->
                    <xsl:if test="exists(wd:Cost_Center/wd:ID[@wd:type='Cost_Center_Reference_ID'])">
					<wd:Worktag_Reference>
							<wd:ID wd:type="Cost_Center_Reference_ID"><xsl:value-of select="wd:Cost_Center/wd:ID[@wd:type='Cost_Center_Reference_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:StrategicOutput/wd:ID[@wd:type='Custom_Organization_Reference_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Custom_Organization_Reference_ID"><xsl:value-of select="wd:StrategicOutput/wd:ID[@wd:type='Custom_Organization_Reference_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:Location/wd:ID[@wd:type='Location_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Location_ID"><xsl:value-of select="wd:Location/wd:ID[@wd:type='Location_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:WorkplanTask/wd:ID[@wd:type='Custom_Organization_Reference_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Custom_Organization_Reference_ID"><xsl:value-of select="wd:WorkplanTask/wd:ID[@wd:type='Custom_Organization_Reference_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:TopTask/wd:ID[@wd:type='Custom_Organization_Reference_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Custom_Organization_Reference_ID"><xsl:value-of select="wd:TopTask/wd:ID[@wd:type='Custom_Organization_Reference_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:PurposeCode/wd:ID[@wd:type='Custom_Worktag_3_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Custom_Worktag_3_ID"><xsl:value-of select="wd:PurposeCode/wd:ID[@wd:type='Custom_Worktag_3_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:Region/wd:ID[@wd:type='Region_Reference_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Region_Reference_ID"><xsl:value-of select="wd:Region/wd:ID[@wd:type='Region_Reference_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:Grant/wd:ID[@wd:type='Grant_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Grant_ID"><xsl:value-of select="wd:Grant/wd:ID[@wd:type='Grant_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:Fund/wd:ID[@wd:type='Fund_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Fund_ID"><xsl:value-of select="wd:Fund/wd:ID[@wd:type='Fund_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:MinorSpendCategory/wd:ID[@wd:type='Custom_Worktag_09_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Custom_Worktag_09_ID"><xsl:value-of select="wd:MinorSpendCategory/wd:ID[@wd:type='Custom_Worktag_09_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
						<xsl:if test="exists(wd:project/wd:ID[@wd:type='Project_ID'])">
						<wd:Worktag_Reference>
							<wd:ID wd:type="Project_ID"><xsl:value-of select="wd:project/wd:ID[@wd:type='Project_ID']"/></wd:ID>
						</wd:Worktag_Reference>
						</xsl:if>
                      <!--   <wd:Memo><xsl:value-of select="wd:memo"/></wd:Memo> -->
                    
                    
                    <!-- <wd:Available_Spend_Authorization_Line_Reference> -->
                        <!-- <wd:ID wd:type="IID">abcdef</wd:ID> -->
                    <!-- </wd:Available_Spend_Authorization_Line_Reference> -->
                    <!-- <wd:Expense_Item_Details_Data> -->
                        <!-- <wd:Origin_Address>abcdef</wd:Origin_Address> -->
                        <!-- <wd:Round_Trip>true</wd:Round_Trip> -->
                        <!-- <wd:Destination_Address>abcdef</wd:Destination_Address> -->
                        <!-- <wd:Estimated_Distance_of_Driving_Route>12678967.54</wd:Estimated_Distance_of_Driving_Route> -->
                        <!-- <wd:Trip_Distance_Including_Diversions>12678967.54</wd:Trip_Distance_Including_Diversions> -->
                        <!-- <wd:One-Way_Daily_Commute_Distance>12678967.54</wd:One-Way_Daily_Commute_Distance> -->
                        <!-- <wd:Distance_to_Expense>12678967.54</wd:Distance_to_Expense> -->
                        <!-- <wd:Account_Number>abcdef</wd:Account_Number> -->
                        <!-- <wd:Business_Topics>abcdef</wd:Business_Topics> -->
                        <!-- <wd:Business_Reason>abcdef</wd:Business_Reason> -->
                        <!-- <wd:Reservation_Number>abcdef</wd:Reservation_Number> -->
                        <!-- <wd:Ticket_Number>abcdef</wd:Ticket_Number> -->
                        <!-- <wd:Merchant>abcdef</wd:Merchant> -->
                        <!-- <wd:Merchant_Tax_ID>abcdef</wd:Merchant_Tax_ID> -->
                        <!-- <wd:Country_Reference> -->
                            <!-- <wd:ID wd:type="ISO_3166-1_Alpha-2_Code">abcdef</wd:ID> -->
                        <!-- </wd:Country_Reference> -->
                        <!-- <wd:Travel_Region_Reference> -->
                            <!-- <wd:ID wd:type="Country_Region_ID">abcdef</wd:ID> -->
                        <!-- </wd:Travel_Region_Reference> -->
                        <!-- <wd:Origination_Location_Reference> -->
                            <!-- <wd:ID wd:type="Airport_ID">abcdef</wd:ID> -->
                        <!-- </wd:Origination_Location_Reference> -->
                        <!-- <wd:Destination_Location_Reference> -->
                            <!-- <wd:ID wd:type="Airport_ID">abcdef</wd:ID> -->
                        <!-- </wd:Destination_Location_Reference> -->
                        <!-- <wd:Invoice_Type_Reference> -->
                            <!-- <wd:ID wd:type="Invoice_Type_ID">abcdef</wd:ID> -->
                        <!-- </wd:Invoice_Type_Reference> -->
                        <!-- <wd:Attendee_Reference_Data> -->
                            <!-- <wd:Worker_Reference> -->
                                <!-- <wd:ID wd:type="Employee_ID">abcdef</wd:ID> -->
                            <!-- </wd:Worker_Reference> -->
                        <!-- </wd:Attendee_Reference_Data> -->
                        <!-- <wd:Recipient_Reference_Data> -->
                            <!-- <wd:Worker_Reference> -->
                                <!-- <wd:ID wd:type="Employee_ID">abcdef</wd:ID> -->
                            <!-- </wd:Worker_Reference> -->
                        <!-- </wd:Recipient_Reference_Data> -->
                        <!-- <wd:Eligibility_Reference> -->
                            <!-- <wd:ID wd:type="Eligibility_ID">abcdef</wd:ID> -->
                        <!-- </wd:Eligibility_Reference> -->
                        <!-- <wd:Class_of_Service_Reference> -->
                            <!-- <wd:ID wd:type="Class_of_Service_Value">abcdef</wd:ID> -->
                        <!-- </wd:Class_of_Service_Reference> -->
                        <!-- <wd:Daily_Rate>12678967.54</wd:Daily_Rate> -->
                        <!-- <wd:Reference_Number>abcdef</wd:Reference_Number> -->
                        <!-- <wd:Classes_of_Service_Reference> -->
                            <!-- <wd:ID wd:type="Class_of_Service_Value">abcdef</wd:ID> -->
                        <!-- </wd:Classes_of_Service_Reference> -->
                        <!-- <wd:Document_Number>abcdef</wd:Document_Number> -->
                        <!-- <wd:Merchant_Postal_Code>abcdef</wd:Merchant_Postal_Code> -->
                        <!-- <wd:Merchant_Address>abcdef</wd:Merchant_Address> -->
                        <!-- <wd:Merchant_City>abcdef</wd:Merchant_City> -->
                        <!-- <wd:Merchant_Country_Reference> -->
                            <!-- <wd:ID wd:type="ISO_3166-1_Alpha-2_Code">abcdef</wd:ID> -->
                        <!-- </wd:Merchant_Country_Reference> -->
                        <!-- <wd:Merchant_Region_Reference> -->
                            <!-- <wd:ID wd:type="Country_Region_ID">abcdef</wd:ID> -->
                        <!-- </wd:Merchant_Region_Reference> -->
                    <!-- </wd:Expense_Item_Details_Data> -->
                    <!-- <wd:Itemized_Expense_Report_Lines_Data> -->
                        <!-- <wd:Expense_Report_Line_Start_Date>2024-01-31</wd:Expense_Report_Line_Start_Date> -->
                        <!-- <wd:Expense_Report_Line_Date>2024-01-31</wd:Expense_Report_Line_Date> -->
                        <!-- <wd:Expense_Item_Reference> -->
                            <!-- <wd:ID wd:type="Expense_Item_ID">abcdef</wd:ID> -->
                        <!-- </wd:Expense_Item_Reference> -->
                        <!-- <wd:Quantity>12678967.54</wd:Quantity> -->
                        <!-- <wd:Amount>12678967.54</wd:Amount> -->
                        <!-- <wd:Currency_Reference> -->
                            <!-- <wd:ID wd:type="Currency_ID">abcdef</wd:ID> -->
                        <!-- </wd:Currency_Reference> -->
                        <!-- <wd:Total_Amount>12678967.54</wd:Total_Amount> -->
                        <!-- <wd:Receipt_Included>true</wd:Receipt_Included> -->
                        <!-- <wd:Personal_Expense>true</wd:Personal_Expense> -->
                        <!-- <wd:Billable>true</wd:Billable> -->
                        <!-- <wd:Company_Reference> -->
                            <!-- <wd:ID wd:type="Company_Reference_ID">abcdef</wd:ID> -->
                        <!-- </wd:Company_Reference> -->
                        <!-- <wd:Worktag_Reference> -->
                            <!-- <wd:ID wd:type="Academic_Level_ID" wd:parent_id="abcdef" wd:parent_type="WID">abcdef</wd:ID> -->
                        <!-- </wd:Worktag_Reference> -->
                       <!--  <wd:Memo><xsl:value-of select="wd:UpdateComment"/></wd:Memo>  -->
                        <!-- <wd:Expense_Item_Details_Data> -->
                            <!-- <wd:Origin_Address>abcdef</wd:Origin_Address> -->
                            <!-- <wd:Round_Trip>true</wd:Round_Trip> -->
                            <!-- <wd:Destination_Address>abcdef</wd:Destination_Address> -->
                            <!-- <wd:Estimated_Distance_of_Driving_Route>12678967.54</wd:Estimated_Distance_of_Driving_Route> -->
                            <!-- <wd:Trip_Distance_Including_Diversions>12678967.54</wd:Trip_Distance_Including_Diversions> -->
                            <!-- <wd:One-Way_Daily_Commute_Distance>12678967.54</wd:One-Way_Daily_Commute_Distance> -->
                            <!-- <wd:Distance_to_Expense>12678967.54</wd:Distance_to_Expense> -->
                            <!-- <wd:Account_Number>abcdef</wd:Account_Number> -->
                            <!-- <wd:Business_Topics>abcdef</wd:Business_Topics> -->
                            <!-- <wd:Business_Reason>abcdef</wd:Business_Reason> -->
                            <!-- <wd:Reservation_Number>abcdef</wd:Reservation_Number> -->
                            <!-- <wd:Ticket_Number>abcdef</wd:Ticket_Number> -->
                            <!-- <wd:Merchant>abcdef</wd:Merchant> -->
                            <!-- <wd:Merchant_Tax_ID>abcdef</wd:Merchant_Tax_ID> -->
                            <!-- <wd:Country_Reference> -->
                                <!-- <wd:ID wd:type="ISO_3166-1_Alpha-2_Code">abcdef</wd:ID> -->
                            <!-- </wd:Country_Reference> -->
                            <!-- <wd:Travel_Region_Reference> -->
                                <!-- <wd:ID wd:type="Country_Region_ID">abcdef</wd:ID> -->
                            <!-- </wd:Travel_Region_Reference> -->
                            <!-- <wd:Origination_Location_Reference> -->
                                <!-- <wd:ID wd:type="Airport_ID">abcdef</wd:ID> -->
                            <!-- </wd:Origination_Location_Reference> -->
                            <!-- <wd:Destination_Location_Reference> -->
                                <!-- <wd:ID wd:type="Airport_ID">abcdef</wd:ID> -->
                            <!-- </wd:Destination_Location_Reference> -->
                            <!-- <wd:Hotel_Reference> -->
                                <!-- <wd:ID wd:type="Hotel_ID">abcdef</wd:ID> -->
                            <!-- </wd:Hotel_Reference> -->
                            <!-- <wd:Car_Rental_Agency_Reference> -->
                                <!-- <wd:ID wd:type="Car_Rental_Agency_ID">abcdef</wd:ID> -->
                            <!-- </wd:Car_Rental_Agency_Reference> -->
                            <!-- <wd:Airline_Reference> -->
                                <!-- <wd:ID wd:type="Airline_ID">abcdef</wd:ID> -->
                            <!-- </wd:Airline_Reference> -->
                            <!-- <wd:Vehicle_Plan_Reference> -->
                                <!-- <wd:ID wd:type="Spend_Data_ID">abcdef</wd:ID> -->
                            <!-- </wd:Vehicle_Plan_Reference> -->
                            <!-- <wd:Vehicle_Type_Reference> -->
                                <!-- <wd:ID wd:type="Spend_Data_ID">abcdef</wd:ID> -->
                            <!-- </wd:Vehicle_Type_Reference> -->
                            <!-- <wd:Engine_Capacity_Reference> -->
                                <!-- <wd:ID wd:type="Spend_Data_ID">abcdef</wd:ID> -->
                            <!-- </wd:Engine_Capacity_Reference> -->
                            <!-- <wd:Fuel_Type_Reference> -->
                                <!-- <wd:ID wd:type="Spend_Data_ID">abcdef</wd:ID> -->
                            <!-- </wd:Fuel_Type_Reference> -->
                            <!-- <wd:Invoice_Type_Reference> -->
                                <!-- <wd:ID wd:type="Invoice_Type_ID">abcdef</wd:ID> -->
                            <!-- </wd:Invoice_Type_Reference> -->
                            <!-- <wd:Attendee_Reference_Data> -->
                                <!-- <wd:Worker_Reference> -->
                                    <!-- <wd:ID wd:type="Employee_ID">abcdef</wd:ID> -->
                                <!-- </wd:Worker_Reference> -->
                            <!-- </wd:Attendee_Reference_Data> -->
                            <!-- <wd:Recipient_Reference_Data> -->
                                <!-- <wd:Worker_Reference> -->
                                    <!-- <wd:ID wd:type="Employee_ID">abcdef</wd:ID> -->
                                <!-- </wd:Worker_Reference> -->
                            <!-- </wd:Recipient_Reference_Data> -->
                            <!-- <wd:Eligibility_Reference> -->
                                <!-- <wd:ID wd:type="Eligibility_ID">abcdef</wd:ID> -->
                            <!-- </wd:Eligibility_Reference> -->
                            <!-- <wd:Class_of_Service_Reference> -->
                                <!-- <wd:ID wd:type="Class_of_Service_Value">abcdef</wd:ID> -->
                            <!-- </wd:Class_of_Service_Reference> -->
                            <!-- <wd:Daily_Rate>12678967.54</wd:Daily_Rate> -->
                            <!-- <wd:Reference_Number>abcdef</wd:Reference_Number> -->
                            <!-- <wd:Classes_of_Service_Reference> -->
                                <!-- <wd:ID wd:type="Class_of_Service_Value">abcdef</wd:ID> -->
                            <!-- </wd:Classes_of_Service_Reference> -->
                            <!-- <wd:Document_Number>abcdef</wd:Document_Number> -->
                            <!-- <wd:Merchant_Postal_Code>abcdef</wd:Merchant_Postal_Code> -->
                            <!-- <wd:Merchant_Address>abcdef</wd:Merchant_Address> -->
                            <!-- <wd:Merchant_City>abcdef</wd:Merchant_City> -->
                            <!-- <wd:Merchant_Country_Reference> -->
                                <!-- <wd:ID wd:type="ISO_3166-1_Alpha-2_Code">abcdef</wd:ID> -->
                            <!-- </wd:Merchant_Country_Reference> -->
                            <!-- <wd:Merchant_Region_Reference> -->
                                <!-- <wd:ID wd:type="Country_Region_ID">abcdef</wd:ID> -->
                            <!-- </wd:Merchant_Region_Reference> -->
                        <!-- </wd:Expense_Item_Details_Data> -->
                        <!-- <wd:Reimbursement_Amount>12678967.54</wd:Reimbursement_Amount> -->
                    <!-- </wd:Itemized_Expense_Report_Lines_Data> -->
                    <!-- <wd:Reimbursement_Amount>12678967.54</wd:Reimbursement_Amount> -->
                </wd:Expense_Report_Lines_Replacement_Data>
				</xsl:for-each>
               
            </wd:Expense_Report_Data>
        </wd:Submit_Expense_Report_Request>
    </env:Body>
</env:Envelope>
    </xsl:template>
</xsl:stylesheet>