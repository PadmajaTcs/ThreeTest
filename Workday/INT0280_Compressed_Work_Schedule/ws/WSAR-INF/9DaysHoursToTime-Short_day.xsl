<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output indent="no" method="xml"/>
    <!-- Define variables -->
    <xsl:param name="Short.Day"/>
    <xsl:param name="Shift.Time"/>
   
   
     <xsl:variable name="startTime"><xsl:value-of select="'08:00'"/></xsl:variable>
    <xsl:variable name="workHours"><xsl:value-of select="$Short.Day"/></xsl:variable>
    
    <!-- Main template -->
    <xsl:template match="/">
   <TimeConversion>
          <xsl:call-template name="calculateEndTime">
            <xsl:with-param name="currentTime" select="$startTime"/>
            <xsl:with-param name="hoursRemaining" select="$workHours"/>
        </xsl:call-template>
      </TimeConversion>
    </xsl:template>
    
    <!-- Template to calculate end time -->
    <xsl:template name="calculateEndTime">
        <xsl:param name="currentTime"/>
        <xsl:param name="hoursRemaining"/>
        
        <!-- Convert current time to minutes -->
        <xsl:variable name="currentMinutes">
            <xsl:value-of select="number(substring-before($currentTime, ':')) * 60 + number(substring-after($currentTime, ':'))"/>
        </xsl:variable>
        
        <!-- Calculate end time in minutes -->
        <xsl:variable name="endMinutes">
            <xsl:value-of select="$currentMinutes + $hoursRemaining * 60"/>
        </xsl:variable>
        
        <!-- Format the end time -->
        <xsl:variable name="endHour" select="floor($endMinutes div 60)"/>
        <xsl:variable name="endMinute" select="$endMinutes mod 60"/>
        
        <!-- Ensure the end time is within working hours -->
        <xsl:choose>
            <xsl:when test="$endHour &lt; 8">
                <xsl:call-template name="calculateEndTime">
                    <xsl:with-param name="currentTime" select="concat('8', ':', format-number($endMinute, '00'))"/>
                    <xsl:with-param name="hoursRemaining" select="$hoursRemaining - ($endHour - 8 + $endMinute div 60)"/>
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$endHour &gt;= 24">
                <xsl:call-template name="calculateEndTime">
                    <xsl:with-param name="currentTime" select="concat('24', ':', format-number($endMinute, '00'))"/>
                    <xsl:with-param name="hoursRemaining" select="$hoursRemaining - ((24 - $endHour) + $endMinute div 60)"/>
                </xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
                <!-- Output the result -->
             <Start_Time><xsl:value-of select="$startTime"/></Start_Time>
                <End_Time>
                <xsl:value-of select="format-number($endHour, '00')"/>
                <xsl:text>:</xsl:text>
                    <xsl:value-of select="format-number($endMinute, '00')"/>
                </End_Time>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
</xsl:stylesheet>
