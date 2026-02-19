<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:meta="metadata" xmlns:this="urn:this" xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ns0="http://ICSC/textschema/"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"  xmlns:math="http://exslt.org/math"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" exclude-result-prefixes="xs is tv meta this env wd ns0 math"
    version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory-table" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:param name="att.api.version" as="xs:string">v23</xsl:param>
    
    
    <xsl:template match="File">
        <Files>
            <!-- Loop through xmls -->
            <xsl:iterate select="*">
                <xsl:param name="lookupTable" as="element()?"/>
                <xsl:param name="gradeProfilesWWSResponse" as="element()?"/>
                
                
                <xsl:choose>
                    
                    
                    
                    
                    <!-- Processing getting DutyStation-->
                    <xsl:when test="self::Response_Advanced_Lookup_Table_Data">
                        <xsl:next-iteration>
                            <xsl:with-param name="lookupTable">
                                <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>
                    
                    <!-- Processing getting DutyStation-->
                    <xsl:when test="self::Response_Compensation_Grade_Data">
                        <xsl:next-iteration>
                            <xsl:with-param name="gradeProfilesWWSResponse">
                                <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>
                    
                    <!-- Processing Input File with DutyStation variable -->
                    <xsl:when test="self::File">
                        <xsl:apply-templates select="./copy-of()" mode="in-memory-table">
                            <xsl:with-param name="lookupTable" select="$lookupTable"/>
                            <xsl:with-param name="gradeProfilesWWSResponse" select="$gradeProfilesWWSResponse"/>
                            
                        </xsl:apply-templates>
                    </xsl:when>
                    
                    
                    
                </xsl:choose>
                
            </xsl:iterate>
        </Files>
    </xsl:template>
    
    
    
    <!-- Saving Duty Station in variable -->
    <xsl:template match="Response_Advanced_Lookup_Table_Data" mode="in-memory">
        <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <!-- Saving Duty Station for above Templates -->
    <xsl:template match="wd:Response_Data/wd:Advanced_Lookup_Table" mode="in-memory">
        <xsl:copy-of select="."/>
    </xsl:template>
    
    <!-- Saving Duty Station in variable -->
    <xsl:template match="Response_Compensation_Grade_Data" mode="in-memory">
        <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <!-- Saving Duty Station for above Templates -->
    <xsl:template match="wd:Response_Data/wd:Compensation_Grade" mode="in-memory">
        <xsl:copy-of select="."/>
    </xsl:template>
    
    <!-- Saving Duty Station in variable -->
    <xsl:template match="Input_File" mode="in-memory-table">
        <xsl:param name="lookupTable"/>
        <xsl:param name="gradeProfilesWWSResponse"/>
        <xsl:param name="input.multiplier" select="Entry/Header/ns0:Zeroes"/>
        <xsl:param name="input.category" select="Entry/Header/ns0:Category"/>
        <xsl:param name="input.effective.date" select="concat(substring(Entry/Header/ns0:EffDate,5,4),'-',substring(Entry/Header/ns0:EffDate,3,2),'-',substring(Entry/Header/ns0:EffDate,1,2))"/>
        <xsl:param name="input.currency.code">
        <xsl:choose>
                <xsl:when test="contains(Entry/Header/ns0:Currency,',')">
                    <xsl:value-of select="substring(Entry/Header/ns0:Currency,1,3)"/>
                </xsl:when>
                <xsl:otherwise>
                	<xsl:value-of select="Entry/Header/ns0:Currency"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:param> 
        <xsl:param name="multiplier" select="math:power(10, number($input.multiplier))"/>
        <xsl:param name="inputFileSelected" select="."/>
        <xsl:variable name="countofGradeProfilesinIntMap" select="$inputFileSelected/CountofGradeProfilesInINTMap"/>
        <xsl:variable name="countofGradeProfilesinInputFile" select="count($inputFileSelected/Entry/Lines[ns0:Category='1TN']/ns0:LevelID)"/>
        
       
       <File>
           <Input_File_Details>
               <Country><xsl:value-of select="Country_ISO_Code"/></Country>
               <Country_Name><xsl:value-of select="Country_Name"/></Country_Name>
               <DutyStation><xsl:value-of select="Entry/Header/ns0:DutyStation"/></DutyStation>
               <EffectiveDate><xsl:value-of select="Entry/Header/ns0:EffDate"/></EffectiveDate>
               <GradeType><xsl:value-of select="Entry/Header/ns0:Category"/></GradeType>
               <ControlTotal><xsl:value-of select="format-number(sum(Entry/Lines[ns0:Category = '1TN']/*[starts-with(name(), 'Step')][. != 'NA']),'#')"/></ControlTotal>
           </Input_File_Details>
           <xsl:apply-templates select="*/copy-of()" mode="in-memory">
            <xsl:with-param name="lookupTable" select="$lookupTable"/>
            <xsl:with-param name="gradeProfilesWWSResponse" select="$gradeProfilesWWSResponse"/>
            <xsl:with-param name="input.multiplier" select="$input.multiplier"/>
            <xsl:with-param name="input.effective.date" select="$input.effective.date"/>
            <xsl:with-param name="multiplier" select="$multiplier"/>
            <xsl:with-param name="inputFileSelected" select="$inputFileSelected"/>
            <xsl:with-param name="input.category" select="$input.category"/>
            <xsl:with-param name="input.currency.code" select="$input.currency.code"/>
            
            
        </xsl:apply-templates>
       </File>
        
        
        
    </xsl:template>
    
    <xsl:template match="Grade_Profile" mode="in-memory">
        <xsl:param name="lookupTable"/>
        <xsl:param name="gradeProfilesWWSResponse"/>
        <xsl:param name="input.multiplier"/>
        <xsl:param name="input.effective.date"/>
        <xsl:param name="multiplier"/>
        <xsl:param name="inputFileSelected"/>
        <xsl:param name="input.category"/>
        <xsl:param name="input.currency.code"/>
        
        
        
        
        <xsl:variable name="gradeProfileID"
            select="."/>
        
        
        <xsl:variable name="gradeSelected"
            select="$gradeProfilesWWSResponse/wd:Compensation_Grade[wd:Compensation_Grade_Data/wd:Compensation_Grade_Profile/wd:Compensation_Grade_Profile_Data/wd:Compensation_Grade_Profile_ID = $gradeProfileID]"/>
        
        <xsl:variable name="levelId" select="replace($gradeSelected/wd:Compensation_Grade_Data/wd:Compensation_Grade_ID,$input.category,'')"/>
        
        <xsl:variable name="gradeProfileSelected"
            select="$gradeSelected/wd:Compensation_Grade_Data/wd:Compensation_Grade_Profile[wd:Compensation_Grade_Profile_Data/wd:Compensation_Grade_Profile_ID = $gradeProfileID]"/>
        
        <xsl:variable name="wdGradeProfileCurrency" select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Currency_Reference/wd:ID[@wd:type='Currency_ID']"/>
        <xsl:variable name="wdStepCount" select="count($gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Compensation_Step)"/>
        <xsl:variable name="stepCount" select="count($inputFileSelected/Entry/Lines[ns0:Category='1TN' and ns0:LevelID = $levelId]/*[starts-with(name(), 'Step')])"/>
        <xsl:variable name="whoStepWithNACount" select="count($inputFileSelected/Entry/Lines[ns0:Category='1TN' and ns0:LevelID = $levelId]/*[starts-with(name(), 'Step')][. = 'NA'])"/>
        
        
       
        
      
        <Grade_WWS_Request>
            <Validation>
                <Currency_Matches>
                    <xsl:choose>
                        <xsl:when test="$input.currency.code = $wdGradeProfileCurrency">1</xsl:when>
                        <xsl:otherwise>0</xsl:otherwise>
                    </xsl:choose>
                </Currency_Matches>
                <Step_Count_Matches>
                    <xsl:choose>
                        <xsl:when test="$stepCount = $wdStepCount">1</xsl:when>
                        <xsl:otherwise>0</xsl:otherwise>
                    </xsl:choose>
                </Step_Count_Matches>
                <WHO_With_NA_Amount_Exist>
                    <xsl:choose>
                        <xsl:when test="$whoStepWithNACount > 0">1</xsl:when>
                        <xsl:otherwise>0</xsl:otherwise>
                    </xsl:choose>
                </WHO_With_NA_Amount_Exist>
                <Grade_Profile_ID>
                	<xsl:value-of select="$gradeProfileID"/>
                </Grade_Profile_ID>
            </Validation>
        <wd:Put_Compensation_Grade_Request xmlns:wd="urn:com.workday/bsvc" wd:Add_Only="false" wd:version="{$att.api.version}">		
            <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Reference"/>
            
            <wd:Compensation_Grade_Data>
                <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Data/wd:Compensation_Grade_ID"/>
                <wd:Effective_Date xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
                	<xsl:value-of select="$input.effective.date"/>
                </wd:Effective_Date>
                <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Data/wd:Name"/>
                <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Data/wd:Description"/>
                <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Data/wd:Compensation_Element_Reference"/>
                <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Data/wd:Eligibility_Rule_Reference"/>
                <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Data/wd:Inactive"/>
                <xsl:copy-of select="$gradeSelected/wd:Compensation_Grade_Data/wd:Compensation_Pay_Range"/>
                
                <xsl:apply-templates select="$inputFileSelected/Entry/copy-of()" mode="in-memory-table">
                    <xsl:with-param name="gradeProfileSelected" select="$gradeProfileSelected"/>
                    <xsl:with-param name="input.multiplier" select="$input.multiplier"/>
                    <xsl:with-param name="input.effective.date" select="$input.effective.date"/>
                    <xsl:with-param name="multiplier" select="$multiplier"/>
                    <xsl:with-param name="levelId" select="$levelId"/>
                    <xsl:with-param name="input.category" select="$input.category"/>
                    <xsl:with-param name="input.currency.code" select="$input.currency.code"/>
                    
                    
                </xsl:apply-templates>
                
            </wd:Compensation_Grade_Data>
            
        </wd:Put_Compensation_Grade_Request>
        </Grade_WWS_Request>
    </xsl:template>
    
    <xsl:template match="Entry" mode="in-memory-table">
        <xsl:param name="gradeProfileSelected"/>
        <xsl:param name="input.multiplier"/>
        <xsl:param name="input.effective.date"/>
        <xsl:param name="multiplier"/>
        <xsl:param name="levelId"/>
        <xsl:param name="input.category"/>
        <xsl:param name="input.currency.code"/>
        
        <xsl:variable name="minValue" select="Lines[ns0:Category='1TN' and ns0:LevelID = $levelId]/*[name() = 'Step01']"/>
        <xsl:variable name="stepCount" select="count(Lines[ns0:Category='1TN' and ns0:LevelID = $levelId]/*[starts-with(name(), 'Step')])"/>
        <xsl:variable name="maxValue" select="Lines[ns0:Category='1TN' and ns0:LevelID = $levelId]/*[starts-with(name(), 'Step')][. != 'NA'] [last()]"/>
        <xsl:variable name="Lines" select="Lines"/>
       <wd:Compensation_Grade_Profile>
            <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Reference"></xsl:copy-of>
            <wd:Compensation_Grade_Profile_Data>
                <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Grade_Profile_ID"/>
                <wd:Effective_Date xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
                	<xsl:value-of select="$input.effective.date"/>
                </wd:Effective_Date>
                <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Name"/>
                <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Description"/>
                <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Element_Reference"/>
                <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Eligibility_Rule_Reference"/>
                <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Inactive"/>
                
                <wd:Compensation_Pay_Range_Data>
                    <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Number_of_Segments"/>
                    <wd:Minimum>
                    	<xsl:value-of select="'0'"/>
                    </wd:Minimum>
                    <wd:Maximum>
                        <xsl:value-of select="'0'"/>
                    </wd:Maximum>
                    <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Currency_Reference"/>
                    <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Frequency_Reference"/>
                    <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Salary_Plan_Reference"/>
                    <xsl:copy-of select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Allow_Override"/>
                    
                    <xsl:iterate select="$gradeProfileSelected/wd:Compensation_Grade_Profile_Data/wd:Compensation_Pay_Range_Data/wd:Compensation_Step">
                        <xsl:param name="stepNumber" as="xsd:integer?" select="1"/>
                        <xsl:variable name="compStepId" select="wd:Compensation_Step_Data/wd:Compensation_Step_ID"/>
                        <xsl:variable name="stepIdComponents" select="tokenize($compStepId,'_')"/>
                        <xsl:variable name="gradeIdNew" select="concat($stepIdComponents[1],'_',$stepIdComponents[2])"/>
                        <xsl:variable name="levelId" select="replace($stepIdComponents[2],$input.category,'')"/>
                        
                        <xsl:variable name="amount" select="$Lines[ns0:Category='1TN' and ns0:LevelID = $levelId]/*[starts-with(name(), 'Step')][$stepNumber]"/>        
                        <xsl:variable name="amountFromWD" select="wd:Compensation_Step_Data/wd:Amount"/>
                        <xsl:variable name="amountFromFile">
                            <xsl:choose>
                                <xsl:when test="$amount != 'NA'">
                                    <xsl:value-of select="format-number($amount * $multiplier,'#')"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of select="$amountFromWD"/>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:variable>
                        <wd:Compensation_Step>
                            <xsl:copy-of select="wd:Compensation_Step_Reference"/>
                            <wd:Compensation_Step_Data>
                                <wd:Compensation_Step_ID><xsl:value-of select="$compStepId"/></wd:Compensation_Step_ID>
                                <wd:Effective_Date>
                                    <xsl:value-of select="$input.effective.date"/>
                                </wd:Effective_Date>
                                <xsl:copy-of select="wd:Compensation_Step_Data/wd:Sequence"/>
                                <xsl:copy-of select="wd:Compensation_Step_Data/wd:Name"/>	
                                <wd:Amount>
                                    <xsl:value-of select="$amountFromFile"/>
                                </wd:Amount>
                                <xsl:copy-of select="wd:Compensation_Step_Data/wd:Interval"/>
                                <xsl:if test="wd:Compensation_Step_Data/wd:Period_Reference">
                                    <xsl:copy-of select="wd:Compensation_Step_Data/wd:Period_Reference"/>				
                                </xsl:if>
                                <xsl:if test="wd:Compensation_Step_Data/wd:Progression_Rule_Reference">
                                    <xsl:copy-of select="wd:Compensation_Step_Data/wd:Progression_Rule_Reference"/>
                                </xsl:if>
                            </wd:Compensation_Step_Data>
                        </wd:Compensation_Step>
                        
                        
                        
                            
                        <xsl:if test="$amountFromFile != $amountFromWD">
                            <MetaData>
	                            <row>
		                                <wd:Plan_Type>Salary Plan</wd:Plan_Type>
		                                <wd:Compensation_Step_Reference>
			                                  <xsl:value-of select="$compStepId"/>
			                            </wd:Compensation_Step_Reference>
		                                <wd:Effective_Date>
		                                	<xsl:value-of select="$input.effective.date"/>
		                                </wd:Effective_Date>
		                                <wd:Pay_Plan_Data wd:Replace="false">        
		                                    <wd:Pay_Plan_Sub_Data>
		                                        <wd:Pay_Plan_Reference>
		                                            <wd:ID wd:type="Compensation_Plan_ID">Net_Base_Salary</wd:ID>
		                                        </wd:Pay_Plan_Reference>
		                                        <wd:Amount><xsl:value-of select="$amountFromFile"/></wd:Amount>      
		                                        <wd:Currency_Reference>
		                                            <wd:ID wd:type="Currency_ID"><xsl:value-of select="$input.currency.code"/></wd:ID>
		                                        </wd:Currency_Reference>          
		                                    </wd:Pay_Plan_Sub_Data>
		                                </wd:Pay_Plan_Data>
		                                
		                         
	                            </row>
                            </MetaData>
                        </xsl:if>
                       
   
                        
                        <xsl:next-iteration>
                            <xsl:with-param name="stepNumber" select="$stepNumber + 1"/>
                            
                            
                        </xsl:next-iteration>
                        
                    </xsl:iterate>
                </wd:Compensation_Pay_Range_Data>
            </wd:Compensation_Grade_Profile_Data>
        </wd:Compensation_Grade_Profile>
        
    </xsl:template>
    
    <xsl:template match="Entry" mode="in-memory">
        <xsl:param name="lookupTable"/>
        <xsl:param name="gradeProfilesWWSResponse"/>
        <xsl:param name="input.multiplier"/>
        <xsl:param name="input.effective.date"/>
        <xsl:param name="multiplier"/>
        <xsl:param name="inputFileSelected"/>
        <xsl:param name="input.category"/>
        <xsl:param name="input.currency.code"/>
      
        <xsl:variable name="lookupTableIDFromInput"><xsl:value-of select="$inputFileSelected/Advanced_Lookup_Table"/></xsl:variable>
       
        
        <xsl:variable name="lookupTableSelected"
            select="$lookupTable/wd:Advanced_Lookup_Table[wd:Advanced_Lookup_Table_Data/wd:Advanced_Lookup_Table_ID = $lookupTableIDFromInput]/wd:Advanced_Lookup_Table_Data"/>
        
        
        
        <xsl:variable name="Lines" select="Lines"/>
        
        <xsl:variable name="lookupTableIDStepCount"><xsl:value-of select="count($lookupTableSelected/wd:Snapshot_Data[last()]/wd:Row_Data[contains(wd:Report_Field_Search_Value_Reference/wd:ID[@wd:type = 'Compensation_Step_ID'],concat('_',$input.category))])"/></xsl:variable>
        <xsl:variable name="GInputStepCount"><xsl:value-of select="count($Lines[ns0:Category='1G']/*[starts-with(name(), 'Step')])"/></xsl:variable>
        <xsl:variable name="GPInputStepCount"><xsl:value-of select="count($Lines[ns0:Category='1GP']/*[starts-with(name(), 'Step')])"/></xsl:variable>
        
        
       
        <Lookup_Table_WWS_Request>
        
        	<Validation>
                <Lookup_Table_ID>
                	<xsl:value-of select="$lookupTableIDFromInput"/>
                </Lookup_Table_ID>
            </Validation>
            
            <wd:Put_Advanced_Lookup_Table_Request wd:version="{$att.api.version}">
                <wd:Advanced_Lookup_Table_Reference>
                    <wd:ID wd:type="Advanced_Lookup_Table_ID">
                        <xsl:value-of select="$lookupTableSelected/wd:Advanced_Lookup_Table_ID"/>
                    </wd:ID>
                </wd:Advanced_Lookup_Table_Reference>
                <wd:Advanced_Lookup_Table_Data>
                    <xsl:copy-of select="$lookupTableSelected/wd:Advanced_Lookup_Table_ID"/>
                    <xsl:copy-of select="$lookupTableSelected/wd:Lookup_Table_Name"/>
                    <xsl:copy-of select="$lookupTableSelected/wd:Lookup_Table_Category_Reference"/>
                    <xsl:copy-of select="$lookupTableSelected/wd:Context_Instance_Reference"/>
                    <xsl:copy-of select="$lookupTableSelected/wd:Search_Criteria_ID_Reference"/>
                    <xsl:copy-of select="$lookupTableSelected/wd:Column_Data"/>
                    
                    
                    <xsl:for-each select="$lookupTableSelected/wd:Snapshot_Data[wd:Effective_Date le $input.effective.date]">
                        <xsl:sort order="descending" select="wd:Effective_Date"/>
                        <xsl:if test="position() = 1">
                            <wd:Snapshot_Data>
                                <wd:Effective_Date>
                                    <xsl:value-of select="$input.effective.date"/>
                                </wd:Effective_Date>
                                
                                 <xsl:if test="count(wd:Row_Data/wd:Report_Field_Search_Value_Reference[contains(wd:ID[@wd:type='Compensation_Step_ID'],concat('_',$input.category))]/wd:ID) != (count($Lines[ns0:Category='1G']/*[starts-with(name(), 'Step')]) + count($Lines[ns0:Category='1GP']/*[starts-with(name(), 'Step')]) )">
                                    <Validation>
                                        <Lookup_Table_Step_Matches>1</Lookup_Table_Step_Matches>
                                        
                                    </Validation>
                                </xsl:if>
                                
                                <xsl:iterate select="wd:Row_Data">
                                    <xsl:param name="stepNumber" as="xsd:integer?" select="1"/>
                                    <xsl:variable name="stepId" select="wd:Report_Field_Search_Value_Reference/wd:ID[@wd:type='Compensation_Step_ID']"/>
                                    <xsl:variable name="stepIdComponents" select="tokenize($stepId,'_')"/>
                                    <xsl:variable name="levelId" select="replace($stepIdComponents[2],$input.category,'')"/>
                                    <xsl:variable name="newRowId"><xsl:value-of select="concat($stepId,'_',$input.effective.date)"/> </xsl:variable>
                                    <xsl:variable name="stepNumber" as="xsd:integer?">
                                        <xsl:choose>
                                            <xsl:when test="$stepIdComponents = '01'"><xsl:value-of select="1"/></xsl:when>
                                            <xsl:otherwise><xsl:value-of select="$stepNumber"/></xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:variable>
                                    <xsl:variable name="GAmount" select="$Lines[ns0:Category='1G' and ns0:LevelID = $levelId]/*[starts-with(name(), 'Step')][$stepNumber]"/>
                                    <xsl:variable name="GPAmount" select="$Lines[ns0:Category='1GP' and ns0:LevelID = $levelId]/*[starts-with(name(), 'Step')][$stepNumber]"/>
                                    
                                    
                                    
                                    <xsl:if test="contains($stepId,concat('_',$input.category,$levelId,'_')) and string-length($GAmount) = 0">
                                        <Validation>
                                            <Lookup_Table_Step_Matches>1</Lookup_Table_Step_Matches>
                                            
                                        </Validation>
                                    </xsl:if>
                                    
                                    <xsl:variable name="GAmountFromInput">
                                        <xsl:choose>
                                            <xsl:when test="$GAmount != 'NA' and $GAmount != ''">
                                                <xsl:value-of select="format-number($GAmount * $multiplier,'#')"/>
                                            </xsl:when>
                                            <xsl:otherwise>
                                                <xsl:value-of select="wd:Lookup_Return_Amount_a"/>
                                            </xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:variable>
                                    <xsl:variable name="GPAmountFromInput">
                                        <xsl:choose>
                                            <xsl:when test="$GPAmount != 'NA' and $GPAmount != ''">
                                                <xsl:value-of select="format-number($GPAmount * $multiplier,'#')"/>
                                            </xsl:when>
                                            <xsl:otherwise>
                                                <xsl:value-of select="wd:Lookup_Return_Amount_b"/>
                                            </xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:variable>
                                    <wd:Row_Data>
                                        <wd:Lookup_Table_Row_Instance>
                                            <xsl:value-of select="$newRowId"/>
                                        </wd:Lookup_Table_Row_Instance>
                                        <wd:Report_Field_Search_Value_Reference>
                                            <wd:ID wd:type="Compensation_Step_ID">
                                                <xsl:value-of select="$stepId"/>
                                            </wd:ID>
                                        </wd:Report_Field_Search_Value_Reference>
                                        <xsl:copy-of select="wd:Default"/>
                                        
                                        <wd:Lookup_Return_Amount_a>
                                            <xsl:value-of select="$GAmountFromInput"/>
                                        </wd:Lookup_Return_Amount_a>
                                        <wd:Lookup_Return_Amount_b>
                                            <xsl:value-of select="$GPAmountFromInput"/>
                                        </wd:Lookup_Return_Amount_b>
                                    </wd:Row_Data>
                                    
                                   <xsl:if test="$GAmountFromInput != wd:Lookup_Return_Amount_a and contains($stepIdComponents[2],$input.category)">
                                   	<MetaData>
			                                            <row>
			                                            	<wd:Plan_Type>Calculated Plan</wd:Plan_Type>
			                                                <wd:Compensation_Step_Reference>
			                                                    <xsl:value-of select="$stepId"/>
			                                                </wd:Compensation_Step_Reference>
			                                                <wd:Effective_Date>
			                                                    <xsl:value-of select="$input.effective.date"/>
			                                                </wd:Effective_Date>
			                                                <wd:Pay_Plan_Data wd:Replace="false">        
			                                                    <wd:Pay_Plan_Sub_Data>
			                                                        <wd:Pay_Plan_Reference>
			                                                            <wd:ID wd:type="Compensation_Plan_ID">Gross_Salary</wd:ID>
			                                                        </wd:Pay_Plan_Reference>
			                                                       <!--  <wd:Amount><xsl:value-of select="$GAmountFromInput"/></wd:Amount>      
			                                                        <wd:Currency_Reference>
			                                                            <wd:ID wd:type="Currency_ID"><xsl:value-of select="$input.currency.code"/></wd:ID>
			                                                        </wd:Currency_Reference>  -->         
			                                                    </wd:Pay_Plan_Sub_Data>
			                                                </wd:Pay_Plan_Data>
			                                                
			                                                
			                                            </row>
                                        		</MetaData>
                                   </xsl:if>
                                   <xsl:if test="$GPAmountFromInput != wd:Lookup_Return_Amount_b and contains($stepIdComponents[2],$input.category)">
                                   <MetaData>
		                                                <row>
		                                                	<wd:Plan_Type>Calculated Plan</wd:Plan_Type>
		                                                    <wd:Compensation_Step_Reference>
		                                                        <xsl:value-of select="$stepId"/>
		                                                    </wd:Compensation_Step_Reference>
		                                                    <wd:Effective_Date>
		                                                        <xsl:value-of select="$input.effective.date"/>
		                                                    </wd:Effective_Date>
		                                                    <wd:Pay_Plan_Data wd:Replace="false">        
		                                                        <wd:Pay_Plan_Sub_Data>
		                                                            <wd:Pay_Plan_Reference>
		                                                                <wd:ID wd:type="Compensation_Plan_ID">Annual_Pensionable_Remuneration</wd:ID>
		                                                            </wd:Pay_Plan_Reference>
		                                                            <!-- <wd:Amount><xsl:value-of select="$GPAmountFromInput"/></wd:Amount>      
		                                                            <wd:Currency_Reference>
		                                                                <wd:ID wd:type="Currency_ID"><xsl:value-of select="$input.currency.code"/></wd:ID>
		                                                            </wd:Currency_Reference>     -->      
		                                                        </wd:Pay_Plan_Sub_Data>
		                                                    </wd:Pay_Plan_Data>
		                                                    
		                                                    
		                                                </row>
                                            		</MetaData>
                                   </xsl:if>
                                    
                                    <xsl:next-iteration>
                                        <xsl:with-param name="stepNumber" select="$stepNumber + 1"/>
                                        
                                    </xsl:next-iteration>
                                    
                                </xsl:iterate>
                                
                            </wd:Snapshot_Data>
                        </xsl:if>
                    </xsl:for-each>	
                    
                </wd:Advanced_Lookup_Table_Data>
            </wd:Put_Advanced_Lookup_Table_Request>	
        </Lookup_Table_WWS_Request>
        
       
  </xsl:template>
    
   
</xsl:stylesheet>
