<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output indent="yes" method="xml"/>
    <!-- Main template -->
    <xsl:param name="Event"></xsl:param>
    <xsl:param name="Short.Day"></xsl:param>
    <xsl:param name="Shift.Time"></xsl:param>
    
    <xsl:template match="/">
    <TimeConversion>
        <xsl:call-template name="calculateEndTime">
            <xsl:with-param name= "event" select= "$Event"/>
            <xsl:with-param name= "hoursRemaining" select= "$Short.Day"/>
        </xsl:call-template>
        <xsl:text>&#xa;</xsl:text>
   </TimeConversion>
    </xsl:template>
    
    <!-- Template to calculate end time -->
    <xsl:template name="calculateEndTime">
        <xsl:param name="event"/>
        <xsl:param name="hoursRemaining"/>
        
        <!-- Define variables -->
        
     <!--  <xsl:choose>
      <xsl:when test="$Shift.Time =  '08:00'">
      <xsl:variable name="morningStartTime">13:00</xsl:variable>
        <xsl:variable name="afternoonStartTime">08:00</xsl:variable>
      </xsl:when>
       <xsl:when test="$Shift.Time =  '09:30'">
      <xsl:variable name="morningStartTime">14:30</xsl:variable>
        <xsl:variable name="afternoonStartTime">09:30</xsl:variable>
      </xsl:when>
      </xsl:choose>
         -->
         
 <xsl:variable name="morningStartTime">
 <xsl:value-of select="'13:00'"></xsl:value-of>
</xsl:variable>

<xsl:variable name="afternoonStartTime">
<xsl:value-of select="'08:00'"></xsl:value-of>
</xsl:variable>
        
        <!-- Choose the start time based on the event type -->
        <xsl:variable name="startTime">
            <xsl:choose>
                <xsl:when test="$event = 'Morning'">
                    <xsl:value-of select="$morningStartTime"/>
                </xsl:when>
                <xsl:when test="$event = 'Afternoon'">
                    <xsl:value-of select="$afternoonStartTime"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="$afternoonStartTime"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        
        <!-- Convert current time to minutes -->
        <xsl:variable name="currentMinutes">
            <xsl:value-of select="number(substring-before($startTime, ':')) * 60 + number(substring-after($startTime, ':'))"/>
        </xsl:variable>
        
        <!-- Calculate end time in minutes -->
        <xsl:variable name="endMinutes">
            <xsl:value-of select="$currentMinutes + $hoursRemaining * 60"/>
        </xsl:variable>
        
        <!-- Format the end time -->
        <xsl:variable name="endHour" select="floor($endMinutes div 60)"/>
        <xsl:variable name="endMinute" select="$endMinutes mod 60"/>
      
                <!-- Output the result -->
                <Event>
                    <xsl:value-of select="$event"/></Event>
                <Start_Time>
                    <xsl:value-of select="$startTime"/></Start_Time>
                <End_Time>
                <xsl:value-of select="format-number($endHour, '00')"/>
                <xsl:text>:</xsl:text>
                    <xsl:value-of select="format-number($endMinute, '00')"/></End_Time>
        
    </xsl:template>
    
</xsl:stylesheet>
