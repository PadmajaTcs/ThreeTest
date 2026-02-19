<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xdiff="urn:com.workday/esb/xdiff" xmlns:wd="urn:com.workday/bsvc">
	<xsl:output method="xml" indent="yes"/>
	<xsl:param name="receipt.id"/>
	<xsl:param name="purchase.order.id"/>
	<!-- Variables -->
	<xsl:variable name="pContractEndDate"/>
	<xsl:variable name="Prepaid">
		<xsl:choose>
		    <xsl:when test="exists(wd:Report_Entry/wd:Receipt_group/wd:Supplier_Invoice_Line_1_Prepaid_Boolean) = true()">
		        <xsl:value-of select="true()"/>
			</xsl:when>
			<xsl:otherwise>
			    <xsl:value-of select="false()"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Prepaid_Amortization_type">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_1_Prepaid_Amortization_type"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_1_Prepaid_Amortization_type"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Control_Amount_Total">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:choose>
					<xsl:when test="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2 = 'Blank'">
						<xsl:value-of select="'0'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="/wd:Report_Entry/wd:Dist_Ext_Amount"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:choose>
					<xsl:when test="/wd:Report_Entry/wd:Supplier_Invoice_Line_2 = 'Blank'">
						<xsl:value-of select="'0'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="/wd:Report_Entry/wd:Dist_Ext_Amount"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Supplier_Invoice_Line_2">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:choose>
					<xsl:when test="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2 = '2'">
						<xsl:value-of select="'true'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'false'"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:choose>
					<xsl:when test="/wd:Report_Entry/wd:Supplier_Invoice_Line_2 = '2'">
						<xsl:value-of select="'true'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'false'"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Budget_Date_L1">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Budget_Date_Line_1"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Budget_Date_Line_1"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Budget_Date_L2">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Budget_Date_Line_2"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Budget_Date_Line_2"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Invoice_Amount_L1">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_1_Extended_Amount"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_1_Extended_Amount"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Invoice_Amount_L2">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2_Extended_Amount"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Purchase_Order_Line_Distribution_group/wd:Supplier_Invoice_Line_2_Extended_Amount"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Memo_L2">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2_Memo"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_2_Memo"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Supplier_Invoice_Line_2_Revenue_Category_L2">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2_Revenue_Category"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_2_Revenue_Category"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Supplier_Invoice_Line_2_spend_Category_L2">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2_spend_Category"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_2_spend_Category"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Invoice_Amount_L3">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:choose>
					<xsl:when test="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2 = 'Blank'">
						<xsl:value-of select="'0'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_2_Extended_Amount"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:choose>
					<xsl:when test="/wd:Report_Entry/wd:Supplier_Invoice_Line_2 = 'Blank'">
						<xsl:value-of select="'0'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="/wd:Report_Entry/wd:Dist_Ext_Amount"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Purchase_Order_Line_ID">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_1_Purchase_Order_Line_ID_Value"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Purchase_Order_Line_ID_Value"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Number_of_Installments">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_1_Number_of_Installments"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_1_Number_of_Installments"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="0"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="Frequency_Behavior_ID">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_1_Frequency_Behavior_ID"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_1_Frequency_Behavior_ID"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="0"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:variable name="COR2">
		<xsl:choose>
			<xsl:when test="string-length($receipt.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Receipt_Line_for_Receipt_Line_Distribution_group/wd:Supplier_Invoice_Line_2_Worktags[wd:ID/@wd:type='Custom_Organization_Reference_ID']"/>
			</xsl:when>
			<xsl:when test="string-length($purchase.order.id) &gt; 0">
				<xsl:value-of select="/wd:Report_Entry/wd:Supplier_Invoice_Line_2_Worktags[wd:ID/@wd:type='Custom_Organization_Reference_ID']"/>
			</xsl:when>
		</xsl:choose>
	</xsl:variable>
    
    <!-- ## Start of the Request ## -->
	<xsl:template match="/">
		<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
			<env:Body>
				<wd:Submit_Supplier_Invoice_Request xmlns:wd="urn:com.workday/bsvc" wd:Add_Only="true" wd:version="v41.0">
					<wd:Business_Process_Parameters>
						<wd:Auto_Complete>true</wd:Auto_Complete>
					</wd:Business_Process_Parameters>
					<wd:Supplier_Invoice_Data>
					    <wd:Submit>
					        <xsl:choose>
					            <xsl:when test="exists(wd:Report_Entry/wd:Submit) = true()">
					                <xsl:choose>
					                    <xsl:when test="wd:Report_Entry/wd:Submit = 'Y'">
					                        <xsl:value-of select="'true'"/>
					                    </xsl:when>
					                    <xsl:otherwise>
					                        <xsl:value-of select="'false'"/>
					                    </xsl:otherwise>
					                </xsl:choose>
					            </xsl:when>
					            <xsl:otherwise>
					                <xsl:value-of select="'false'"/>
					            </xsl:otherwise>
					        </xsl:choose>
					    </wd:Submit>
						<wd:Locked_in_Workday>false</wd:Locked_in_Workday>
						<!-- <wd:Invoice_Number>
							<xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_s_Header_Invoice_Number"/>
						</wd:Invoice_Number> -->
						<wd:Company_Reference>
							<wd:ID wd:type="Company_Reference_ID">
							    <xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_Header_Company/wd:ID[@wd:type = 'Company_Reference_ID']"/>
							</wd:ID>
						</wd:Company_Reference>
						<wd:Payment_Practices>false</wd:Payment_Practices>
						<wd:Currency_Reference>
							<wd:ID wd:type="Currency_ID">
									    <xsl:value-of select="wd:Report_Entry/wd:Currency"/>
							</wd:ID>
						</wd:Currency_Reference>
						<wd:Supplier_Reference>
							<wd:ID wd:type="Supplier_ID">
									    <xsl:value-of select="wd:Report_Entry/wd:Supplier"/>
							</wd:ID>
						</wd:Supplier_Reference>
						<wd:Invoice_Date>
							<xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_Header_Date"/>
						</wd:Invoice_Date>
						<wd:On_Hold>false</wd:On_Hold>
						
						<wd:Supplier_Document_Received>false</wd:Supplier_Document_Received>
						<wd:External_PO_Number>
							<xsl:value-of select="'Automatic Creation'"/>
						</wd:External_PO_Number>
						<wd:Memo>
									<xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_Header_Memo"/>
						</wd:Memo>
						<wd:Suppliers_Invoice_Number>
							<xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_s_Header_Invoice_Number"/>
						</wd:Suppliers_Invoice_Number>
						<wd:Payment_Terms_Reference>
							<wd:ID wd:type="Payment_Terms_ID">
									    <xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_Payment_Terms"/>
							</wd:ID>
						</wd:Payment_Terms_Reference>
						<!--<wd:Payment_Type_Reference>
							<wd:ID wd:type="Payment_Type_ID">
								<xsl:choose>
									<xsl:when test="string-length($receipt.id) &gt; 0">
									    <xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_Payment_Type"/>
									</xsl:when>
									<xsl:when test="string-length($purchase.order.id) &gt; 0">
										<xsl:value-of select="wd:Report_Entry/wd:Supplier_Invoice_Payment_Type/wd:ID[@wd:type='Payment_Type_ID']"/>
									</xsl:when>
								</xsl:choose>
							</wd:ID>
						</wd:Payment_Type_Reference>-->
					   <!--   <wd:Prepaid>
					        <xsl:choose>
					            <xsl:when test="$Prepaid = true()">
					                <xsl:value-of select="'true'"/>
					            </xsl:when>
					            <xsl:otherwise>
					                <xsl:value-of select="'false'"/>
					            </xsl:otherwise>
					        </xsl:choose>
					    </wd:Prepaid> -->
					    <xsl:choose>
					        <xsl:when test="$Prepaid = true()">
					            <wd:Prepayment_Release_Type_Reference>
					                <wd:ID wd:type="Prepayment_Release_Type_ID">
					                    <xsl:value-of select="wd:Report_Entry/wd:Receipt_group[wd:Supplier_Invoice_Line_1_Prepaid_Boolean = 'Y']/wd:Supplier_Invoice_Line_1_Prepaid_Amortization_type"/>
					                </wd:ID>
					            </wd:Prepayment_Release_Type_Reference>
					        </xsl:when>
					        <xsl:otherwise/>
					    </xsl:choose>
					    
					    <xsl:for-each select="wd:Report_Entry/wd:Receipt_group">
					        <wd:Invoice_Line_Replacement_Data>
					                <wd:Purchase_Order_Line_Reference>
					                    <wd:ID wd:type="Purchase_Order_Line_ID">
					                        <xsl:value-of select="wd:Supplier_Invoice_Line_1_Purchase_Order_Line_ID_Value"/>
					                    </wd:ID>
					                </wd:Purchase_Order_Line_Reference>
					            
					            <wd:Spend_Category_Reference>
					                <wd:ID wd:type="Spend_Category_ID">
					                    <xsl:value-of select="wd:Supplier_Invoice_Line_1_Spend_Category"/>
					                </wd:ID>
					            </wd:Spend_Category_Reference>
					            <wd:Prepaid>
					                <xsl:choose>
					                    <xsl:when test="exists(wd:Supplier_Invoice_Line_1_Prepaid_Boolean) = true()">
					                        <xsl:value-of select="'true'"/>
					                    </xsl:when>
					                    <xsl:otherwise>
					                        <xsl:value-of select="'false'"/>
					                    </xsl:otherwise>
					                </xsl:choose>
					            </wd:Prepaid>
					            
					            <wd:Extended_Amount>
					                <xsl:value-of select="wd:Supplier_Invoice_Line_1_Extended_Amount"/>
					            </wd:Extended_Amount>
					            <wd:Memo>
					                <xsl:value-of select="wd:Supplier_Invoice_Line_1_Memo/wd:ID[@wd:type='Receipt_Number']"/>
					            </wd:Memo>
					            <wd:Budget_Date>
					                <xsl:value-of select="wd:Budget_Date_Line_1"/>
					            </wd:Budget_Date>
					            
					            <xsl:for-each select="wd:Supplier_Invoice_Line_1_Worktags">
					                <wd:Worktags_Reference>
					                    <wd:ID wd:type="WID">
					                        <xsl:value-of select="wd:ID[@wd:type='WID']/text()"/>
					                    </wd:ID>
					                </wd:Worktags_Reference>
					            </xsl:for-each>
					            
					            <wd:Billable>false</wd:Billable>
					        </wd:Invoice_Line_Replacement_Data>
					    </xsl:for-each>
					     <!--  <xsl:if test="$Prepaid = true()">
					           
					            <wd:Supplier_Invoice_Prepaid_Amortization_Schedule>
					                <wd:Prepaid_Spend_Amortization_Schedule_ID>
					                    <xsl:value-of select="wd:Report_Entry/wd:Receipt_group[wd:Supplier_Invoice_Line_1_Prepaid_Boolean = 'Y']/wd:Supplier_Invoice_Line_1_Prepaid_Amortization_type"/>
					                </wd:Prepaid_Spend_Amortization_Schedule_ID>
					                <wd:Frequency_Reference>
					                    <wd:ID wd:type="Frequency_Behavior_ID">
					                        <xsl:value-of select="wd:Report_Entry/wd:Receipt_group[wd:Supplier_Invoice_Line_1_Prepaid_Boolean = 'Y']/wd:Frequency_Reference"/>
					                    </wd:ID>
					                </wd:Frequency_Reference>
					                <wd:Number_of_Installments>
					                    <xsl:value-of select="wd:Report_Entry/wd:Receipt_group[wd:Supplier_Invoice_Line_1_Prepaid_Boolean = 'Y']/wd:Number_of_Installments"/>
					                </wd:Number_of_Installments>
					                <wd:Use_Invoice_Date>true</wd:Use_Invoice_Date>
					                
					            </wd:Supplier_Invoice_Prepaid_Amortization_Schedule>
					        </xsl:if>-->
					    
					
					
					   
					</wd:Supplier_Invoice_Data>
				</wd:Submit_Supplier_Invoice_Request>
			</env:Body>
		</env:Envelope>
	</xsl:template>
</xsl:stylesheet>