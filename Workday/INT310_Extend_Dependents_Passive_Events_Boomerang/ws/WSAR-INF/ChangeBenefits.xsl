<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" exclude-result-prefixes="xsl xsd xs this is tv"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this-stylesheet"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
    <xsl:output indent="no" method="xml"/>
    
    <xsl:param name="ee.id"/>
    
    <xsl:param name="benefit.event.type.ID"/>
    <xsl:param name="override.event.dates"/>
    <xsl:param name="HealthCareCoverageTargetID"/>
    <xsl:param name="Ben.plan.id"/>
    <xsl:param name="inApiVersion"/>
    <xsl:param name="Position"/>
    
    <xsl:param name="EmpID"/>
    <xsl:param name="DependentID"/>
	<xsl:param name="BuildEventDate"/>
    
    <!-- *********************************************************************** -->
    <!-- *** This XSLT will create the Change Benefits request based on the  *** -->
    <!-- *** deductions on the file that are to be processed as retirement   *** -->
    <!-- *** savings enrollments.                                                -->
    <!-- *********************************************************************** -->
    
    
    <!-- MAIN Processing: Create Change Benefits Request -->
   
    <xsl:template match="wd:Report_Data/wd:Report_Entry">
       
            <!-- ************************** -->    
            <!-- Waive dependents -->
            <!-- ************************** -->
    
                <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
                    xmlns:xsd="http://www.w3.org/2001/XMLSchema">
                    <env:Body>
                        <wd:Change_Benefits_Request xmlns:wd="urn:com.workday/bsvc"  wd:version="v41.0">
                            
                            <wd:Business_Process_Parameters>
                                <wd:Auto_Complete>true</wd:Auto_Complete>
                                <wd:Run_Now>true</wd:Run_Now>
                            </wd:Business_Process_Parameters>
                            
                            <wd:Change_Benefits_Data>
                                <wd:Employee_Reference>
                                    <wd:ID wd:type="Employee_ID">
                                        <xsl:value-of select="$EmpID"/>
                                    </wd:ID>
                                </wd:Employee_Reference>
                                
                                <wd:Benefit_Event_Type_Reference>
                                    <wd:ID wd:type="Benefit_Event_Type_ID">
                                        <xsl:value-of select="wd:SHICovType"/>
                                    </wd:ID>
                                </wd:Benefit_Event_Type_Reference>
                                
                                <wd:Event_Date>
                                <xsl:value-of select="substring($BuildEventDate,0,11)"/>
                               <!--   <xsl:choose>
                                
                                <xsl:when test = "wd:CED ='' or not(exists(wd:CED))">
                                 <xsl:value-of select="substring(wd:BED, 1, 10)"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of select="substring(wd:CED, 1, 10)"/>
                                 </xsl:otherwise>   
                                    </xsl:choose> -->
                                </wd:Event_Date>
                                
                                
                                
                                <!-- Loop through Current Election records to build individual Benefits Elections for existing elections not on the file-->
                                
                                
                                <wd:Benefit_Election_Data>
                               <!--   <wd:Coverage_Begin_Date> <xsl:value-of select="substring(wd:BED, 1, 10)"/></wd:Coverage_Begin_Date> -->
                                    <wd:Coverage_Begin_Date> <xsl:value-of select="substring($BuildEventDate,0,11)"/></wd:Coverage_Begin_Date>
                                    <wd:Health_Care_Election_Data>
                                        <wd:Health_Care_Coverage_Plan_Reference>
                                            <wd:ID wd:type="Benefit_Plan_ID">
                                                <xsl:value-of select="wd:SHIID"/>
                                            </wd:ID>
                                        </wd:Health_Care_Coverage_Plan_Reference>
                                        <wd:Health_Care_Coverage_Target_Reference>
                                            <wd:ID wd:type="Health_Care_Coverage_Target_ID">
                                                <xsl:value-of select="'Covered'"/>
                                            </wd:ID>
                                        </wd:Health_Care_Coverage_Target_Reference>
                                        <xsl:for-each select="wd:Dependents_group/wd:Dependents">
                                            <xsl:if test= "(not(wd:ID[@wd:type='Dependent_ID'] = $DependentID))">
                                            <wd:Dependent_Election_Data>
                                                <wd:Dependent_Reference>
                                                    <wd:ID wd:type="Dependent_ID">
                                                        <xsl:value-of
                                                            select="wd:ID[@wd:type='Dependent_ID']"
                                                        />
                                                    </wd:ID>
                                                </wd:Dependent_Reference>
                                          
                                            </wd:Dependent_Election_Data>
                                            </xsl:if>
                                        </xsl:for-each>
                                        
                                       
                                        
                                    </wd:Health_Care_Election_Data>
                                </wd:Benefit_Election_Data>
                                
                                
                            </wd:Change_Benefits_Data>
                        </wd:Change_Benefits_Request>
                    </env:Body>
                </env:Envelope>
 
    </xsl:template>
    
    
</xsl:stylesheet>
