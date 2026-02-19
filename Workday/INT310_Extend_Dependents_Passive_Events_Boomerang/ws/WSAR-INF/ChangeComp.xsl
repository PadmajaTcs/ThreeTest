<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
xmlns:xs="http://www.w3.org/2001/XMLSchema" 
xmlns:wd="urn:com.workday/bsvc" 
xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
exclude-result-prefixes="xs" version="3.0">
	<xsl:output indent="yes"/>
	<!--<xsl:variable name="vExistingInputsData" select="/AggData/Worker_Payroll/copy-of()"/>-->
	<xsl:param name="ExcludeDep"/>
	<xsl:param name="DependentID"/>
	<xsl:param name="EmpID"/>
	<xsl:param name="CountExDep"/>
	<xsl:param name="CountDep"/>
	<xsl:param name="DepNumber"/>
	<xsl:param name="CountOver28"/>
	<xsl:param name="CountWaiveAllowance"/>
	<xsl:param name="SHIID"/>
	<xsl:param name="BED"/>
	<xsl:param name="SHICovType"/>
	<xsl:param name="relationship"/>
	<xsl:param name="disabled.flag"/>
	<xsl:param name="dependent.id"/>
	<xsl:param name="WaiveBenefits"/>
	<xsl:param name="WaiveComp"/>
	<xsl:param name="WA"/>
	<xsl:param name="DN"/>
	<xsl:template match="/">

		<xsl:variable name="buildEndDate" select="substring(wd:DEP/wd:buildEndDate,0,11)"/>
		<xsl:variable name="buildEventDate" select="substring(wd:DEP/wd:buildEventDate,0,11)"/>
		
		<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">
			<env:Body>
				<wd:Request_Compensation_Change_Request xmlns:wd="urn:com.workday/bsvc">
					<wd:Business_Process_Parameters>
						<wd:Auto_Complete>true</wd:Auto_Complete>
						<wd:Run_Now>true</wd:Run_Now>
						<wd:Discard_On_Exit_Validation_Error>true</wd:Discard_On_Exit_Validation_Error>
					</wd:Business_Process_Parameters>
					<wd:Request_Compensation_Change_Data>
						<wd:Employee_Reference>
							<wd:ID wd:type="Employee_ID">
								<xsl:value-of select="$EmpID"/>
							</wd:ID>
						</wd:Employee_Reference>
						<!-- <xsl:variable name="endDate" select="$buildEndDate"/> -->
						<wd:Compensation_Change_Date>
							<xsl:value-of select="$buildEndDate"/>
						</wd:Compensation_Change_Date>
					<!-- 	<wd:Employee_Visibility_Date>
							<xsl:value-of select="$buildEndDate"/>
						</wd:Employee_Visibility_Date>  -->
						<wd:Compensation_Change_Data>
							<wd:Reason_Reference>
								<wd:ID wd:type="General_Event_Subcategory_ID">Add/Remove_Dependent_Entitlement</wd:ID>
							</wd:Reason_Reference>
						<!--  	<xsl:if test="exists(wd:DEP/wd:SHIplanID/wd:ID[@wd:type='Compensation_Plan_ID'])">
								<wd:Remove_Plan_Data>
									<wd:Compensation_Plan_Reference>
										<wd:ID wd:type="Compensation_Plan_ID">
											<xsl:value-of select="wd:DEP/wd:SHIplanID/wd:ID[@wd:type='Compensation_Plan_ID']"/>
										</wd:ID>
									</wd:Compensation_Plan_Reference>
								</wd:Remove_Plan_Data>
							</xsl:if> -->
							
									
						
					<!--	<xsl:for-each select="wd:CPAG">
								<wd:Calculated_Plan_Sub_Data>
									<wd:Calculated_Plan_Reference>
										<wd:ID wd:type="Compensation_Plan_ID">
										<xsl:value-of select="wd:CPID"/>
										</wd:ID>
									</wd:Calculated_Plan_Reference>

									<wd:Actual_End_Date>
										<xsl:value-of select="$buildEndDate"/>
									</wd:Actual_End_Date>
								</wd:Calculated_Plan_Sub_Data>
						</xsl:for-each> -->
					<!--	 <wd:SHIplanID wd:Descriptor="SHI Contribution Child 01">
												<wd:ID wd:type="WID">d973fb6576581001adddc066bec50000</wd:ID>
												<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_01</wd:ID>
						</wd:SHIplanID> -->
			<xsl:if test="$WaiveComp = '1'">	
			<wd:Calculated_Plan_Data wd:Replace="false">		
								<xsl:if test="$DN = 1 and exists(wd:DEP[wd:CPID='Child_Allowance_01_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_01_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								<xsl:if test="$DN = 1 and exists(wd:DEP[wd:CPID='Child_Allowance_01_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_01_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 2 and exists(wd:DEP[wd:CPID='Child_Allowance_02_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_02_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								<xsl:if test="$DN = 2 and exists(wd:DEP[wd:CPID='Child_Allowance_02_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_02_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 3 and exists(wd:DEP[wd:CPID='Child_Allowance_03_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_03_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								<xsl:if test="$DN = 3 and exists(wd:DEP[wd:CPID='Child_Allowance_03_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_03_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 4 and exists(wd:DEP[wd:CPID='Child_Allowance_04_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_04_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								
								<xsl:if test="$DN = 4 and exists(wd:DEP[wd:CPID = 'Child_Allowance_04_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_05_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 5 and exists(wd:DEP[wd:CPID='Child_Allowance_05_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_05_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								
								<xsl:if test="$DN = 5 and exists(wd:DEP[wd:CPID='Child_Allowance_05_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_05_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 6 and exists(wd:DEP[wd:CPID = 'Child_Allowance_06_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_06_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								
								<xsl:if test="$DN = 6 and exists(wd:DEP[wd:CPID = 'Child_Allowance_06_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_06_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 7 and exists(wd:DEP[wd:CPID = 'Child_Allowance_07_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_07_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								<xsl:if test="$DN = 7 and exists(wd:DEP[wd:CPID = 'Child_Allowance_07_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_07_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
						<xsl:if test="$DN = 8 and exists(wd:DEP[wd:CPID = 'Child_Allowance_08_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_08_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
				
								<xsl:if test="$DN = 8 and exists(wd:DEP[wd:CPID = 'Child_Allowance_08_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_08_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 9 and exists(wd:DEP[wd:CPID = 'Child_Allowance_09_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_09_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								
								
								<xsl:if test="$DN = 9 and exists(wd:DEP[wd:CPID = 'Child_Allowance_09_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_09_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DN = 10 and exists(wd:DEP[wd:CPID = 'Child_Allowance_10_Local'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_07_Local</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								<xsl:if test="$DN = 10 and exists(wd:DEP[wd:CPID = 'Child_Allowance_10_International'])">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Child_Allowance_10_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
								</xsl:if>
								
								<xsl:if test="wd:ID[@wd:type='Compensation_Plan_ID']='Single_Parent_Allowance_International'">
									<wd:Calculated_Plan_Sub_Data>
										<wd:Calculated_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">Single_Parent_Allowance_International</wd:ID>
										</wd:Calculated_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Calculated_Plan_Sub_Data>
									
								</xsl:if>  
								</wd:Calculated_Plan_Data>
</xsl:if>

<xsl:if test="$WaiveBenefits = '1'">
								<wd:Bonus_Plan_Data>
<xsl:if test="$DepNumber = '01' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_01'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_01</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '02' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_02'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_02</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '03' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_03'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_03</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '04' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_04'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_04</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '05' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_05'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_05</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '06' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_06'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_06</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '07' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_07'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_07</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '08' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_08'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_08</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '09' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_09'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_09</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
								<xsl:if test="$DepNumber = '10' and exists(wd:DEP[wd:CPID='SHI_Contribution_Child_10'])">
									<wd:Bonus_Plan_Sub_Data>
										<wd:Bonus_Plan_Reference>
											<wd:ID wd:type="Compensation_Plan_ID">SHI_Contribution_Child_10</wd:ID>
										</wd:Bonus_Plan_Reference>
										<wd:Actual_End_Date>
											<xsl:value-of select="$buildEndDate"/>
										</wd:Actual_End_Date>
									</wd:Bonus_Plan_Sub_Data>
								</xsl:if>
                    </wd:Bonus_Plan_Data>
                    </xsl:if>
						</wd:Compensation_Change_Data>
					</wd:Request_Compensation_Change_Data>
				</wd:Request_Compensation_Change_Request>
			</env:Body>
		</env:Envelope>
	</xsl:template>
</xsl:stylesheet>
