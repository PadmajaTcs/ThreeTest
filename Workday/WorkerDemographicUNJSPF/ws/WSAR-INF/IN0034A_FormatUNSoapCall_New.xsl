	<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
	    xmlns:ws="urn:com.workday/workersync" xmlns:etv="urn:com.workday/etv"
	    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
	    xmlns:tv="java:com.workday.esb.intsys.TypedValue"
	    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc"
	    xmlns:hr="http://datacollection.unjspf.org/hr-common-orcl-1.0"
	    exclude-result-prefixes="xs xd ws etv wd tv is" version="2.0">
	    <xd:doc scope="stylesheet">
	        <xd:desc>
	            <xd:p>
	                <xd:b>Created on:</xd:b> May 8th, 2014 </xd:p>
	            <xd:p>
	                <xd:b>Author:</xd:b> Shaun Saikali </xd:p>
	        </xd:desc>
	    </xd:doc>
	    <xsl:output omit-xml-declaration="no" indent="yes" method="xml"/>
	
	    <xsl:param name="currentEntryDateTime"/>
	    <xsl:param name="priorEntryDateTime"/>
	    <xsl:param name="currentEffectiveDateTime"/>
	    <xsl:param name="priorEffectiveDateTime"/>
	    <xsl:param name="fullfile"/>
	
	    <xsl:variable name="Dependents" select="document('mctx:vars/RelatedPersons')"/>
	
	    <xsl:function name="ws:DeleteBool">
	        <xsl:param name="inString"/>
	        <xsl:choose>
	            <xsl:when test="$inString = 'REMOVE'">
	                <xsl:value-of select="'true'"/>
	            </xsl:when>
	            <xsl:otherwise>
	                <xsl:value-of select="'false'"/>
	            </xsl:otherwise>
	        </xsl:choose>
	    </xsl:function>
	
	    <xsl:function name="ws:translatePhoneType">
	        <xsl:param name="inString"/>
	        <xsl:choose>
	            <xsl:when test="$inString = 'HOME'">
	                <xsl:value-of select="'Home'"/>
	            </xsl:when>
	            <xsl:when test="$inString = 'WORK'">
	                <xsl:value-of select="'Office'"/>
	            </xsl:when>
	            <xsl:otherwise>
	                <xsl:value-of select="'Home'"/>
	            </xsl:otherwise>
	        </xsl:choose>
	    </xsl:function>
	
	    <xsl:function name="ws:translateEmailType">
	        <xsl:param name="inString"/>
	        <xsl:choose>
	            <xsl:when test="$inString = 'HOME'">
	                <xsl:value-of select="'Private'"/>
	            </xsl:when>
	            <xsl:when test="$inString = 'WORK'">
	                <xsl:value-of select="'Work'"/>
	            </xsl:when>
	            <xsl:otherwise>
	                <xsl:value-of select="'Private'"/>
	            </xsl:otherwise>
	        </xsl:choose>
	    </xsl:function>
	
	    <xsl:function name="ws:translateAddressType">
	        <xsl:param name="inString"/>
	        <xsl:choose>
	            <xsl:when test="$inString = 'HOME'">
	                <xsl:value-of select="'Home'"/>
	            </xsl:when>
	            <xsl:when test="$inString = 'WORK'">
	                <xsl:value-of select="'Work'"/>
	            </xsl:when>
	            <xsl:otherwise>
	                <xsl:value-of select="'Home'"/>
	            </xsl:otherwise>
	        </xsl:choose>
	    </xsl:function>
	
	    <xsl:function name="ws:convertMarStat">
	        <xsl:param name="inString"/>
	        <xsl:variable name="marStatus" select="substring-before($inString,'_')"/>
	        <xsl:choose>
	            <xsl:when test="$marStatus = 'Married'">
	                <xsl:value-of select="$marStatus"/>
	            </xsl:when>
	            <xsl:when test="$marStatus = 'Single'">
	                <xsl:value-of select="$marStatus"/>
	            </xsl:when>
	            <xsl:when test="$marStatus = 'Divorced'">
	                <xsl:value-of select="$marStatus"/>
	            </xsl:when>
	            <xsl:otherwise>
	                <xsl:value-of select="'Non-Traditional Union'"/>
	            </xsl:otherwise>
	        </xsl:choose>
	    </xsl:function>
	
	    <xsl:variable name="OpenTag" select="'hr:insertNewStaffMember'"/>
	    <xsl:variable name="FirstName" select="'FirstName'"/>
	    <xsl:variable name="LastName" select="'LastName'"/>
	    <xsl:variable name="orgStaffID" select="'orgStaffID'"/>
	    <xsl:variable name="birthDate" select="'birthDate'"/>
	    <xsl:variable name="pensionNumber" select="'pensionNumber'"/>
	    <!-- add UNJSPF UID - peter 12/2/2022 -->
	    <xsl:variable name="unjspfUid" select="'unjspfUid'"/>
	
	    <xsl:template match="ws:Worker">
	
	        <xsl:variable name="currentEntryDateTime" select="substring($currentEntryDateTime, 1, 19)"/>
	
	        <xsl:variable name="orgStaffID">
	            <xsl:choose>
	                <xsl:when
	                    test="ws:Additional_Information/ws:orgStaffId/@ws:PriorValue and ws:Status/ws:Staffing_Event != 'HIR'">
	                    <xsl:value-of select="ws:Additional_Information/ws:orgStaffId/@ws:PriorValue"/>
	                </xsl:when>
	                <xsl:otherwise>
	                    <xsl:value-of select="ws:Additional_Information/ws:orgStaffId"/>
	                </xsl:otherwise>
	            </xsl:choose>
	        </xsl:variable>
	        <xsl:variable name="pensionNumber">
	            <xsl:choose>
	                <xsl:when test="ws:Additional_Information/ws:pensionNumber != ''">
	                    <xsl:value-of select="ws:Additional_Information/ws:pensionNumber"/>
	                </xsl:when>
	                <xsl:otherwise>
	                    <xsl:value-of select="ws:Additional_Information/ws:pensionNumber/@ws:PriorValue"
	                    />
	                </xsl:otherwise>
	            </xsl:choose>
	        </xsl:variable>
	          <!-- add UNJSPF UID - peter 12/2/2022 -->
	          <xsl:variable name="unjspfUid">
	            <xsl:choose>
	                <xsl:when test="ws:Additional_Information/ws:unjspfUniqueID != ''">
	                    <xsl:value-of select="ws:Additional_Information/ws:unjspfUniqueID"/>
	                </xsl:when>
	                <xsl:otherwise>
	                    <xsl:value-of select="ws:Additional_Information/ws:unjspfUniqueID/@ws:PriorValue"
	                    />
	                </xsl:otherwise>
	            </xsl:choose>
	        </xsl:variable>
	        <xsl:variable name="birthDate">
	            <xsl:choose>
	                <xsl:when
	                    test="ws:Personal/ws:Birth_Date/@ws:PriorValue  and ws:Status/ws:Staffing_Event != 'HIR'">
	                    <xsl:value-of select="ws:Personal/ws:Birth_Date/@ws:PriorValue"/>
	                </xsl:when>
	                <xsl:otherwise>
	                    <xsl:value-of select="ws:Personal/ws:Birth_Date"/>
	                </xsl:otherwise>
	            </xsl:choose>
	        </xsl:variable>
	        <xsl:variable name="FirstName">
	            <xsl:choose>
	                <xsl:when
	                    test="ws:Personal/ws:Name_Data/ws:First_Name/@ws:PriorValue  and ws:Status/ws:Staffing_Event != 'HIR'">
	                    <xsl:value-of select="ws:Personal/ws:Name_Data/ws:First_Name/@ws:PriorValue"/>
	                </xsl:when>
	                <xsl:otherwise>
	                    <xsl:value-of select="ws:Personal/ws:Name_Data/ws:First_Name"/>
	                </xsl:otherwise>
	            </xsl:choose>
	        </xsl:variable>
	        <xsl:variable name="LastName">
	            <xsl:choose>
	                <xsl:when
	                    test="ws:Personal/ws:Name_Data/ws:Last_Name/@ws:PriorValue  and ws:Status/ws:Staffing_Event != 'HIR'">
	                    <xsl:value-of select="ws:Personal/ws:Name_Data/ws:Last_Name/@ws:PriorValue"/>
	                </xsl:when>
	                <xsl:otherwise>
	                    <xsl:value-of select="ws:Personal/ws:Name_Data/ws:Last_Name"/>
	                </xsl:otherwise>
	            </xsl:choose>
	        </xsl:variable>
	
	        <xsl:choose>
	        
	        	<!-- Update Record -->
	            <xsl:when test="((not(ws:Status/ws:Staffing_Event = 'HIR') and $pensionNumber != '') or ($pensionNumber != '' and ws:Status/ws:Employee_Status/@ws:PriorValue  = 'Terminated')) and $fullfile = 'false'">
	                
	                <hr:updateExistingStaffMember>
	                    <!-- Header -->
	                    <hr:staffMemberHeader>
	                        <hr:orgStaffId>
	                            <xsl:value-of select="$orgStaffID"/>
	                        </hr:orgStaffId>
	                        <hr:pensionNumber>
	                            <xsl:value-of select="$pensionNumber"/>
	                        </hr:pensionNumber>
	                        <!-- add UNJSPF UID - peter 12/2/2022 -->
	                        <xsl:if test="$unjspfUid != ''">
	                            <hr:unjspfUniqueID>
	                                <xsl:value-of select="$unjspfUid"/>
	                            </hr:unjspfUniqueID>
	                        </xsl:if>
	                        <hr:firstName>
	                            <xsl:value-of select="$FirstName"/>
	                        </hr:firstName>
	                        <hr:lastName>
	                            <xsl:value-of select="$LastName"/>
	                        </hr:lastName>
	                        <hr:birthDate>
	                            <xsl:value-of select="$birthDate"/>
	                        </hr:birthDate>
	                        <!-- EntryToFundDate -->
	                        <xsl:choose>
	                        	<xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type/@ws:PriorValue = 'Secondment Leave']/ws:Operation = 'REMOVE'">
	                                <hr:entryToFundDate>
	                                    <xsl:value-of select="ws:Status/ws:Active_Status_Date" />
	                                </hr:entryToFundDate>
	                            </xsl:when>
	                            <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:On_Leave/@ws:PriorValue = 'true'">
	                                <hr:entryToFundDate>
	                                    <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:Leave_End_Date" />
	                                </hr:entryToFundDate>
	                            </xsl:when>
	                            <xsl:when test="ws:Additional_Information/ws:entryToFundDate = ''">
	                                <hr:entryToFundDate>
	                                    <xsl:value-of select="ws:Additional_Information/ws:entryToFundDate/@ws:PriorValue" />
	                                </hr:entryToFundDate>
	                            </xsl:when>
	                            <xsl:otherwise>
	                                <hr:entryToFundDate>
	                                    <xsl:value-of select="ws:Additional_Information/ws:entryToFundDate"/>
	                                </hr:entryToFundDate>
	                            </xsl:otherwise>
	                        </xsl:choose>
	                    </hr:staffMemberHeader>
	                    <!-- Personal Information -->
	                    <xsl:if test="ws:Personal/ws:Name_Data/ws:First_Name/@ws:PriorValue or ws:Personal/ws:Name_Data/ws:Last_Name/@ws:PriorValue or ws:Personal/ws:Name_Data/ws:Middle_Name/@ws:PriorValue or ws:Personal/ws:Birth_Date/@ws:PriorValue or ws:Personal/ws:Nationality/@ws:PriorValue or ws:Personal/ws:Country_of_Birth/@ws:PriorValue or ws:Personal/ws:Gender/@ws:PriorValue or ws:Personal/ws:Marital_Status/@ws:PriorValue ">
	                        <hr:staffMember lastUpdated="{$currentEntryDateTime}">
	                            <hr:firstName>
	                                <xsl:value-of select="ws:Personal/ws:Name_Data/ws:First_Name"/>
	                            </hr:firstName>
	                            <hr:middleName>
	                                <xsl:value-of select="ws:Personal/ws:Name_Data/ws:Middle_Name"/>
	                            </hr:middleName>
	                            <hr:lastName>
	                                <xsl:value-of select="ws:Personal/ws:Name_Data/ws:Last_Name"/>
	                            </hr:lastName>
	                            <hr:birthDate>
	                                <xsl:value-of select="ws:Personal/ws:Birth_Date"/>
	                            </hr:birthDate>
	                            <hr:nationality>
	                                <xsl:value-of select="ws:Personal/ws:Nationality"/>
	                            </hr:nationality>
	                            <xsl:if test="ws:Personal/ws:Country_of_Birth">
	                            	<hr:countryOfBirth>
		                                <xsl:value-of select="ws:Personal/ws:Country_of_Birth"/>
		                            </hr:countryOfBirth>
	                            </xsl:if>	                            
	                            <hr:gender>
	                                <xsl:value-of select="ws:Personal/ws:Gender"/>
	                            </hr:gender>
	                            <hr:maritalStatus>
	                                <xsl:sequence select="ws:convertMarStat(ws:Personal/ws:Marital_Status)"/>
	                            </hr:maritalStatus>
	                        </hr:staffMember>
	                    </xsl:if>
	                    <!-- Language -->
	                    <xsl:if test="ws:Additional_Information/ws:number/@ws:PriorValue">
	                        <hr:languageAllowance lastUpdated="{$currentEntryDateTime}">
	                            <hr:effectiveDate>
	                                <xsl:value-of select="ws:Compensation/ws:Effective_Date"/>
	                            </hr:effectiveDate>
	                            <hr:number>
	                                <xsl:value-of select="ws:Additional_Information/ws:number"/>
	                            </hr:number>
	                        </hr:languageAllowance>
	                    </xsl:if>
	                    <!-- FTE -->
	                	<xsl:variable name="FTEChanged">
		                	<xsl:choose>
		                		<xsl:when test="((ws:Additional_Information/ws:ChangeJobEntryDate &lt;= $currentEntryDateTime)
		                			and 
		                			(ws:Additional_Information/ws:ChangeJobEntryDate &gt;= $priorEntryDateTime))
		                			or 
		                			((ws:Additional_Information/ws:ChangeJobEffDate &lt;= $currentEffectiveDateTime)
		                			and 
		                			(ws:Additional_Information/ws:ChangeJobEffDate &gt;= $priorEffectiveDateTime))">
		                			<xsl:value-of select="'true'" />               			
		                		</xsl:when>
		                		<xsl:otherwise>
		                			<xsl:value-of select="'false'" />
		                		</xsl:otherwise>
		                	</xsl:choose>
	                	</xsl:variable>      
	                		                                        
	                    <xsl:if test="ws:Position[1]/ws:Full_Time_Equivalent_Percentage/@ws:PriorValue or (ws:Additional_Information/ws:ChangeJobEffDate/@ws:PriorValue and $FTEChanged = 'true')">
	                        <xsl:choose>
	                            <xsl:when test="ws:Additional_Information/ws:ChangeJobEffDate/@ws:PriorValue != '' and $FTEChanged = 'true'">
	                                <hr:parttime lastUpdated="{$currentEntryDateTime}" delete="false">
	                                    <hr:effectiveDate>
	                                        <xsl:value-of select="ws:Additional_Information/ws:ChangeJobEffDate"/>
	                                    </hr:effectiveDate>
	                                    <hr:parttimePercentage>
	                                        <xsl:value-of select="ws:Position[1]/ws:Full_Time_Equivalent_Percentage div 100" />
	                                    </hr:parttimePercentage>
	                                </hr:parttime>
	                                <hr:parttime lastUpdated="{$currentEntryDateTime}" delete="true">
	                                    <hr:effectiveDate>
	                                        <xsl:value-of select="ws:Additional_Information/ws:ChangeJobEffDate/@ws:PriorValue"/>
	                                    </hr:effectiveDate>
	                                    <xsl:choose>
	                                    	<xsl:when test="ws:Position[1]/ws:Full_Time_Equivalent_Percentage/@ws:PriorValue != ''">
	                                    		<hr:parttimePercentage>
			                                        <xsl:value-of select="ws:Position[1]/ws:Full_Time_Equivalent_Percentage/@ws:PriorValue div 100" />
			                                    </hr:parttimePercentage>
	                                    	</xsl:when>
	                                    	<xsl:otherwise>
	                                    		<hr:parttimePercentage>
			                                        <xsl:value-of select="ws:Position[1]/ws:Full_Time_Equivalent_Percentage div 100" />
			                                    </hr:parttimePercentage>
	                                    	</xsl:otherwise>
	                                    </xsl:choose>
	                                </hr:parttime>
	                            </xsl:when>
	                            <xsl:when test="ws:Position[1]/ws:Full_Time_Equivalent_Percentage/@ws:PriorValue and ws:Additional_Information/ws:ChangeJobEffDate">
	                                <hr:parttime lastUpdated="{$currentEntryDateTime}" delete="false">
	                                    <hr:effectiveDate>
	                                        <xsl:value-of select="ws:Additional_Information/ws:ChangeJobEffDate"/>
	                                    </hr:effectiveDate>
	                                    <hr:parttimePercentage>
	                                        <xsl:value-of select="ws:Position[1]/ws:Full_Time_Equivalent_Percentage div 100" />
	                                    </hr:parttimePercentage>
	                                </hr:parttime>
	                            </xsl:when>
	                        </xsl:choose>
	                    </xsl:if>
	                    <!-- Duty Station -->
	                    <xsl:choose>
	                        <xsl:when test="ws:Additional_Information/ws:dutyStationEffectiveDate/@ws:PriorValue">
	                            <hr:dutyStation lastUpdated="{$currentEntryDateTime}" delete="true">
	                            <xsl:choose>
	                            <xsl:when test="ws:Additional_Information/ws:dutyStationEffectiveDate/@ws:PriorValue != ''">
	                                    <hr:effectiveDate><xsl:value-of select="substring(ws:Additional_Information/ws:dutyStationEffectiveDate/@ws:PriorValue,1,10)" /></hr:effectiveDate>
	            				</xsl:when>
	                              <xsl:otherwise>              
	                             	<hr:effectiveDate><xsl:value-of select="substring(ws:Additional_Information/ws:TerminationDate,1,10)" /></hr:effectiveDate>               
	                             </xsl:otherwise>
	                                
	                                </xsl:choose>
	                                
	                                <xsl:choose>
	                                    <xsl:when test="ws:Additional_Information/ws:dutyStationCode/@ws:PriorValue != ''">
	                                        <hr:dutyStationCode><xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCode/@ws:PriorValue)"/></hr:dutyStationCode>
	                                    </xsl:when>
	                                    <xsl:when test="ws:Additional_Information/ws:dutyStationTERM != ''">
	                                        <hr:dutyStationCode><xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationTERM)"/></hr:dutyStationCode>
	                                    </xsl:when>	
	                                    <xsl:otherwise>
	                                        <hr:dutyStationCode><xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCode)"/></hr:dutyStationCode>
	                                    </xsl:otherwise>
	                                </xsl:choose>
	                                <xsl:choose>
	                                    <xsl:when test="ws:Additional_Information/ws:dutyStationCountry/@ws:PriorValue != ''">
	                                        <hr:dutyStationCountry><xsl:value-of select="ws:Additional_Information/ws:dutyStationCountry/@ws:PriorValue"/></hr:dutyStationCountry>
	                                    </xsl:when>
	                                    <xsl:when test="ws:Additional_Information/ws:dutyStationCountryTERM != ''">
	                                        <hr:dutyStationCountry><xsl:value-of select="ws:Additional_Information/ws:dutyStationCountryTERM"/></hr:dutyStationCountry>
	                                    </xsl:when>	                                    
	                                    <xsl:otherwise>
	                                        <hr:dutyStationCountry><xsl:value-of select="ws:Additional_Information/ws:dutyStationCountry"/></hr:dutyStationCountry>
	                                    </xsl:otherwise>
	                                </xsl:choose>
	                            </hr:dutyStation>
	                            <hr:dutyStation lastUpdated="{$currentEntryDateTime}" delete="false">
	                                <hr:effectiveDate>
	                                	<xsl:value-of select="substring(ws:Additional_Information/ws:dutyStationEffectiveDate,1,10)" />
	                                </hr:effectiveDate>
	                                <xsl:choose>
											<xsl:when test="ws:Additional_Information/ws:dutyStationCode != ''">
	                                        	<hr:dutyStationCode><xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCode)"/></hr:dutyStationCode>
	                                    	</xsl:when>	
	                                    	<xsl:otherwise>
	                                      	  <hr:dutyStationCode><xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCodeTERM)"/></hr:dutyStationCode>
	                                    	</xsl:otherwise>
											<!-- <xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCode)"/> -->
										</xsl:choose>
	                                	<xsl:choose>	
					   						<xsl:when test="ws:Additional_Information/ws:dutyStationCountry != ''">
	                                        	<hr:dutyStationCountry><xsl:value-of select="ws:Additional_Information/ws:dutyStationCountry"/></hr:dutyStationCountry>
	                                    	</xsl:when>	                                    
	                                    	<xsl:otherwise>
	                                      	  <hr:dutyStationCountry><xsl:value-of select="ws:Additional_Information/ws:dutyStationCountryTERM"/></hr:dutyStationCountry>
	                                    	</xsl:otherwise>
											<!-- <xsl:value-of select="ws:Additional_Information/ws:dutyStationCountry"/> -->
										</xsl:choose>
	                            </hr:dutyStation>
	                        </xsl:when>
	                        <xsl:when test="ws:Additional_Information/ws:dutyStationCode/@ws:PriorValue and (ws:Status/ws:Staffing_Event != 'TRM' or not(exists(ws:Status/ws:Staffing_Event)))">
	                            <hr:dutyStation lastUpdated="{$currentEntryDateTime}">
	                                <hr:effectiveDate>
	                                    <xsl:value-of select="substring(ws:Additional_Information/ws:dutyStationEffectiveDate,1,10)" />
	                                </hr:effectiveDate>	                                
		                            <hr:dutyStationCode>
		                            	<xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCode)"/>
		                            </hr:dutyStationCode>		                                            
	                                <hr:dutyStationCountry>
	                                    <xsl:value-of select="ws:Additional_Information/ws:dutyStationCountry"/>
	                                </hr:dutyStationCountry>
	                            </hr:dutyStation>
	                        </xsl:when>
	                        <xsl:when test="ws:Additional_Information/ws:dutyStationCodeTERM/@ws:PriorValue and ws:Status/ws:Staffing_Event = 'TRM'">
	                            <hr:dutyStation lastUpdated="{$currentEntryDateTime}">
	                                <hr:effectiveDate>
	                                    <xsl:value-of select="substring(ws:Additional_Information/ws:dutyStationEffectiveDate,1,10)"/>	
	                                </hr:effectiveDate>
		                            <hr:dutyStationCode>
		                            	<xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCodeTERM)"/>
		                            </hr:dutyStationCode>		                                            
	                                <hr:dutyStationCountry>
	                                    <xsl:value-of select="ws:Additional_Information/ws:dutyStationCountryTERM" />
	                                </hr:dutyStationCountry>
	                            </hr:dutyStation>
	                        </xsl:when>
	                    </xsl:choose>
	                    <!-- Salary -->
	                    <xsl:choose>
	                    	<xsl:when test="ws:Additional_Information/ws:CompEffective/@ws:PriorValue and (ws:Additional_Information/ws:grade/@ws:PriorValue or ws:Additional_Information/ws:step/@ws:PriorValue or ws:Additional_Information/categoryCode/@ws:PriorValue)">
	                    		<hr:salary lastUpdated="{$currentEntryDateTime}" delete="true">
	                    		<xsl:choose>
	                            <xsl:when test="ws:Additional_Information/ws:CompEffective/@ws:PriorValue != ''">
	                                    <hr:effectiveDate><xsl:value-of select="ws:Additional_Information/ws:CompEffective/@ws:PriorValue"/></hr:effectiveDate>
	            				</xsl:when>
	                              <xsl:otherwise>              
	                             	<hr:effectiveDate><xsl:value-of select="substring(ws:Additional_Information/ws:TerminationDate,1,10)" /></hr:effectiveDate>               
	                             </xsl:otherwise>
	                                
	                                </xsl:choose>
	                    			
	                    			<xsl:choose>
	                    				<xsl:when test="ws:Additional_Information/ws:categoryCode/@ws:PriorValue != ''">
	                    					<hr:category>
	                    						<xsl:value-of select="ws:Additional_Information/ws:categoryCode/@ws:PriorValue"/>
	                    					</hr:category>
	                    				</xsl:when>
	                    				<xsl:otherwise>
	                    					<hr:category>
	                    						<xsl:value-of select="ws:Additional_Information/ws:categoryCode"/>
	                    					</hr:category>
	                    				</xsl:otherwise>
	                    			</xsl:choose>
	                    			<xsl:choose>
	                    				<xsl:when test="ws:Additional_Information/ws:grade/@ws:PriorValue != ''">
	                    					<hr:grade>
	                    						<xsl:value-of select="ws:Additional_Information/ws:grade/@ws:PriorValue"/>
	                    					</hr:grade>
	                    				</xsl:when>
	                    				<xsl:otherwise>
	                    					<hr:grade>
	                    						<xsl:value-of select="ws:Additional_Information/ws:grade"/>
	                    					</hr:grade>
	                    				</xsl:otherwise>
	                    			</xsl:choose>
	                    			<xsl:choose>
	                    				<xsl:when test="ws:Additional_Information/ws:step/@ws:PriorValue != ''">
	                    					<hr:step>
	                    						<xsl:value-of select="ws:Additional_Information/ws:step/@ws:PriorValue"/>
	                    					</hr:step>
	                    				</xsl:when>
	                    				<xsl:otherwise>
	                    					<hr:step>
	                    						<xsl:value-of select="ws:Additional_Information/ws:step"/>
	                    					</hr:step>
	                    				</xsl:otherwise>
	                    			</xsl:choose>
	                    		</hr:salary>
	                    		<hr:salary lastUpdated="{$currentEntryDateTime}" delete="false">
	                    			<hr:effectiveDate>
	                    				<xsl:value-of select="ws:Additional_Information/ws:CompEffective"/>
	                    			</hr:effectiveDate>
	                    			<hr:category>
	                    				<xsl:value-of select="ws:Additional_Information/ws:categoryCode"/>
	                    			</hr:category>
	                    			<hr:grade>
	                    				<xsl:value-of select="ws:Additional_Information/ws:grade"/>
	                    			</hr:grade>
	                    			<hr:step>
	                    				<xsl:value-of select="ws:Additional_Information/ws:step"/>
	                    			</hr:step>
	                    		</hr:salary>
	                    	</xsl:when>	       
	                    	<xsl:when test="ws:Additional_Information/ws:grade/@ws:PriorValue or ws:Additional_Information/ws:step/@ws:PriorValue or ws:Additional_Information/categoryCode/@ws:PriorValue">
	                    		<hr:salary lastUpdated="{$currentEntryDateTime}">
	                    			<hr:effectiveDate>
	                    				<xsl:value-of select="ws:Additional_Information/ws:CompEffective"/>
	                    			</hr:effectiveDate>
	                    			<hr:category>
	                    				<xsl:value-of select="ws:Additional_Information/ws:categoryCode"/>
	                    			</hr:category>
	                    			<hr:grade>
	                    				<xsl:value-of select="ws:Additional_Information/ws:grade"/>
	                    			</hr:grade>
	                    			<hr:step>
	                    				<xsl:value-of select="ws:Additional_Information/ws:step"/>
	                    			</hr:step>
	                    		</hr:salary>
	                    	</xsl:when>
	                    </xsl:choose>
	                    <!-- Contract -->
	                    <xsl:if test="ws:Additional_Information/ws:contractStartDate/@ws:PriorValue or ws:Additional_Information/ws:contractEndDate/@ws:PriorValue ">
	                        <hr:contract lastUpdated="{$currentEntryDateTime}">
	                            <hr:startDate>
	                                <xsl:value-of select="ws:Additional_Information/ws:contractStartDate"/>
	                            </hr:startDate>
	                            <hr:endDate>
	                                <xsl:value-of select="ws:Additional_Information/ws:contractEndDate" />
	                            </hr:endDate>
	                            <hr:reappointIndicator>
	                                <xsl:value-of select="'UNKNOWN'"/>
	                            </hr:reappointIndicator>
	                        </hr:contract>
	                    </xsl:if>
	                    <!-- Separation -->
	                    <xsl:choose>	                    	
	                        <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave']/ws:Operation != 'NONE' or ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:Leave_Start_Date/@ws:PriorValue">
	                            <xsl:choose>
	                                <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:Leave_Start_Date/@ws:PriorValue != ''">
	                                    <hr:separation lastUpdated="{$currentEntryDateTime}" delete="true">
	                                        <hr:effectiveDate>
	                                            <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:Leave_Start_Date/@ws:PriorValue" />
	                                        </hr:effectiveDate>
	                                        <hr:reason>
	                                            <xsl:value-of select="'Secondment'"/>
	                                        </hr:reason>
	                                    </hr:separation>
	                                    <hr:separation lastUpdated="{$currentEntryDateTime}" delete="false">
	                                        <hr:effectiveDate>
	                                            <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:Leave_Start_Date" />
	                                        </hr:effectiveDate>
	                                        <hr:reason>
	                                            <xsl:value-of select="'Secondment'"/>
	                                        </hr:reason>
	                                    </hr:separation>
	                                </xsl:when>
	                                <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:On_Leave/@ws:PriorValue = 'true'">
	                                    <hr:separation lastUpdated="{$currentEntryDateTime}" delete="true">
	                                        <hr:effectiveDate>
	                                            <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:Leave_Start_Date" />
	                                        </hr:effectiveDate>
	                                        <hr:reason>
	                                            <xsl:value-of select="'Secondment'"/>
	                                        </hr:reason>
	                                    </hr:separation>
	                                </xsl:when>
	                                <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:On_Leave/@ws:PriorValue = ''">
	                                    <hr:separation lastUpdated="{$currentEntryDateTime}" delete="false">
	                                        <hr:effectiveDate>
	                                            <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Secondment Leave'][ws:Operation != 'NONE']/ws:Leave_Start_Date" />
	                                        </hr:effectiveDate>
	                                        <hr:reason>
	                                            <xsl:value-of select="'Secondment'"/>
	                                        </hr:reason>
	                                    </hr:separation>
	                                </xsl:when>
	                            </xsl:choose>
	                        </xsl:when>
	                    	<xsl:when test="ws:Status/ws:Termination_Date/@ws:PriorValue != '' and ws:Status/ws:Termination_Date != '' and (ws:Status/ws:Rehire != 'true' and ws:Status/ws:Rehire/@ws:PriorValue = 'false')">
	                            <hr:separation lastUpdated="{$currentEntryDateTime}" delete="true">
	                                <hr:effectiveDate>
	                                    <xsl:value-of select="ws:Status/ws:Termination_Date/@ws:PriorValue"/>
	                                </hr:effectiveDate>
	                                <hr:reason>
	                                    <xsl:value-of select="ws:Status/ws:Primary_Termination_Reason"/>
	                                </hr:reason>
	                                <xsl:if test="ws:Status/ws:Primary_Termination_Reason = 'Death'">
	                                    <hr:deathDate>
	                                        <xsl:value-of select="ws:Status/ws:Termination_Date/@ws:PriorValue"/>
	                                    </hr:deathDate>
	                                </xsl:if>                                
	                            </hr:separation>
	                            <hr:separation lastUpdated="{$currentEntryDateTime}" delete="false">
	                                <hr:effectiveDate>
	                                    <xsl:value-of select="ws:Status/ws:Termination_Date"/>
	                                </hr:effectiveDate>
	                                <hr:reason>
	                                    <xsl:value-of select="ws:Status/ws:Primary_Termination_Reason"/>
	                                </hr:reason>
	                                <xsl:if test="ws:Status/ws:Primary_Termination_Reason = 'Death'">
	                                    <hr:deathDate>
	                                        <xsl:value-of select="ws:Status/ws:Termination_Date"/>
	                                    </hr:deathDate>
	                                </xsl:if>                                
	                            </hr:separation>
                        	</xsl:when>
	                    	<xsl:when test="ws:Status/ws:Termination_Date/@ws:PriorValue != '' and ws:Status/ws:Termination_Date = '' and (ws:Status/ws:Rehire != 'true' and ws:Status/ws:Rehire/@ws:PriorValue = 'false')">
	                    		<hr:separation lastUpdated="{$currentEntryDateTime}" delete="true">
	                    			<hr:effectiveDate>
	                    				<xsl:value-of select="ws:Status/ws:Termination_Date/@ws:PriorValue"/>
	                    			</hr:effectiveDate>
	                    			<hr:reason>
	                    				<xsl:value-of select="ws:Status/ws:Primary_Termination_Reason/@ws:PriorValue"/>
	                    			</hr:reason>
	                    			<xsl:if test="ws:Status/ws:Primary_Termination_Reason/@ws:PriorValue = 'Death'">
	                    				<hr:deathDate>
	                    					<xsl:value-of select="ws:Status/ws:Termination_Date/@ws:PriorValue"/>
	                    				</hr:deathDate>
	                    			</xsl:if>                                
	                    		</hr:separation>
	                    	</xsl:when>
	                    	<xsl:when test="ws:Status/ws:Staffing_Event = 'TRM' or ws:Status/ws:Primary_Termination_Reason/@wd:PriorValue and (ws:Status/ws:Rehire != 'true' and ws:Status/ws:Rehire/@ws:PriorValue = 'false')">
	                            <hr:separation lastUpdated="{$currentEntryDateTime}">
	                                <hr:effectiveDate>
	                                    <xsl:value-of select="ws:Status/ws:Staffing_Event_Date"/>
	                                </hr:effectiveDate>                                
	                                <hr:reason>
	                                    <xsl:value-of select="ws:Status/ws:Primary_Termination_Reason"/>
	                                </hr:reason>
	                                <xsl:if test="ws:Status/ws:Primary_Termination_Reason = 'Death'">
	                                    <hr:deathDate>
	                                        <xsl:value-of select="ws:Status/ws:Termination_Date"/>
	                                    </hr:deathDate>
	                                </xsl:if>
	                            </hr:separation>
	                        </xsl:when>
                    </xsl:choose>
	                    <!-- Dependents -->
	       				<xsl:variable name="childList" select="tokenize('Child#Child - No Benefits or Comp#Stepchild#Domestic_Partner_Child#Grandchild','#')"/>
	                    <xsl:for-each select="ws:Related_Person[not(index-of($childList,ws:Relationship))]">
	                    	<xsl:sort select="number(not(index-of($childList,ws:Relationship)))" order="descending" data-type="number" />
  							<xsl:sort select="ws:Relationship" order="ascending" />
  							<!-- Exclude Domestic Workers - Peter 04/29/2016 -->
  							<xsl:if test="ws:Operation = 'REMOVE' and ws:Relationship/@ws:PriorValue != 'Domestic_Worker' and ws:Relationship/@ws:PriorValue != 'Child'">
	                        			  <hr:dependent lastUpdated="{$currentEntryDateTime}" delete="true">
				                                <hr:orgDependentId>
				                                    <xsl:value-of select="ws:Related_Person_ID/@ws:PriorValue"/>
				                                </hr:orgDependentId>
				                                <hr:lastName>
				                                    <xsl:value-of select="ws:Name_Data/ws:Last_Name/@ws:PriorValue" />
				                                </hr:lastName>
				                                <hr:firstName>
				                                    <xsl:value-of select="ws:Name_Data/ws:First_Name/@ws:PriorValue" />
				                                </hr:firstName>
				                                <hr:birthDate>
				                                    <xsl:value-of select="ws:Birth_Date/@ws:PriorValue"/>
				                                </hr:birthDate>
				                                <hr:gender>
				                                    <xsl:value-of select="ws:Gender/@ws:PriorValue"/>
				                                </hr:gender>
				                                <xsl:variable name="Relationship">
				                                	<xsl:choose>
					                                	<xsl:when test="ws:Relationship/@ws:PriorValue = 'Spouse' or ws:Relationship/@ws:PriorValue = 'Domestic_Partner' or ws:Relationship/@ws:PriorValue = 'Spouse/Domestic Partner - No Benefits or Comp'">
					                                		<xsl:value-of select="'Spouse'" />
					                                	</xsl:when>		                                	
					                                	<xsl:when test="ws:Relationship/@ws:PriorValue = 'Sibling'">
					                                		<xsl:value-of select="'Sibling'" />
					                                	</xsl:when>
					                                	<xsl:when test="ws:Relationship/@ws:PriorValue = 'Parent'">
					                                		<xsl:value-of select="'Parent'" />
					                                	</xsl:when>
					                                </xsl:choose>
				                                </xsl:variable>
				                                <hr:relationship>
			                                        <xsl:value-of select="$Relationship"/>
			                                    </hr:relationship>
				                            </hr:dependent>
	                        </xsl:if>
								<!-- Exclude Domestic Workers - Peter 04/29/2016 -->
	                        <xsl:if test="(ws:Operation != 'NONE' and ws:Operation != 'REMOVE'and ws:Relationship != 'Domestic_Worker')">
	                            
	                            <xsl:if test="exists(ws:Name_Data/ws:Last_Name/@ws:PriorValue) or 
	                                           exists(ws:Name_Data/ws:First_Name/@ws:PriorValue)or 
	                                              exists(ws:Birth_Date/@ws:PriorValue) or 
	                                               exists(ws:gender/@ws:PriorValue) or 
	                                                  exists(ws:Relationship/@ws:PriorValue)">
	                                                  
	                                <hr:dependent lastUpdated="{$currentEntryDateTime}" delete="{ws:DeleteBool(ws:Operation)}">
	                                    <hr:orgDependentId>
	                                        <xsl:value-of select="ws:Related_Person_ID"/>
	                                    </hr:orgDependentId>
	
	                                    <xsl:variable name="depID" select="ws:Related_Person_ID"/>
	
	                                    <hr:lastName>
	                                        <xsl:value-of select="ws:Name_Data/ws:Last_Name"/>
	                                    </hr:lastName>
	                                    <hr:firstName>
	                                        <xsl:value-of select="ws:Name_Data/ws:First_Name"/>
	                                    </hr:firstName>
	                                    <hr:birthDate>
	                                        <xsl:value-of select="ws:Birth_Date"/>
	                                    </hr:birthDate>
	                                    <hr:gender>
	                                        <xsl:value-of select="ws:Gender"/>
	                                    </hr:gender>
	                                    		<xsl:variable name="Relationship">
				                                	<xsl:choose>
					                                	<xsl:when test="ws:Relationship = 'Spouse' or ws:Relationship = 'Domestic_Partner' or ws:Relationship = 'Spouse/Domestic Partner - No Benefits or Comp'">
					                                		<xsl:value-of select="'Spouse'" />
					                                	</xsl:when>		                                	
					                                	<xsl:when test="ws:Relationship = 'Sibling'">
					                                		<xsl:value-of select="'Sibling'" />
					                                	</xsl:when>
					                                	<xsl:when test="ws:Relationship = 'Parent'">
					                                		<xsl:value-of select="'Parent'" />
					                                	</xsl:when>
					                                </xsl:choose>
				                                </xsl:variable>
				                                <hr:relationship>
			                                        <xsl:value-of select="$Relationship"/>
			                                    </hr:relationship>
	
	                                    <xsl:variable name="NationalityVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Dependent/wd:Dependent_Data/wd:Country_of_Nationality_Reference/wd:ID[@wd:type = 'ISO_3166-1_Alpha-3_Code']"/>
	                                    
	                                    <xsl:if test="$NationalityVar != ''">
	                                        <hr:nationality>
	                                            <xsl:value-of select="$NationalityVar"/>
	                                        </hr:nationality>
	                                    </xsl:if>
	
	                                    <xsl:choose>
		                                    <xsl:when test="contains(ws:Relationship,'spouse') or contains(ws:Relationship,'Spouse/Domestic Partner - No Benefits or Comp')">
		                                        <hr:marriageDate>
		                                            <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate" />
		                                        </hr:marriageDate>
		                                    </xsl:when>
		                                    <xsl:when test="contains(ws:Relationship,'ex_spouse')">
		                                        <hr:divorceDate>
		                                            <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate" />
		                                        </hr:divorceDate>
		                                    </xsl:when>
		                                </xsl:choose>
	
	                                    <xsl:variable name="DeathDateVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Personal_Data/wd:Date_of_Death"/>
	                                    <xsl:if test="$DeathDateVar != ''">
	                                        <hr:deathDate>
	                                            <xsl:value-of select="substring($DeathDateVar,1,10)"/>
	                                        </hr:deathDate>
	                                    </xsl:if>
	                                </hr:dependent>
	                            </xsl:if>
	                        </xsl:if>
	                        <!-- Dependent -->	                        
	                       <!-- <xsl:if test="ws:Operation = 'REMOVE' and ((ws:Relationship/@ws:PriorValue != 'Child' or ws:Relationship/@ws:PriorValue != 'Child - No Benefits or Comp' or ws:Relationship/@ws:PriorValue != 'Stepchild' or ws:Relationship/@ws:PriorValue != 'Domestic_Partner_Child' or ws:Relationship/@ws:PriorValue != 'Grandchild') 
	                        				and 
	                        			  (ws:Relationship/@ws:PriorValue = 'Spouse' or ws:Relationship/@ws:PriorValue = 'Domestic_Partner' or ws:Relationship/@ws:PriorValue = 'Spouse/Domestic Partner - No Benefits or Comp' or ws:Relationship/@ws:PriorValue = 'Sibling' or ws:Relationship/@ws:PriorValue = 'Parent'))">
	                        			  <hr:dependent lastUpdated="{$currentEntryDateTime}" delete="true">
				                                <hr:orgDependentId>
				                                    <xsl:value-of select="ws:Related_Person_ID/@ws:PriorValue"/>
				                                </hr:orgDependentId>
				                                <hr:lastName>
				                                    <xsl:value-of select="ws:Name_Data/ws:Last_Name/@ws:PriorValue" />
				                                </hr:lastName>
				                                <hr:firstName>
				                                    <xsl:value-of select="ws:Name_Data/ws:First_Name/@ws:PriorValue" />
				                                </hr:firstName>
				                                <hr:birthDate>
				                                    <xsl:value-of select="ws:Birth_Date/@ws:PriorValue"/>
				                                </hr:birthDate>
				                                <hr:gender>
				                                    <xsl:value-of select="ws:Gender/@ws:PriorValue"/>
				                                </hr:gender>
				                                <xsl:variable name="Relationship">
				                                	<xsl:choose>
					                                	<xsl:when test="ws:Relationship/@ws:PriorValue = 'Spouse' or ws:Relationship/@ws:PriorValue = 'Domestic_Partner' or ws:Relationship/@ws:PriorValue = 'Spouse/Domestic Partner - No Benefits or Comp'">
					                                		<xsl:value-of select="'Spouse'" />
					                                	</xsl:when>		                                	
					                                	<xsl:when test="ws:Relationship/@ws:PriorValue = 'Sibling'">
					                                		<xsl:value-of select="'Sibling'" />
					                                	</xsl:when>
					                                	<xsl:when test="ws:Relationship/@ws:PriorValue = 'Parent'">
					                                		<xsl:value-of select="'Parent'" />
					                                	</xsl:when>
					                                </xsl:choose>
				                                </xsl:variable>
				                                <hr:relationship>
			                                        <xsl:value-of select="$Relationship"/>
			                                    </hr:relationship>
				                            </hr:dependent>
	                        </xsl:if>
	                        <xsl:if test="(ws:Operation != 'NONE' and ws:Operation != 'REMOVE') and ((ws:Relationship != 'Child' or ws:Relationship != 'Child - No Benefits or Comp' or ws:Relationship != 'Stepchild' or ws:Relationship != 'Domestic_Partner_Child' or ws:Relationship != 'Grandchild') 
	                        				and 
	                        			  (ws:Relationship = 'Spouse' or ws:Relationship = 'Domestic_Partner' or ws:Relationship = 'Spouse/Domestic Partner - No Benefits or Comp' or ws:Relationship = 'Sibling' or ws:Relationship = 'Parent'))">
	                            
	                            <xsl:if test="exists(ws:Name_Data/ws:Last_Name/@ws:PriorValue) or 
	                                           exists(ws:Name_Data/ws:First_Name/@ws:PriorValue)or 
	                                              exists(ws:Birth_Date/@ws:PriorValue) or 
	                                               exists(ws:gender/@ws:PriorValue) or 
	                                                  exists(ws:Relationship/@ws:PriorValue)">
	                                                  
	                                <hr:dependent lastUpdated="{$currentEntryDateTime}" delete="{ws:DeleteBool(ws:Operation)}">
	                                    <hr:orgDependentId>
	                                        <xsl:value-of select="ws:Related_Person_ID"/>
	                                    </hr:orgDependentId>
	
	                                    <xsl:variable name="depID" select="ws:Related_Person_ID"/>
	
	                                    <hr:lastName>
	                                        <xsl:value-of select="ws:Name_Data/ws:Last_Name"/>
	                                    </hr:lastName>
	                                    <hr:firstName>
	                                        <xsl:value-of select="ws:Name_Data/ws:First_Name"/>
	                                    </hr:firstName>
	                                    <hr:birthDate>
	                                        <xsl:value-of select="ws:Birth_Date"/>
	                                    </hr:birthDate>
	                                    <hr:gender>
	                                        <xsl:value-of select="ws:Gender"/>
	                                    </hr:gender>
	                                    		<xsl:variable name="Relationship">
				                                	<xsl:choose>
					                                	<xsl:when test="ws:Relationship = 'Spouse' or ws:Relationship = 'Domestic_Partner' or ws:Relationship = 'Spouse/Domestic Partner - No Benefits or Comp'">
					                                		<xsl:value-of select="'Spouse'" />
					                                	</xsl:when>		                                	
					                                	<xsl:when test="ws:Relationship = 'Sibling'">
					                                		<xsl:value-of select="'Sibling'" />
					                                	</xsl:when>
					                                	<xsl:when test="ws:Relationship = 'Parent'">
					                                		<xsl:value-of select="'Parent'" />
					                                	</xsl:when>
					                                </xsl:choose>
				                                </xsl:variable>
				                                <hr:relationship>
			                                        <xsl:value-of select="$Relationship"/>
			                                    </hr:relationship>
	
	                                    <xsl:variable name="NationalityVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Dependent/wd:Dependent_Data/wd:Country_of_Nationality_Reference/wd:ID[@wd:type = 'ISO_3166-1_Alpha-3_Code']"/>
	                                    
	                                    <xsl:if test="$NationalityVar != ''">
	                                        <hr:nationality>
	                                            <xsl:value-of select="$NationalityVar"/>
	                                        </hr:nationality>
	                                    </xsl:if>
	
	                                    <xsl:choose>
		                                    <xsl:when test="contains(ws:Relationship,'spouse') or contains(ws:Relationship,'Spouse/Domestic Partner - No Benefits or Comp')">
		                                        <hr:marriageDate>
		                                            <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate" />
		                                        </hr:marriageDate>
		                                    </xsl:when>
		                                    <xsl:when test="contains(ws:Relationship,'ex_spouse')">
		                                        <hr:divorceDate>
		                                            <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate" />
		                                        </hr:divorceDate>
		                                    </xsl:when>
		                                </xsl:choose>
	
	                                    <xsl:variable name="DeathDateVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Personal_Data/wd:Date_of_Death"/>
	                                    <xsl:if test="$DeathDateVar != ''">
	                                        <hr:deathDate>
	                                            <xsl:value-of select="substring($DeathDateVar,1,10)"/>
	                                        </hr:deathDate>
	                                    </xsl:if>
	                                </hr:dependent>
	                            </xsl:if>
	                        </xsl:if>-->
	                    </xsl:for-each>
	                        <!-- Child -->
	                    <xsl:for-each select="ws:Related_Person[index-of($childList,ws:Relationship) > 0]">
	                    
	                        <!--<xsl:if test="ws:Operation = 'REMOVE' and (ws:Relationship/@ws:PriorValue = 'Child' or ws:Relationship/@ws:PriorValue = 'Child - No Benefits or Comp' or ws:Relationship/@ws:PriorValue = 'Stepchild' or ws:Relationship/@ws:PriorValue = 'Domestic_Partner_Child' or ws:Relationship/@ws:PriorValue = 'Grandchild')">
	                            <hr:child lastUpdated="{$currentEntryDateTime}" delete="true">
	                                <hr:orgChildId>
	                                    <xsl:value-of select="ws:Related_Person_ID/@ws:PriorValue"/>
	                                </hr:orgChildId>
	                                <hr:lastName>
	                                    <xsl:value-of select="ws:Name_Data/ws:Last_Name/@ws:PriorValue" />
	                                </hr:lastName>
	                                <hr:firstName>
	                                    <xsl:value-of select="ws:Name_Data/ws:First_Name/@ws:PriorValue" />
	                                </hr:firstName>
	                                <hr:birthDate>
	                                    <xsl:value-of select="ws:Birth_Date/@ws:PriorValue"/>
	                                </hr:birthDate>
	                                <hr:gender>
	                                    <xsl:value-of select="ws:Gender/@ws:PriorValue"/>
	                                </hr:gender>
	                            </hr:child>
	                        </xsl:if>
	                        <xsl:if test="(ws:Operation != 'NONE' and ws:Operation != 'REMOVE') and (ws:Relationship = 'Child' or ws:Relationship = 'Child - No Benefits or Comp' or ws:Relationship = 'Stepchild' or ws:Relationship = 'Domestic_Partner_Child' or ws:Relationship = 'Grandchild')">
	                            
	                            <xsl:if test="exists(ws:Name_Data/ws:Last_Name/@ws:PriorValue) or exists(ws:Name_Data/ws:First_Name/@ws:PriorValue)
	                                                or exists(ws:Birth_Date/@ws:PriorValue) or exists(ws:gender/@ws:PriorValue)">
	                                
	                                <hr:child lastUpdated="{$currentEntryDateTime}" delete="{ws:DeleteBool(ws:Operation)}">
	                                    <hr:orgChildId>
	                                        <xsl:value-of select="ws:Related_Person_ID"/>
	                                    </hr:orgChildId>
	
	                                    <xsl:variable name="depID" select="ws:Related_Person_ID"/>
	
	                                    <hr:lastName>
	                                        <xsl:value-of select="ws:Name_Data/ws:Last_Name"/>
	                                    </hr:lastName>
	                                    <hr:firstName>
	                                        <xsl:value-of select="ws:Name_Data/ws:First_Name"/>
	                                    </hr:firstName>
	                                    <hr:birthDate>
	                                        <xsl:value-of select="ws:Birth_Date"/>
	                                    </hr:birthDate>
	                                    <hr:gender>
	                                        <xsl:value-of select="ws:Gender"/>
	                                    </hr:gender>
	
	                                    <xsl:variable name="NationalityVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Dependent/wd:Dependent_Data/wd:Country_of_Nationality_Reference/wd:ID[@wd:type = 'ISO_3166-1_Alpha-3_Code']"/>
	                                    <xsl:if test="$NationalityVar != ''">
	                                        <hr:nationality>
	                                            <xsl:value-of select="$NationalityVar"/>
	                                        </hr:nationality>
	                                    </xsl:if>
	
	                                    <xsl:variable name="DeathDateVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Personal_Data/wd:Date_of_Death"/>
	                                    <xsl:if test="$DeathDateVar != ''">
	                                        <hr:deathDate>
	                                            <xsl:value-of select="substring($DeathDateVar,1,10)"/>
	                                        </hr:deathDate>
	                                    </xsl:if>
	                                </hr:child>
	                            </xsl:if>
	                        </xsl:if>-->
	                        <xsl:if test="ws:Operation = 'REMOVE'">
	                            <hr:child lastUpdated="{$currentEntryDateTime}" delete="true">
	                                <hr:orgChildId>
	                                    <xsl:value-of select="ws:Related_Person_ID/@ws:PriorValue"/>
	                                </hr:orgChildId>
	                                <hr:lastName>
	                                    <xsl:value-of select="ws:Name_Data/ws:Last_Name/@ws:PriorValue" />
	                                </hr:lastName>
	                                <hr:firstName>
	                                    <xsl:value-of select="ws:Name_Data/ws:First_Name/@ws:PriorValue" />
	                                </hr:firstName>
	                                <hr:birthDate>
	                                    <xsl:value-of select="ws:Birth_Date/@ws:PriorValue"/>
	                                </hr:birthDate>
	                                <hr:gender>
	                                    <xsl:value-of select="ws:Gender/@ws:PriorValue"/>
	                                </hr:gender>
	                            </hr:child>
	                        </xsl:if>
	                        <xsl:if test="(ws:Operation != 'NONE' and ws:Operation != 'REMOVE')">
	                            
	                            <xsl:if test="exists(ws:Name_Data/ws:Last_Name/@ws:PriorValue) or exists(ws:Name_Data/ws:First_Name/@ws:PriorValue)
	                                or exists(ws:Birth_Date/@ws:PriorValue) or exists(ws:gender/@ws:PriorValue)">
	                                
	                                <hr:child lastUpdated="{$currentEntryDateTime}" delete="{ws:DeleteBool(ws:Operation)}">
	                                    <hr:orgChildId>
	                                        <xsl:value-of select="ws:Related_Person_ID"/>
	                                    </hr:orgChildId>
	                                    
	                                    <xsl:variable name="depID" select="ws:Related_Person_ID"/>
	                                    
	                                    <hr:lastName>
	                                        <xsl:value-of select="ws:Name_Data/ws:Last_Name"/>
	                                    </hr:lastName>
	                                    <hr:firstName>
	                                        <xsl:value-of select="ws:Name_Data/ws:First_Name"/>
	                                    </hr:firstName>
	                                    <hr:birthDate>
	                                        <xsl:value-of select="ws:Birth_Date"/>
	                                    </hr:birthDate>
	                                    <hr:gender>
	                                        <xsl:value-of select="ws:Gender"/>
	                                    </hr:gender>
	                                    
	                                    <xsl:variable name="NationalityVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Dependent/wd:Dependent_Data/wd:Country_of_Nationality_Reference/wd:ID[@wd:type = 'ISO_3166-1_Alpha-3_Code']"/>
	                                    <xsl:if test="$NationalityVar != ''">
	                                        <hr:nationality>
	                                            <xsl:value-of select="$NationalityVar"/>
	                                        </hr:nationality>
	                                    </xsl:if>
	                                    
	                                    <xsl:variable name="DeathDateVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Personal_Data/wd:Date_of_Death"/>
	                                    <xsl:if test="$DeathDateVar != ''">
	                                        <hr:deathDate>
	                                            <xsl:value-of select="substring($DeathDateVar,1,10)"/>
	                                        </hr:deathDate>
	                                    </xsl:if>
	                                </hr:child>
	                            </xsl:if>
	                        </xsl:if>
	                    </xsl:for-each>
	                    <!-- Leave of Absence -->
	                    <xsl:if test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay']/ws:Operation != 'NONE'">
	                        <xsl:choose>
	                            <!--<xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date/@ws:PriorValue != ''">-->
	                           <xsl:when  test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay']/ws:Operation != 'ADD'">
	                           <xsl:choose>
	                           <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date/@ws:PriorValue != ''">
	                                <hr:leaveWithoutPay lastUpdated="{$currentEntryDateTime}" delete="true">	
	                                    <hr:startDate>
	                                        <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date/@ws:PriorValue" />
	                                    </hr:startDate>	
	                                    <xsl:choose>
	                                        <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date/@ws:PriorValue">
	                                            <hr:endDate>
	                                                <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date/@ws:PriorValue" />
	                                            </hr:endDate>
	                                        </xsl:when>
	                                        <xsl:otherwise>
	                                            <xsl:if test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date">
	                                                <hr:endDate>
	                                                 	<xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date" />
	                                                </hr:endDate>
	                                            </xsl:if>
	                                        </xsl:otherwise>
	                                    </xsl:choose>	
	                                </hr:leaveWithoutPay>
	                               </xsl:when>
	                               </xsl:choose>
	                                <hr:leaveWithoutPay lastUpdated="{$currentEntryDateTime}" delete="false">	
	                                    <hr:startDate>
	                                        <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date" />
	                                    </hr:startDate>	
	                                    <xsl:if test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date">
	                                        <hr:endDate>
	                                            <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date" />
	                                        </hr:endDate>
	                                    </xsl:if>	
	                                </hr:leaveWithoutPay>
	                            </xsl:when>
	                            <!-- Peter 11/09/2016 
	                               <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date/@ws:PriorValue">
	                                <hr:leaveWithoutPay lastUpdated="{$currentEntryDateTime}" delete="true">	
	                                    <hr:startDate>
	                                        <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date" />
	                                    </hr:startDate>
	                                    <hr:endDate>
	                                        <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date/@ws:PriorValue" />
	                                    </hr:endDate>	
	                                </hr:leaveWithoutPay>
	                                <hr:leaveWithoutPay lastUpdated="{$currentEntryDateTime}" delete="false">	
	                                    <hr:startDate>
	                                        <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date" />
	                                    </hr:startDate>
	                                    <hr:endDate>
	                                        <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date" />
	                                    </hr:endDate>	
	                                </hr:leaveWithoutPay>
	                            </xsl:when>
	                            -->
	                            <xsl:when test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date/@ws:PriorValue = ''">
	                                <hr:leaveWithoutPay lastUpdated="{$currentEntryDateTime}" delete="false">	
	                                    <hr:startDate>
	                                        <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_Start_Date" />
	                                    </hr:startDate>	
	                                    <xsl:if test="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date">
	                                        <hr:endDate>
	                                            <xsl:value-of select="ws:Leave_of_Absence[ws:Leave_of_Absence_Type = 'Leave_w/o_Pay'][ws:Operation != 'NONE']/ws:Leave_End_Date" />
	                                        </hr:endDate>
	                                    </xsl:if>
	                                </hr:leaveWithoutPay>
	                            </xsl:when>
	                        </xsl:choose>
	                    </xsl:if>
	                    <!-- Address -->
	                    <xsl:for-each select="ws:Personal/ws:Address_Data[ws:Address_Type != '']">
	                        <xsl:if test="ws:translateAddressType(ws:Address_Type)">
	                            <hr:address>
	                                <hr:type>
	                                    <xsl:value-of select="ws:translateAddressType(ws:Address_Type)" />
	                                </hr:type>
	                                <hr:line1>
	                                    <xsl:value-of select="ws:Address_Line_Data[1]"/>
	                                </hr:line1>
	                                <hr:line2>
	                                    <xsl:value-of select="ws:Address_Line_Data[2]"/>
	                                </hr:line2>
	                                <hr:city>
	                                    <xsl:value-of select="ws:Municipality"/>
	                                </hr:city>
	                                <hr:state>
	                                    <xsl:value-of select="ws:State"/>
	                                </hr:state>
	                                <hr:postalCode>
	                                    <xsl:value-of select="ws:Postal_Code"/>
	                                </hr:postalCode>
	                                <hr:countryCodeIso>
	                                    <xsl:value-of select="ws:Country"/>
	                                </hr:countryCodeIso>
	                            </hr:address>
	                        </xsl:if>
	                    </xsl:for-each>
	                    <!-- Phone -->
	                    <xsl:for-each select="ws:Personal/ws:Phone_Data">
	                        <hr:phone>
	                            <hr:type>
	                                <xsl:value-of select="ws:translatePhoneType(ws:Phone_Type)"/>
	                            </hr:type>
	                            <hr:phoneNumber>
	                                <xsl:value-of select="concat(ws:International_Phone_Code,ws:Phone_Area_Code,ws:Phone_Number)" />
	                            </hr:phoneNumber>
	                        </hr:phone>
	                    </xsl:for-each>
	                    <!-- Email -->
	                    <xsl:for-each select="ws:Personal/ws:Email_Data">
	                        <hr:email>
	                            <hr:type>
	                                <xsl:value-of select="ws:translateEmailType(ws:Email_Type)"/>
	                            </hr:type>
	                            <hr:emailAddress>
	                                <xsl:value-of select="ws:Email_Address"/>
	                            </hr:emailAddress>
	                        </hr:email>
	                    </xsl:for-each>
	                </hr:updateExistingStaffMember>
	                
	            </xsl:when>
	            
	            <!-- Insert Record -->	            
	            <xsl:when test="(ws:Status/ws:Staffing_Event = 'HIR' and ws:Additional_Information/ws:PensionEligible = 'Y') or (ws:Additional_Information/ws:PensionEligible = 'Y' and $fullfile = 'true')">
	                
	                <hr:insertNewStaffMember>
	                	<!-- Header -->
	                    <hr:staffMemberHeader>
	                        <hr:orgStaffId>
	                            <xsl:value-of select="$orgStaffID"/>
	                        </hr:orgStaffId>
	                        <xsl:if test="$pensionNumber != ''">
	                            <hr:pensionNumber>
	                                <xsl:value-of select="$pensionNumber"/>
	                            </hr:pensionNumber>
	                        </xsl:if>
	                          <xsl:if test="$unjspfUid != ''">
	                            <hr:unjspfUniqueID>
	                                <xsl:value-of select="$unjspfUid"/>
	                            </hr:unjspfUniqueID>
	                        </xsl:if>
	                        <hr:firstName>
	                            <xsl:value-of select="$FirstName"/>
	                        </hr:firstName>
	                        <hr:lastName>
	                            <xsl:value-of select="$LastName"/>
	                        </hr:lastName>
	                        <hr:birthDate>
	                            <xsl:value-of select="$birthDate"/>
	                        </hr:birthDate>
	                        <xsl:choose>
	                            <xsl:when test="ws:Additional_Information/ws:entryToFundDate">
	                                <hr:entryToFundDate>
	                                    <xsl:value-of select="ws:Additional_Information/ws:entryToFundDate"/>
	                                </hr:entryToFundDate>
	                            </xsl:when>
	                            <xsl:otherwise>
	                                <hr:entryToFundDate>
	                                    <xsl:value-of select="ws:Status/ws:Hire_Date"/>
	                                </hr:entryToFundDate>
	                            </xsl:otherwise>
	                        </xsl:choose>
	                    </hr:staffMemberHeader>
	                    <!-- Personal Information -->
	                    <hr:staffMember lastUpdated="{$currentEntryDateTime}">
	                        <hr:firstName>
	                            <xsl:value-of select="ws:Personal/ws:Name_Data/ws:First_Name"/>
	                        </hr:firstName>
	                        <hr:middleName>
	                            <xsl:value-of select="ws:Personal/ws:Name_Data/ws:Middle_Name"/>
	                        </hr:middleName>
	                        <hr:lastName>
	                            <xsl:value-of select="ws:Personal/ws:Name_Data/ws:Last_Name"/>
	                        </hr:lastName>
	                        <hr:birthDate>
	                            <xsl:value-of select="ws:Personal/ws:Birth_Date"/>
	                        </hr:birthDate>
	                        <hr:nationality>
	                            <xsl:value-of select="ws:Personal/ws:Nationality"/>
	                        </hr:nationality>
	                        <xsl:if test="ws:Personal/ws:Country_of_Birth">
	                            	<hr:countryOfBirth>
		                                <xsl:value-of select="ws:Personal/ws:Country_of_Birth"/>
		                            </hr:countryOfBirth>
	                        </xsl:if>
	                        <hr:gender>
	                            <xsl:value-of select="ws:Personal/ws:Gender"/>
	                        </hr:gender>
	                        <hr:maritalStatus>
	                            <xsl:sequence select="ws:convertMarStat(ws:Personal/ws:Marital_Status)" />
	                        </hr:maritalStatus>	
	                    </hr:staffMember>
	                    <!-- Language -->
	                    <xsl:if test="ws:Additional_Information/ws:number != '0'">
	                        <hr:languageAllowance lastUpdated="{$currentEntryDateTime}">
	                            <hr:effectiveDate>
	                                <xsl:value-of select="ws:Compensation/ws:Effective_Date"/>
	                            </hr:effectiveDate>
	                            <hr:number>
	                                <xsl:value-of select="ws:Additional_Information/ws:number"/>
	                            </hr:number>
	                        </hr:languageAllowance>
	                    </xsl:if>
	                    <!-- FTE -->
	                    <xsl:if test="ws:Position[1]/ws:Full_Time_Equivalent_Percentage">
	                        <hr:parttime lastUpdated="{$currentEntryDateTime}">
	                            <hr:effectiveDate>
	                                <xsl:value-of select="ws:Position[1]/ws:Effective_Date"/>
	                            </hr:effectiveDate>
	                            <hr:parttimePercentage>
	                                <xsl:value-of select="ws:Position[1]/ws:Full_Time_Equivalent_Percentage div 100" />
	                            </hr:parttimePercentage>
	                        </hr:parttime>
	                    </xsl:if>
	                    <!-- Duty Station -->
	                    <hr:dutyStation lastUpdated="{$currentEntryDateTime}">
	                        <hr:effectiveDate>
	                            <xsl:value-of select="substring(ws:Additional_Information/ws:dutyStationEffectiveDate,1,10)" />
	                        </hr:effectiveDate>
	                        <hr:dutyStationCode>
	                        	<xsl:value-of select="is:integrationMapReverseLookup('UN Duty Station Code', ws:Additional_Information/ws:dutyStationCode)"/>
	                        </hr:dutyStationCode>	                        	
	                        <hr:dutyStationCountry>
	                            <xsl:value-of select="ws:Additional_Information/ws:dutyStationCountry"/>
	                        </hr:dutyStationCountry>
	                    </hr:dutyStation>
	                    <!-- Salary -->
	                    <hr:salary lastUpdated="{$currentEntryDateTime}">
	                        <hr:effectiveDate>
	                            <xsl:value-of select="ws:Compensation/ws:Effective_Date"/>
	                        </hr:effectiveDate>
	                        <hr:category>
	                            <xsl:value-of select="ws:Additional_Information/ws:categoryCode"/>
	                        </hr:category>
	                        <hr:grade>
	                            <xsl:value-of select="ws:Additional_Information/ws:grade"/>
	                        </hr:grade>
	                        <hr:step>
	                            <xsl:value-of select="ws:Additional_Information/ws:step"/>
	                        </hr:step>
	                    </hr:salary>
	                    <!-- Contract -->
	                    <hr:contract lastUpdated="{$currentEntryDateTime}">
	                        <hr:startDate>
	                            <xsl:value-of select="ws:Additional_Information/ws:contractStartDate"/>
	                        </hr:startDate>
	                        <hr:endDate>
	                            <xsl:value-of select="ws:Additional_Information/ws:contractEndDate"/>
	                        </hr:endDate>
	                        <hr:reappointIndicator>
	                                <xsl:value-of select="'UNKNOWN'"/>
	                            </hr:reappointIndicator>
	                    </hr:contract>
	                    <!-- Related Persons -->
	                    <xsl:variable name="childList" select="tokenize('Child#Child - No Benefits or Comp#Stepchild#Domestic_Partner_Child#Grandchild','#')"/>
	                    <xsl:for-each select="ws:Related_Person">
	                    	<xsl:sort select="number(not(index-of($childList,ws:Relationship)))" order="descending" data-type="number" />
  							<xsl:sort select="ws:Relationship" order="ascending" />
	                    	<!-- <xsl:sort select ="ws:Relationship" order="descending"/>--> <!-- Peter attemp to sort -->
	                        <!-- Dependent -->
	                        <xsl:if test="(ws:Relationship != 'Child' or ws:Relationship != 'Child - No Benefits or Comp' or ws:Relationship != 'Stepchild' or ws:Relationship != 'Domestic_Partner_Child' or ws:Relationship != 'Grandchild') 
	                        				and 
	                        			  (ws:Relationship = 'Spouse' or ws:Relationship = 'Domestic_Partner' or ws:Relationship = 'Spouse/Domestic Partner - No Benefits or Comp' or ws:Relationship = 'Sibling' or ws:Relationship = 'Parent')">
	                            <hr:dependent lastUpdated="{$currentEntryDateTime}">
	                                <hr:orgDependentId>
	                                    <xsl:value-of select="ws:Related_Person_ID"/>
	                                </hr:orgDependentId>
	
	                                <xsl:variable name="depID" select="ws:Related_Person_ID"/>
	
	                                <hr:lastName>
	                                    <xsl:value-of select="ws:Name_Data/ws:Last_Name"/>
	                                </hr:lastName>
	                                <hr:firstName>
	                                    <xsl:value-of select="ws:Name_Data/ws:First_Name"/>
	                                </hr:firstName>
	                                <hr:birthDate>
	                                    <xsl:value-of select="ws:Birth_Date"/>
	                                </hr:birthDate>
	                                <hr:gender>
	                                    <xsl:value-of select="ws:Gender"/>
	                                </hr:gender>
	                                
	                                <xsl:variable name="Relationship">
	                                	<xsl:choose>
		                                	<xsl:when test="ws:Relationship = 'Spouse' or ws:Relationship = 'Domestic_Partner' or ws:Relationship = 'Spouse/Domestic Partner - No Benefits or Comp'">
		                                		<xsl:value-of select="'Spouse'" />
		                                	</xsl:when>		                                	
		                                	<xsl:when test="ws:Relationship = 'Sibling'">
		                                		<xsl:value-of select="'Sibling'" />
		                                	</xsl:when>
		                                	<xsl:when test="ws:Relationship = 'Parent'">
		                                		<xsl:value-of select="'Parent'" />
		                                	</xsl:when>
		                                </xsl:choose>
	                                </xsl:variable>
	                                
	                                <hr:relationship>
	                                    <xsl:value-of select="$Relationship"/>
	                                </hr:relationship>
	
	                                <xsl:variable name="NationalityVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Dependent/wd:Dependent_Data/wd:Country_of_Nationality_Reference/wd:ID[@wd:type = 'ISO_3166-1_Alpha-3_Code']"/>
	                                <xsl:if test="$NationalityVar != ''">
	                                    <hr:nationality>
	                                        <xsl:value-of select="$NationalityVar"/>
	                                    </hr:nationality>
	                                </xsl:if>
									
	                                <xsl:choose>
	                                    <xsl:when test="contains(ws:Relationship,'spouse') or contains(ws:Relationship,'Spouse/Domestic Partner - No Benefits or Comp')">
	                                        <hr:marriageDate>
	                                            <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate" />
	                                        </hr:marriageDate>
	                                    </xsl:when>
	                                    <xsl:when test="contains(ws:Relationship,'ex_spouse')">
	                                        <hr:divorceDate>
	                                            <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate" />
	                                        </hr:divorceDate>
	                                    </xsl:when>
	                                </xsl:choose>
	
	                                <xsl:variable name="DeathDateVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Personal_Data/wd:Date_of_Death"/>
	                                <xsl:if test="$DeathDateVar != ''">
	                                    <hr:deathDate>
	                                        <xsl:value-of select="$DeathDateVar"/>
	                                    </hr:deathDate>
	                                </xsl:if>
	
	                            </hr:dependent>
	                        </xsl:if>
	                        <!-- Child -->
	                        <xsl:if test="ws:Relationship = 'Child' or ws:Relationship = 'Child - No Benefits or Comp' or ws:Relationship = 'Stepchild' or ws:Relationship = 'Domestic_Partner_Child' or ws:Relationship = 'Grandchild'">
	                            <hr:child lastUpdated="{$currentEntryDateTime}">
	                                <hr:orgChildId>
	                                    <xsl:value-of select="ws:Related_Person_ID"/>
	                                </hr:orgChildId>
	
	                                <xsl:variable name="depID" select="ws:Related_Person_ID"/>
	
	                                <hr:lastName>
	                                    <xsl:value-of select="ws:Name_Data/ws:Last_Name"/>
	                                </hr:lastName>
	                                <hr:firstName>
	                                    <xsl:value-of select="ws:Name_Data/ws:First_Name"/>
	                                </hr:firstName>
	                                <hr:birthDate>
	                                    <xsl:value-of select="ws:Birth_Date"/>
	                                </hr:birthDate>
	                                <hr:gender>
	                                    <xsl:value-of select="ws:Gender"/>
	                                </hr:gender>
	
	                                <xsl:variable name="NationalityVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Dependent/wd:Dependent_Data/wd:Country_of_Nationality_Reference/wd:ID[@wd:type = 'ISO_3166-1_Alpha-3_Code']"/>
	                                <xsl:if test="$NationalityVar != ''">
	                                    <hr:nationality>
	                                        <xsl:value-of select="$NationalityVar"/>
	                                    </hr:nationality>
	                                </xsl:if>
	
	                                <xsl:variable name="DeathDateVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Personal_Data/wd:Date_of_Death"/>
	                                <xsl:if test="$DeathDateVar != ''">
	                                    <hr:deathDate>
	                                        <xsl:value-of select="$DeathDateVar"/>
	                                    </hr:deathDate>
	                                </xsl:if>
	
	                            </hr:child>
	                        </xsl:if>
	                    </xsl:for-each>
						<!-- Leave of Absence -->
	                    <xsl:if test="ws:Leave_of_Absence/ws:Leave_of_Absence_Type = 'Leave_w/o_Pay' and ws:Leave_of_Absence/ws:On_Leave = 'true'">
	                        <hr:leaveWithoutPay lastUpdated="{$currentEntryDateTime}">
	                            <hr:startDate>
	                                <xsl:value-of select="ws:Leave_of_Absence/ws:Leave_Start_Date" />
	                            </hr:startDate>
	                            <xsl:if test="ws:Leave_of_Absence/ws:Estimated_Leave_End_Date">
		                            <hr:endDate>
		                                <xsl:value-of select="ws:Leave_of_Absence/ws:Estimated_Leave_End_Date" />
		                            </hr:endDate>
	                            </xsl:if>
	                        </hr:leaveWithoutPay>
	                    </xsl:if>
	                    <!-- Address -->
	                    <xsl:for-each select="ws:Personal/ws:Address_Data[ws:Address_Type != '']">
	                        <xsl:if test="ws:translateAddressType(ws:Address_Type)">
	                            <hr:address>
	                                <hr:type>
	                                    <xsl:value-of select="ws:translateAddressType(ws:Address_Type)" />
	                                </hr:type>
	                                <hr:line1>
	                                    <xsl:value-of select="ws:Address_Line_Data[1]"/>
	                                </hr:line1>
	                                <hr:line2>
	                                    <xsl:value-of select="ws:Address_Line_Data[2]"/>
	                                </hr:line2>
	                                <hr:city>
	                                    <xsl:value-of select="ws:Municipality"/>
	                                </hr:city>
	                                <hr:state>
	                                    <xsl:value-of select="ws:State"/>
	                                </hr:state>
	                                <hr:postalCode>
	                                    <xsl:value-of select="ws:Postal_Code"/>
	                                </hr:postalCode>
	                                <hr:countryCodeIso>
	                                    <xsl:value-of select="ws:Country"/>
	                                </hr:countryCodeIso>
	                            </hr:address>
	                        </xsl:if>
	                    </xsl:for-each>
	                    <!-- Phone -->
	                    <xsl:for-each select="ws:Personal/ws:Phone_Data">
	                        <hr:phone>
	                            <hr:type>
	                                <xsl:value-of select="ws:translatePhoneType(ws:Phone_Type)"/>
	                            </hr:type>
	                            <hr:phoneNumber>
	                                <xsl:value-of select="concat(ws:International_Phone_Code,ws:Phone_Area_Code,ws:Phone_Number)" />
	                            </hr:phoneNumber>
	                        </hr:phone>
	                    </xsl:for-each>
	                    <!-- Email -->
	                    <xsl:for-each select="ws:Personal/ws:Email_Data">
	                        <hr:email>
	                            <hr:type>
	                                <xsl:value-of select="ws:translateEmailType(ws:Email_Type)"/>
	                            </hr:type>
	                            <hr:emailAddress>
	                                <xsl:value-of select="ws:Email_Address"/>
	                            </hr:emailAddress>
	                        </hr:email>
	                    </xsl:for-each>
	                </hr:insertNewStaffMember>
	                
	            </xsl:when>
	        
	        	<xsl:otherwise>
	        		<Blank/>
	        	</xsl:otherwise>
	        </xsl:choose>
	
	    </xsl:template>
	</xsl:stylesheet>
