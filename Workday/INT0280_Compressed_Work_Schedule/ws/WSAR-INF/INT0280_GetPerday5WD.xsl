<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:wd="urn:com.workday/bsvc">

 <xsl:output method="xml" indent="yes"/>
 
	<xsl:template match="/">
		<SplitWeeklyHours>
		
		<EmployeeID>
		<xsl:value-of select="Report_Data/EmployeeID"></xsl:value-of>
		</EmployeeID>
		
		<Shift_Start_Time>

		 <xsl:variable name="length" select="string-length(Report_Data/CalendarID)"/>
		<xsl:variable name="position" select="$length - 3"/> 
		<xsl:variable name="Time" select="substring(Report_Data/CalendarID, $position)"/> 
		<xsl:value-of select="concat(substring($Time, 1, 2), ':', substring($Time, 3))"/>
		
		
		</Shift_Start_Time>
		
		<Event>
		<xsl:value-of select="Report_Data/Ques_Ans_2"></xsl:value-of>
		</Event>
		
			<ShortDay>
			
			<xsl:variable name = "Hour" select = "Report_Data/WeeklyHours"/>
			<xsl:variable name="Step1" select="$Hour div 5"/>
			<xsl:variable name="Step2" select="$Step1 div 2"/>
			
			 <xsl:value-of select="ceiling($Step2 * 2) div 2"/>
			</ShortDay>
			<LongDay>
			
			<xsl:variable name = "Hour" select = "Report_Data/WeeklyHours"/>
			<xsl:variable name="Step1" select="$Hour div 5"/>
			<xsl:variable name="Step2" select="$Step1 div 2"/>
			<xsl:variable name="ShortDayHour" select="ceiling($Step2 * 2) div 2"/>
			
			 <xsl:value-of select="($Hour - $ShortDayHour) div 4"/>
			</LongDay>
			
			<DayOff>
			<xsl:choose>
			<xsl:when test="Report_Data/Ques_Ans_1 = 'Sunday'">
			<xsl:value-of select="'1'"/>
			</xsl:when>
			<xsl:when test="Report_Data/Ques_Ans_1 = 'Monday'">
			<xsl:value-of select="'2'"/>
			</xsl:when>
			<xsl:when test="Report_Data/Ques_Ans_1 = 'Tuesday'">
			<xsl:value-of select="'3'"/>
			</xsl:when>
			<xsl:when test="Report_Data/Ques_Ans_1 = 'Wednesday'">
			<xsl:value-of select="'4'"/>
			</xsl:when>
			<xsl:when test="Report_Data/Ques_Ans_1 = 'Thursday'">
			<xsl:value-of select="'5'"/>
			</xsl:when>
			<xsl:when test="Report_Data/Ques_Ans_1 = 'Friday'">
			<xsl:value-of select="'6'"/>
			</xsl:when>
			<xsl:when test="Report_Data/Ques_Ans_1 = 'Saturday'">
			<xsl:value-of select="'7'"/>
			</xsl:when>
			</xsl:choose>
			</DayOff>
			
			
		</SplitWeeklyHours>
	</xsl:template>
</xsl:stylesheet>