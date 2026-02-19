<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	 xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
    
    <xsl:output indent="yes" method="xml"/>
    <xsl:param name="ws.version"/>
    <xsl:param name="Employee_ID"/>
    <xsl:param name="WhichWeek"/>
    <xsl:param name="DayOff"/>
    <xsl:param name="Nine_ShortDay_Start_Time"/>
    <xsl:param name="Nine_ShortDay_End_Time"/>
    <xsl:param name="Nine_LongDay_Start_Time"/>
    <xsl:param name="Nine_LongDay_End_Time"/>
        <xsl:param name="BP.Start_Date" />
    <xsl:param name="BP.End_Date" />
     <xsl:param name="BP.StartOfWeek" />
  <!--   
    <xsl:variable name="currentDate" select="current-dateTime()"/> -->
    
    <!-- Template to get the start date of the current month 
    <xsl:template name="getStartDate">
        <xsl:param name="date"/>
          <xsl:variable name="dateString" select="substring-before(xs:string($date), 'T')"/>
        <xsl:variable name="monthStart" select="concat(substring($dateString, 1, 7), '-01')"/>
        <xsl:value-of select="$monthStart"/>
    </xsl:template>-->
    
    <!-- Template to get the last date of the current month 
    <xsl:template name="getLastDate">
        <xsl:param name="date"/>
         <xsl:variable name="dateString" select="substring-before(xs:string($date), 'T')"/>
        <xsl:variable name="nextMonth" select="xs:dateTime(concat(substring($dateString, 1, 7), '-01T00:00:00')) + xs:yearMonthDuration('P1M')"/>
        <xsl:variable name="monthEnd" select="$nextMonth - xs:dayTimeDuration('P1D')"/>
        <xsl:value-of select="format-dateTime($monthEnd, '[Y0001]-[M01]-[D01]')"/>
    </xsl:template>-->
    
    <xsl:template match="/">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Assign_Work_Schedule_Request
                    xmlns:wd="urn:com.workday/bsvc"
                    wd:version="{$ws.version}">
                    <wd:Business_Process_Parameters_Data>
                        <wd:Auto_Complete>true</wd:Auto_Complete>
                        <wd:Run_Now>true</wd:Run_Now>
                        <wd:Discard_On_Exit_Validation_Error>true</wd:Discard_On_Exit_Validation_Error>
                    </wd:Business_Process_Parameters_Data>
                    <wd:Assign_Work_Schedule_Data>
                        <wd:Worker_Reference>
                            <wd:ID wd:type="Employee_ID"><xsl:value-of select="$Employee_ID"/></wd:ID>
                        </wd:Worker_Reference>
                        <wd:Start_Date>
                            <xsl:value-of select = "format-date($BP.Start_Date ,'[Y0001]-[M01]-[D01]')"></xsl:value-of>
                        </wd:Start_Date>
                        <wd:End_Date>
                           <xsl:value-of select = "format-date($BP.End_Date ,'[Y0001]-[M01]-[D01]')"></xsl:value-of>
                        </wd:End_Date>
                        <wd:Pattern_Schedule_Overview_Data>
                            <wd:Number_of_Weeks>2</wd:Number_of_Weeks>
                            <wd:Pattern_Start_Date>
                               <xsl:value-of select = "format-date($BP.Start_Date ,'[Y0001]-[M01]-[D01]')"></xsl:value-of>
                            </wd:Pattern_Start_Date>
                            
                            <xsl:choose>
                                <xsl:when test="$WhichWeek='Week_1'">
                                    
                               <!-- If Holiday in Week 1 then 5 Days in Week 2 will be Long Day-->     
                                    <wd:Pattern_Schedule_Event_Data>
                                        <wd:Week_Number>2</wd:Week_Number>
                                        
                                       <xsl:choose>
                              <xsl:when test="$BP.StartOfWeek = '2'">
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '6'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">6</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                 <xsl:when test="$BP.StartOfWeek = '1'">
                                <xsl:if test="$DayOff != '1'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">1</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                </xsl:choose>
                                        <wd:Start_Time><xsl:value-of select="$Nine_LongDay_Start_Time"/></wd:Start_Time>
                                        <wd:End_Time><xsl:value-of select="$Nine_LongDay_End_Time"/></wd:End_Time>
                                        <wd:_24_Hour_Shift>false</wd:_24_Hour_Shift>
                                    </wd:Pattern_Schedule_Event_Data>
                                    <!-- If Holiday in Week 1 then 5 Days in Week 2 will be Long Day-->  
                                    
                                    <!-- If Holiday in Week 1 then 1 day in Week 2 will be short day -->
                                    <wd:Pattern_Schedule_Event_Data>
                                        <wd:Week_Number>2</wd:Week_Number>
                                        
                                        <xsl:choose>
                              <xsl:when test="$BP.StartOfWeek = '2'">
                                <xsl:if test="$DayOff = '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '6'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">6</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                 <xsl:when test="$BP.StartOfWeek = '1'">
                                <xsl:if test="$DayOff = '1'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">1</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                </xsl:choose>
                                        
                                        
                                        <wd:Start_Time><xsl:value-of select="$Nine_ShortDay_Start_Time"/></wd:Start_Time>
                                        <wd:End_Time><xsl:value-of select="$Nine_ShortDay_End_Time"/></wd:End_Time>
                                        <wd:_24_Hour_Shift>false</wd:_24_Hour_Shift>
                                    </wd:Pattern_Schedule_Event_Data>
                                    <!-- If Holiday in Week 1 then 1 day in Week 2 will be short day -->
                                    
                                    <!-- If Holiday in Week 1 then 5 Days in Week 1 will be Long Day--> 
                                    <wd:Pattern_Schedule_Event_Data>
                                        <wd:Week_Number>1</wd:Week_Number>
                                        
                                        <xsl:choose>
                              <xsl:when test="$BP.StartOfWeek = '2'">
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '6'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">6</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                 <xsl:when test="$BP.StartOfWeek = '1'">
                                <xsl:if test="$DayOff != '1'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">1</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                </xsl:choose>
                                
                                        <wd:Start_Time><xsl:value-of select="$Nine_LongDay_Start_Time"/></wd:Start_Time>
                                        <wd:End_Time><xsl:value-of select="$Nine_LongDay_End_Time"/></wd:End_Time>
                                        <wd:_24_Hour_Shift>false</wd:_24_Hour_Shift>
                                    </wd:Pattern_Schedule_Event_Data>
                                    <!-- If Holiday in Week 1 then 5 Days in Week 1 will be Long Day-->    
                                    
                                </xsl:when>
                                <xsl:when test="$WhichWeek= 'Week_2'">
                                    
                                    <!-- If Holiday in Week 2 then 5 Days in Week 1 will be Long Day-->     
                                    <wd:Pattern_Schedule_Event_Data>
                                        <wd:Week_Number>1</wd:Week_Number>
                                        
                                       <xsl:choose>
                              <xsl:when test="$BP.StartOfWeek = '2'">
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '6'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">6</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                 <xsl:when test="$BP.StartOfWeek = '1'">
                                <xsl:if test="$DayOff != '1'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">1</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                </xsl:choose>
                                      
                                        <wd:Start_Time><xsl:value-of select="$Nine_LongDay_Start_Time"/></wd:Start_Time>
                                        <wd:End_Time><xsl:value-of select="$Nine_LongDay_End_Time"/></wd:End_Time>
                                        <wd:_24_Hour_Shift>false</wd:_24_Hour_Shift>
                                    </wd:Pattern_Schedule_Event_Data>
                                    <!-- If Holiday in Week 2 then 5 Days in Week 1 will be Long Day-->     
                                   
                                    <!-- If Holiday in Week 2 then 1 day in Week 1 will be short day -->
                                    <wd:Pattern_Schedule_Event_Data>
                                        <wd:Week_Number>1</wd:Week_Number>
                                        
                                       <xsl:choose>
                              <xsl:when test="$BP.StartOfWeek = '2'">
                                <xsl:if test="$DayOff = '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '6'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">6</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                 <xsl:when test="$BP.StartOfWeek = '1'">
                                <xsl:if test="$DayOff = '1'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">1</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff = '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                </xsl:choose>
                                        
                                        
                                        <wd:Start_Time><xsl:value-of select="$Nine_ShortDay_Start_Time"/></wd:Start_Time>
                                        <wd:End_Time><xsl:value-of select="$Nine_ShortDay_End_Time"/></wd:End_Time>
                                        <wd:_24_Hour_Shift>false</wd:_24_Hour_Shift>
                                    </wd:Pattern_Schedule_Event_Data>
                                    <!-- If Holiday in Week 2 then 1 day in Week 1 will be short day -->
                                    
                                    <!-- If Holiday in Week 2 then 5 Days in Week 2 will be Long Day--> 
                                    <wd:Pattern_Schedule_Event_Data>
                                        <wd:Week_Number>2</wd:Week_Number>
                                        
                                       <xsl:choose>
                              <xsl:when test="$BP.StartOfWeek = '2'">
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '6'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">6</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                 <xsl:when test="$BP.StartOfWeek = '1'">
                                <xsl:if test="$DayOff != '1'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">1</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '2'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">2</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '3'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">3</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '4'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">4</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                <xsl:if test="$DayOff != '5'">
                                    <wd:Day_of_the_Week_Reference>
                                        <wd:ID wd:type="Day_of_the_Week_ID">5</wd:ID>
                                    </wd:Day_of_the_Week_Reference>
                                </xsl:if>
                                </xsl:when>
                                </xsl:choose>
                                      
                                        <wd:Start_Time><xsl:value-of select="$Nine_LongDay_Start_Time"/></wd:Start_Time>
                                        <wd:End_Time><xsl:value-of select="$Nine_LongDay_End_Time"/></wd:End_Time>
                                        <wd:_24_Hour_Shift>false</wd:_24_Hour_Shift>
                                    </wd:Pattern_Schedule_Event_Data>
                                    <!-- If Holiday in Week 2 then 5 Days in Week 2 will be Long Day-->     

                                    
                                </xsl:when>
                            </xsl:choose>
                            
                           
                            
                            
                       
                            
                        </wd:Pattern_Schedule_Overview_Data>
                    </wd:Assign_Work_Schedule_Data>
                </wd:Assign_Work_Schedule_Request>
            </env:Body>
        </env:Envelope>
        
    </xsl:template>
</xsl:stylesheet>
