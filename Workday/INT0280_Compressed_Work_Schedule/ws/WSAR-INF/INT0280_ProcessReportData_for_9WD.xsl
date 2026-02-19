<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:wd="urn:com.workday/bsvc">

 <xsl:output method="xml" indent="yes"/>
 
	<xsl:template match="/wd:Report_Data/wd:Report_Entry">
		<Report_Data>
			<EmployeeID>
			<xsl:value-of select= "wd:Worker/wd:ID[@wd:type='Employee_ID']"/>
			</EmployeeID>
			<WeeklyHours>
			<xsl:value-of select= "wd:Worker_group/wd:Weekly_Hours"/>
			</WeeklyHours>
			<CalendarID>
			<xsl:value-of select= "wd:Worker_group/wd:Schedule_Calendar/wd:ID[@wd:type='Work_Schedule_Calendar_ID']"/>
			</CalendarID>
			<Week_Check>
			<xsl:value-of select= "wd:Week_Check"/>
			</Week_Check>
			 <xsl:for-each select="wd:Questionnaire_Ans">
			 
		<xsl:element name="{concat('Ques_Ans_', position())}">
        <xsl:value-of select= "@wd:Descriptor"/>
      </xsl:element>
			
			 </xsl:for-each>
			
		</Report_Data>
	</xsl:template>
</xsl:stylesheet>