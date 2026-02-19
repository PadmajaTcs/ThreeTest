<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:meta="metadata" xmlns:this="urn:this"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:ns0="http://ICSC/textschema/"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue"
    exclude-result-prefixes="xs is tv meta this" version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    
    <xsl:template match="File">
        <Files>
            <!-- Loop through xmls -->
            <xsl:iterate select="*">
                <xsl:param name="DutyStations" as="element()?"/>
               
                
                <xsl:choose>
                    
                  
                    
                    <!-- Processing getting DutyStation-->
                    <xsl:when test="self::wd:Report_Data">
                        <xsl:next-iteration>
                            <xsl:with-param name="DutyStations">
                                <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>
                    
                    <!-- Processing Input File with DutyStation variable -->
                    <xsl:when test="self::ns0:File">
                        <xsl:apply-templates select="./copy-of()" mode="in-memory">
                            <xsl:with-param name="DutyStations" select="$DutyStations"/>
                           
                        </xsl:apply-templates>
                    </xsl:when>
                    
                </xsl:choose>
                
            </xsl:iterate>
        </Files>
    </xsl:template>
    
   
    
    <!-- Saving Duty Station in variable -->
    <xsl:template match="wd:Report_Data" mode="in-memory">
        <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <!-- Saving Duty Station for above Templates -->
    <xsl:template match="wd:Report_Entry" mode="in-memory">
        <wd:Report_Entry>
            <wd:Duty_Station_Name>
                <xsl:value-of select="wd:Duty_Station_Name"/>
            </wd:Duty_Station_Name>
            <wd:Duty_Station_Country_Name>
                <xsl:value-of select="wd:Duty_Station_Country/@wd:Descriptor"/>
            </wd:Duty_Station_Country_Name>
            <wd:Duty_Station_Country_ISO_code>
                <xsl:value-of select="wd:Duty_Station_Country_ISO_Code"/>
            </wd:Duty_Station_Country_ISO_code>
        </wd:Report_Entry>
    </xsl:template>
    
    <!-- Saving Duty Station in variable -->
    <xsl:template match="Entry" mode="in-memory">
        <xsl:param name="DutyStations"/>
        <xsl:param name="DutyStationName" select="Header/ns0:DutyStation"/>
        <xsl:param name="DutyStationCategory" select="Header/ns0:Category"/>
        
        
        <xsl:param name="DutyStationCountryISOode"
            select="$DutyStations/wd:Report_Entry[$DutyStationName = wd:Duty_Station_Name]/wd:Duty_Station_Country_ISO_code"/>
        <xsl:param name="DutyStationCountryName"
            select="$DutyStations/wd:Report_Entry[$DutyStationName = wd:Duty_Station_Name]/wd:Duty_Station_Country_Name"/>
        
        <File>
        <Input_File>
            <Country_ISO_Code>
                <xsl:value-of select="$DutyStationCountryISOode"/>
                
            </Country_ISO_Code>
            <Country_Name>
                <xsl:value-of select="$DutyStationCountryName"/>
            </Country_Name>
            
            <Advanced_Lookup_Table>
                <xsl:value-of select="concat($DutyStationCountryISOode,'_Salary_Scale_Plan_',$DutyStationCountryName)"/>
            </Advanced_Lookup_Table>
            
            
            <xsl:for-each select="distinct-values(Lines/ns0:LevelID)">
            <Grade_Profile>
                <xsl:choose>
                    <xsl:when test="$DutyStationCategory = 'GS'">
                        <xsl:value-of select="concat($DutyStationCountryISOode,'_GS',.)"/>
                    </xsl:when>
                    <xsl:when test="$DutyStationCategory = 'NO'">
                        <xsl:value-of select="concat($DutyStationCountryISOode,'_NO',.)"/>
                    </xsl:when>
                </xsl:choose>
                
            </Grade_Profile>
            </xsl:for-each>
            
            <xsl:copy-of select="."></xsl:copy-of>
            
        </Input_File>
        </File>
    </xsl:template>
    
    
    
    
</xsl:stylesheet>



