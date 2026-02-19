<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:ws="urn:com.workday/workersync"
    xmlns:this="urn:this-stylesheet" exclude-result-prefixes="xs this"
    version="3.0">
    
    <xsl:output indent="no"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-copy"/>
    
    <xsl:param name="newline" select="'&#13;&#10;'"/>
    
    <xsl:template match="ws:Worker_Sync">
        <ws:Worker_Sync>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </ws:Worker_Sync>
    </xsl:template>
    
    
    <xsl:template match="ws:Worker" mode="in-memory">
        <xsl:param name="EmplID" select="ws:Summary/ws:Employee_ID"/>
        <xsl:param name="FirstName" select="ws:Personal/ws:Name_Data/ws:First_Name"/>
        <xsl:param name="LastName" select="ws:Personal/ws:Name_Data/ws:Last_Name"/>
        <xsl:param name="Gender" select="ws:Personal/ws:Gender"/>
        <xsl:param name="DoB" select="ws:Personal/ws:Birth_Date"/>
        <xsl:param name="Marital_Status" select="ws:Personal/ws:Marital_Status"/>
        <xsl:param name="Nationality" select="ws:Personal/ws:Nationality"/>
        
        <xsl:variable name="errorList">
            <xsl:if
                test="ws:Personal/ws:Name_Data/ws:First_Name = '' or not(ws:Personal/ws:Name_Data/ws:First_Name)">
                <xsl:value-of select="'First Name'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if
                test="ws:Personal/ws:Name_Data/ws:Last_Name = '' or not(ws:Personal/ws:Name_Data/ws:Last_Name)">
                <xsl:value-of select="'Last Name'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="ws:Personal/ws:Gender = '' or not(ws:Personal/ws:Gender)">
                <xsl:value-of select="'Gender'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="ws:Personal/ws:Birth_Date = '' or not(ws:Personal/ws:Birth_Date)">
                <xsl:value-of select="'Birth Date'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="ws:Personal/ws:Marital_Status = '' or not(ws:Personal/ws:Marital_Status)">
                <xsl:value-of select="'Marital Status'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="ws:Personal/ws:Nationality = '' or not(ws:Personal/ws:Nationality)">
                <xsl:value-of select="'Nationality'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="count(ws:Related_Person) > 0">
                <xsl:for-each select="ws:Related_Person">

                    <xsl:variable name="v.FirstName" select="ws:Name_Data/ws:First_Name"/>
                    <xsl:variable name="v.LastName" select="ws:Name_Data/ws:Last_Name"/>
                    <xsl:variable name="v.Gender" select="ws:Gender"/>
                    <xsl:variable name="v.DoB" select="ws:Birth_Date"/>
                    <xsl:variable name="v.RelationShip" select="ws:Relationship"/>
                    <!--<xsl:variable name="v.Nationality" select="ws:Personal/ws:Nationality"/>-->
                    
                    <xsl:if
                        test="(ws:Name_Data/ws:First_Name = '' or not(ws:Name_Data/ws:First_Name)) and ws:Relationship/@ws:PriorValue = ''">
                        <xsl:value-of
                            select="concat('Related Person ', ws:Relationship, ' First Name')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <xsl:if
                        test="(ws:Name_Data/ws:Last_Name = '' or not(ws:Name_Data/ws:Last_Name)) and ws:Relationship/@ws:PriorValue = ''">
                        <xsl:value-of
                            select="concat('Related Person ', ws:Relationship, ' Last Name')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <xsl:if
                        test="(ws:Gender = '' or not(ws:Gender)) and ws:Relationship/@ws:PriorValue = ''">
                        <xsl:value-of select="concat('Related Person ', ws:Relationship, ' Gender')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <xsl:if
                        test="(ws:Birth_Date = '' or not(ws:Birth_Date)) and ws:Relationship/@ws:PriorValue = ''">
                        <xsl:value-of
                            select="concat('Related Person', ws:Relationship, ' Birth Date')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    
                    <xsl:if
                        test="((ws:Relationship = '' or not(ws:Relationship)) and ws:Relationship/@ws:PriorValue = '') or ws:Relationship = 'ex_spouse' or ws:Relationship = 'Trustee'">
                        <xsl:value-of
                            select="concat('Related Person ', ws:Related_Person_ID, ' - ', ws:Relationship, ' Relationship is missing or In-valid')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    
                </xsl:for-each>
            </xsl:if>
        </xsl:variable>
        
        <xsl:choose>
            <xsl:when test="$errorList != ''">
                <xsl:message
                    select="concat('Error|Employee ', $EmplID, ' - Required fields missing:', $newline, $errorList)"
                />
            </xsl:when>
            <xsl:otherwise>
                <xsl:message select="concat('Info|Employee ', $EmplID, '|',$FirstName, '|', $LastName, '|', $Gender, '|', $DoB, '|', $Marital_Status, '|', $Nationality)"/>
                <xsl:copy-of select="."/>
            </xsl:otherwise>
        </xsl:choose>
        
        
    </xsl:template>
    
</xsl:stylesheet>
